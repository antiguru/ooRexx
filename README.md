# Windows check of the patches for ooRexx 5.3.0

This branch builds ooRexx trunk on Windows with the patches attached to the open SourceForge tickets. It holds no ooRexx sources: the workflow exports them from SourceForge at a fixed revision. `patches/main.patch` and `patches/test.patch` are the patches of #2280 to #2284, #2286 to #2294, #2305, #2307 and #2308 together, against r14283. The `clean` job runs the same tests without `main.patch`, to show which failures the patches fix.
