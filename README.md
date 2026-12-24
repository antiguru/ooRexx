# Windows and macOS check of ooRexx trunk

This branch builds ooRexx trunk r14328 on Windows and macOS, with and without the patches of #2316 to #2321. It holds no ooRexx sources: the workflow exports them from SourceForge at a fixed revision. The variant `trunk` is r14328, and `patched` adds `patches/main.patch`. Both run the changed test groups with the new tests (`patches/test.patch`), which are expected to crash or fail on `trunk`. The full suite of `trunk` runs without the new tests, so that it can be compared with `patched`.
