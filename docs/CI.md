# Continuous integration

The Windows CI workflow is `.github/workflows/ci.yml`.

On each push to `main` and pull request it validates source and creates **private workflow artifacts**. It publishes a GitHub prerelease only through its gated release job after successful validation and an authorized release trigger. The Alpha 32 prerelease was approved and published on the verified release-trigger commit. Alpha 33 and the corrective Alpha 34 release each use separate exact-message gated release commits after validation; routine source/documentation commits do **not** create new releases.

## Validations

- Root/source layout, clean extracted-source archive and negative controls.
- JavaScript bridge/UI checks and Python raster/Blender/updater/source-package contracts.
- .NET restore through the repository `NuGet.Config`.
- Windows x64 build and native .NET parity/integration tests.
- Self-contained `Lenticulizer.exe` publish.
- Embedded core and WebView2 Fixed Version runtime verification.
- Windows UI-check script, source archive, portable ZIP and manifest/checksum creation.
- Uploaded workflow artifacts and gated prerelease creation.

The source checkout omits the large `vendor/FixedRuntime/runtime.zip`. CI first runs `Restore_Build_Assets.bat`, which downloads the pinned 152.0.4191.62 x64 cabinet, verifies the archive and extracted files against the checked-in hashes, checks critical Microsoft signatures and reconstructs the embedded runtime ZIP.

The first successful published release workflow was [run 41159999807](https://github.com/TechSavage1989/Lenticulizer/actions/runs/41159999807) at commit `db2af51e311f0d9df2846d608f9a6f47ba1e92e9` with prerelease tag `v3.0.0-alpha.32`. The follow-up Alpha 33 updater smoke-test release passed [run 41161318073](https://github.com/TechSavage1989/Lenticulizer/actions/runs/41161318073), with tag `v3.0.0-alpha.33` pointing to commit `1a0b2c78b025c875121b0531131beb469cf15356`. Hosted validation passed; the actual installed updater behavior still requires native-user testing. Alpha 34's corrective release passed [run 41163454888](https://github.com/TechSavage1989/Lenticulizer/actions/runs/41163454888) at commit `e08e314b9cea7dc2b65e74c1ed281978060d7357`. Its 2,252 native integrated checks include the previously failing Windows file-sharing negative control, successful post-disposal hash verification, and tampering/size rejection. The portable and source SHA-256 values matched the GitHub release digests.

The v3.0.0-alpha.35 updater smoke-test prerelease was published after [successful Windows CI and publication run 41164311657](https://github.com/TechSavage1989/Lenticulizer/actions/runs/41164311657), with tag v3.0.0-alpha.35 pointing to `f1ee60256742fec11904d1f2edb0675ddf4a0b06`. All five GitHub assets were uploaded and the portable/source ZIP SHA-256 digests matched the CI log. It contains no changes to Alpha 34's corrected updater or installer. Actual native in-app upgrade and rollback remain to be tested.

## Runners

The `validate` job is routed by the shared runner picker, usually to the self-hosted Windows runners, whose service accounts are not administrators. `setup-dotnet` therefore installs into `<runner tool cache>\dotnet` (`DOTNET_INSTALL_DIR`), and Python comes from `scripts/install-python.ps1` (the pinned nuget.org CPython package, SHA-256 checked, unpacked into the tool cache) instead of `setup-python`, whose installer needs admin rights.

## Validation limits

The Windows UI-check script and executable parity tests ran in CI. They do **not** prove a complete user-driven update experience. Real focus/timer/offline/rate-limit behavior, end-to-end updater download/install/relaunch/rollback, settings/shortcut persistence and live Blender viewport/render tests remain separate release gates. Do not claim they passed until performed.

A matching SHA-256 verifies file integrity against the release metadata but is not publisher signing. No additional secrets or user credentials are needed to use the published ZIP.
