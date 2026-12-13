## 2026-12-11 8443e82d -> 8eb0e25e
- 8443e82dd0694462c7ea4f9773ec1c369e2b923f -> 8eb0e25e0c3581ff22440cf98c80b9fd2afe1b84
- commits:
  - 8eb0e25 Align TestPlay 3-slice note rendering with Malody FUN_003b49bc spec
  - 546aa26 Fix makeEditorState(notes: []) call in interactive plugin test
  - ff17119 Support async GetUserInput in interactive plugins and add 3-field scroll dialog
  - 08acaad Run full plugin script directly in quad ease settings test
  - 52221c1 Fix Beat.d property name in Lua54EngineTests
  - 44688f5 Add in-editor settings for quad_InOut and quad_OutIn (BEAT_DENOM, MIN_INTERVAL)
  - d8ecca2 Use makeEditorState helper in TraceWipeTests SE test
  - 9f8d8a1 Mute trace wipes in editor and TestPlay note SE (play base chart notes only)
  - 70df58f Fix PluginBridge initializer argument in TraceWipeTests
- warnings:
  - Sources/ の追加/削除/改名(build.sh は find で拾う。例外が要るか確認): A:Sources/Plugins/PluginSettings.swift 

## 2026-12-11 8eb0e25e -> a7ce42b0
- 8eb0e25e0c3581ff22440cf98c80b9fd2afe1b84 -> a7ce42b09a1af448c0c18a763dda47df615c8c56
- commits:
  - a7ce42b Fix Beat field names (m/n/d) in LayerPersistence
  - dab012d Add Layer 1 / Layer 2 editing mode with app-local persistence
- warnings:
  - Sources/ の追加/削除/改名(build.sh は find で拾う。例外が要るか確認): A:Sources/Core/LayerPersistence.swift A:Sources/Editor/EditorState+Layers.swift A:Sources/UI/LayerSwitchOverlay.swift 

## 2026-12-13 a7ce42b0 -> 0997bc60
- a7ce42b09a1af448c0c18a763dda47df615c8c56 -> 0997bc60cb87a79fea9cc1da6ff48adb3044272a
- commits:
  - 0997bc6 Update builtin plugin count expectation to 10 in Lua54EngineTests
  - 9eca97a Fix Lua54EngineTests build errors and update LuaMethod count
  - 2146c76 Add Lua video frame API (ReadVideoSelect/DecodeVideoFrames) and video2trace.lua
  - 18aeb33 Fix ExtractResult property names in TraceLayerTests
  - 402cae2 Fix Trace Layer audit issues and clip w>=2 out-of-bounds branches cleanly
  - 1b7217b Allow Wipe placement and Wipe↔Slide conversion in Trace tab
  - 7904820 Fix Best grade assertion (n2) in TraceLayerTests
  - 3582011 Fix TraceLayerPersistence test argument labels in TraceLayerTests
  - c2c6094 Add Trace Slide Layer (Phase 1): non-destructive editor tab, official-compatible compiler, persistence, and tests
  - 0a2f064 Fix trace mode boundaries, conflicts, tool/plugin isolation, and non-monotone restore (#1, #2, #3, #9)
  - bc353ab Fix Batch 2: unsorted .mc layer index mapping and atomic sidecar sync on save/conflict/quit
  - 32256d7 Fix Batch 1: locked slide isolation on Undo/Redo, drag-time Undo safety, and Add segment near-head tap fallback
  - 7f504de Slide modify / Add segment で始点単体ドラッグと seg 列再計算に対応
- warnings:
  - Sources/ の追加/削除/改名(build.sh は find で拾う。例外が要るか確認): A:Sources/Core/TraceLayerCompiler.swift A:Sources/Core/TraceLayerModel.swift A:Sources/Core/TraceLayerPersistence.swift A:Sources/Core/TraceWipePersistence.swift A:Sources/Editor/EditorState+TraceLayer.swift A:Sources/Plugins/PluginVideoTools.swift 

## 2026-12-13 0997bc60 -> cfbd8760
- 0997bc60cb87a79fea9cc1da6ff48adb3044272a -> cfbd8760c26542bb77c607b8efebbdf91b91271b
- commits:
  - cfbd876 Improve video2trace_slide with high-res aspect-preserved extraction and lineart mode
  - e557f29 Move video2trace_slide animation segs to negative beats before song start
  - d4360d1 Fix 0-indexed note array handling in video2trace_slide.lua
  - 8452c7e fix: support in-place .mc write for external folders, mcDigest persistence fallback, and Trace tab auto-save
  - 91ba803 Update Lua54EngineTests counts for video2trace_slide APIs
  - 295f20b Add video2trace_slide plugin for polyline trace slide animations
  - c965bca Add direct numeric input and widen parameter limits in video preview
  - 9fa4018 Add frame-by-frame video preview dialog (ShowVideoPreview) for video2trace
  - db08770 Merge pull request #12 from 4mqzonmannn/video2trace-percentile-mode
  - 8f05090 video2trace: add optional cleanup (specks / holes / flicker)
  - 0da36dd video2trace: add percentile fill mode (mode 3)
- warnings:
  - Sources/ の追加/削除/改名(build.sh は find で拾う。例外が要るか確認): A:Sources/Plugins/PluginVideoPreview.swift A:Sources/Plugins/PluginVideoSlideTools.swift 

## 2026-12-13 cfbd8760 -> 5cce302f
- cfbd8760c26542bb77c607b8efebbdf91b91271b -> 5cce302f85a29de59d51c272e27ba03c01672934
- commits:
  - 5cce302 Support millisecond precision (3 decimal places) for video startSec and durationSec
  - 02a511a Support chunked ReplaceNoteSlideBody writes for long video2trace_slide animations
- warnings:
  - (none)

