# Windows and macOS check of ooRexx trunk

This branch builds ooRexx trunk r14310, which has the fixes committed as r14285 to r14309, on Windows and macOS. It holds no ooRexx sources: the workflow exports them from SourceForge at a fixed revision. `patches/main.patch` and `patches/test.patch` are the patches of #2314. All variants run the same tests: `trunk` is r14310, `patched` adds `main.patch`, and `before` (macOS only) is r14284, the last revision without the fixes.
