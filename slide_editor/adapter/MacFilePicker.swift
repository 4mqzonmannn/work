// MacFilePicker.swift - Mac (PlayCover) で動くときだけ、プラグインのファイル選択を Mac 標準の「開く」パネル (NSOpenPanel) にする
//
// iOS の書類ピッカー (UIDocumentPickerViewController) は Mac 上だと iOS の「ファイル」画面がそのまま出て操作しづらい。
// PlayCover 版は Catalyst (macabi) の framework なので AppKit が同じプロセスに載っている → NSOpenPanel を ObjC ランタイム経由で出す
// (Catalyst では import AppKit できないため)。iPhone では NSOpenPanel が無いので何もしない (従来の書類ピッカー)。
// 上流への差し込み口は patches/0002 の PluginFilePicker.hostPresenter / hostCancel。
import Foundation
import UniformTypeIdentifiers
import ObjectiveC

enum BMSEMacFilePicker {
    nonisolated(unsafe) private static var installed = false
    nonisolated(unsafe) private static var panel: NSObject?
    nonisolated(unsafe) private static var pendingCancel: (() -> Void)?

    static var available: Bool {
        let pi = ProcessInfo.processInfo
        return (pi.isMacCatalystApp || pi.isiOSAppOnMac) && NSClassFromString("NSOpenPanel") != nil
    }

    static func install() {
        guard !installed else { return }
        installed = true
        guard available else { return }
        PluginFilePicker.hostPresenter = { types, asCopy, multiple, cancelled, completion in
            present(types: types, asCopy: asCopy, multiple: multiple, cancelled: cancelled, completion: completion)
        }
        PluginFilePicker.hostCancel = { cancelActive() }
    }

    /// 表示中のパネルを閉じ、待っている側へキャンセルを返す
    static func cancelActive() {
        guard let p = panel else { return }
        let c = pendingCancel
        panel = nil; pendingCancel = nil
        p.perform(NSSelectorFromString("cancel:"), with: nil)   // completionHandler は panel=nil なので無視される
        c?()
    }

    private static func present(types: [UTType], asCopy: Bool, multiple: Bool,
                                cancelled: @escaping () -> Void, completion: @escaping ([URL]) -> Void) -> Bool {
        guard let cls = NSClassFromString("NSOpenPanel") as? NSObject.Type,
              let p = cls.perform(NSSelectorFromString("openPanel"))?.takeUnretainedValue() as? NSObject else { return false }
        let beginSel = NSSelectorFromString("beginWithCompletionHandler:")
        guard let m = class_getInstanceMethod(type(of: p), beginSel) else { return false }
        cancelActive()

        let folders = types.contains(where: { $0.conforms(to: .folder) || $0 == .directory })
        p.setValue(!folders, forKey: "canChooseFiles")
        p.setValue(folders, forKey: "canChooseDirectories")
        p.setValue(multiple, forKey: "allowsMultipleSelection")
        p.setValue(false, forKey: "canCreateDirectories")
        p.setValue(true, forKey: "resolvesAliases")
        if !folders && !types.contains(.item) && !types.contains(.data) {
            p.setValue(types as NSArray, forKey: "allowedContentTypes")
        }

        panel = p
        pendingCancel = cancelled
        let blk: @convention(block) (Int) -> Void = { resp in
            DispatchQueue.main.async {
                guard panel === p else { return }      // cancelActive 済み / 別のパネルに差し替え済み
                panel = nil; pendingCancel = nil
                let urls = (p.value(forKey: "URLs") as? [URL]) ?? []
                guard resp == 1, !urls.isEmpty else { cancelled(); return }   // NSModalResponseOK = 1
                // 書類ピッカーの asCopy と同じく、一時フォルダへのコピーを渡す (受け取った側が後で消しても元ファイルは残る)
                let out = asCopy ? copies(of: urls) : urls
                if out.isEmpty { cancelled() } else { completion(out) }
            }
        }
        typealias BeginFn = @convention(c) (AnyObject, Selector, @convention(block) (Int) -> Void) -> Void
        unsafeBitCast(method_getImplementation(m), to: BeginFn.self)(p, beginSel, blk)
        return true
    }

    private static func copies(of urls: [URL]) -> [URL] {
        let fm = FileManager.default
        let dir = fm.temporaryDirectory.appendingPathComponent("bmse-picked", isDirectory: true)
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        guard (try? fm.createDirectory(at: dir, withIntermediateDirectories: true)) != nil else { return [] }
        return urls.compactMap { u in
            let scoped = u.startAccessingSecurityScopedResource()
            defer { if scoped { u.stopAccessingSecurityScopedResource() } }
            let dst = dir.appendingPathComponent(u.lastPathComponent)
            return (try? fm.copyItem(at: u, to: dst)) != nil ? dst : nil
        }
    }
}
