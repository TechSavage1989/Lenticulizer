<p align="center">
  <img src="docs/images/logo.png" width="112" alt="Lenticulizer icon: red, green and blue rays through a row of white lens arcs on a dark tile">
</p>

<h1 align="center">Lenticulizer</h1>

<p align="center"><b>Prepare lenticular and lens-free relief artwork, optical settings, calibration outputs and Blender previews for 3D printing.</b></p>

<p align="center">
  <a href="https://github.com/TechSavageWorks/Lenticulizer/releases"><img src="https://img.shields.io/github/v/release/TechSavageWorks/Lenticulizer?include_prereleases&label=prerelease&color=1765c5" alt="Latest prerelease"></a>
  <img src="https://img.shields.io/badge/Windows-x64-0b1f43" alt="Windows x64">
  <img src="https://img.shields.io/badge/portable-self--contained-0b1f43" alt="Portable, self-contained">
  <img src="https://img.shields.io/badge/Blender%20add--on-1.18.43-ff8b17" alt="Blender add-on 1.18.43">
</p>

<p align="center">
  <a href="#download">Download</a> · <a href="#getting-started">Get started</a> · <a href="#features">Features</a> · <a href="#screenshots">Screenshots</a> · <a href="#updates-and-settings">Updates</a> · <a href="#development">Development</a>
</p>

<p align="center">
  <img src="docs/images/hero.png" width="900" alt="Lenticulizer main window">
</p>

## Features

Lenticulizer is a Windows-first desktop tool for people who 3D print lenticular and lens-free relief pieces and want to prepare the artwork, optics and Blender scene in one place.

<table>
  <tr>
    <td width="33%" valign="top"><h3>🖼️ Interlace</h3>Order source images and generate interlaced artwork for a chosen LPI, printer DPI and phase.</td>
    <td width="33%" valign="top"><h3>🔍 Two output types</h3>Build Lenticular Lens or Lens-Free Relief output from the same project.</td>
    <td width="33%" valign="top"><h3>📐 Optics</h3>Automatic, Semi-Automatic or Manual settings for viewing angle, IOR, lens and base.</td>
  </tr>
  <tr>
    <td valign="top"><h3>🗻 Heightmaps</h3>Generate and inspect 16-bit height/depth maps, including reference-heightmap workflows.</td>
    <td valign="top"><h3>🧊 3D and Blender</h3>A live 3D preview, and project sync with the paired Blender add-on.</td>
    <td valign="top"><h3>🎯 Calibrate and export</h3>Calibration outputs, clean production files, or a separate labeled test-print set.</td>
  </tr>
</table>

### Artwork and optics

- **Images and interlacing:** order source images and generate interlaced artwork.
- **Output type:** build Lenticular Lens or Lens-Free Relief output.
- **Settings modes:** use Automatic, Semi-Automatic or Manual settings modes.
- **Optical controls:** work with LPI, printer DPI, phase/registration, viewing angle, IOR, lens/base and optional support-backing controls.
- **Height/depth maps:** generate and inspect 16-bit height/depth maps, including reference-heightmap workflows.

### Preview, calibration and output

- **Live 3D preview:** review the result and synchronize the project with Blender.
- **Calibration:** generate calibration outputs.
- **Clean exports:** export clean production files or a separate labeled test-print set.
- **Blender add-on:** use the paired Blender add-on v1.18.43 with Project & Images, Optics & Calibration, and Output tabs.

## Screenshots

<table>
  <tr>
    <td width="50%" align="center"><b>LPI, views, build quality and phase offset</b><br><img src="docs/images/interlace-settings.png" alt="LPI, views, build quality and phase offset with horizontal lenses"></td>
    <td width="50%" align="center"><b>Automatic mode with an angled 3D preview</b><br><img src="docs/images/optics.png" alt="Automatic mode: calculated lens geometry with an angled 3D preview"></td>
  </tr>
  <tr>
    <td align="center"><b>Reference heightmap with detected lens pitch</b><br><img src="docs/images/reference-heightmap.png" alt="Reference heightmap with detected lens pitch and registration"></td>
    <td align="center"><b>Blender integration</b><br><img src="docs/images/blender.png" alt="Blender integration"></td>
  </tr>
</table>

<details>
<summary><b>More screenshots</b></summary>

<table>
  <tr>
    <td width="50%" align="center"><b>Project and printer setup</b><br><img src="docs/images/project-setup.png" alt="Project and printer setup"></td>
    <td width="50%" align="center"><b>Manual mode: thickness, base height and viewing angle set by hand</b><br><img src="docs/images/manual-mode.png" alt="Manual mode: thickness, base height and viewing angle set by hand"></td>
  </tr>
  <tr>
    <td align="center"><b>Lens-Free Relief output with its prism height setting</b><br><img src="docs/images/relief-mode.png" alt="Lens-Free Relief output with its prism height setting"></td>
    <td align="center"><b>Calibration coupon options</b><br><img src="docs/images/calibration.png" alt="Calibration coupon options"></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>Built-in Help & About guide</b><br><img src="docs/images/help.png" alt="Built-in Help & About guide"></td>
  </tr>
</table>
</details>

## Download

<p>
  <a href="https://github.com/TechSavageWorks/Lenticulizer/releases"><b>⬇️ Get the latest prerelease</b></a> · no stable release has been published yet
</p>

| File | What it is |
| --- | --- |
| `Lenticulizer_Windows_Portable.zip` | The app: a self-contained `Lenticulizer.exe`. Not an installer; extract and run. |
| `Lenticulizer_3D_Blender_Addon_v1.18.43.zip` | The matching Blender add-on (optional). |
| `Lenticulizer_v<version>_Source.zip` | The roughly 375 MB source archive, for developers only. |
| `update-manifest.json` | What the in-app updater reads. |
| `SHA256SUMS.txt` | SHA-256 hashes for integrity checks. |

The current prerelease is **Alpha 35**, a small updater smoke-test release for the corrected Alpha 34 application. Its Windows CI and publication passed; it has passed hosted Windows build/parity/UI checks, but its live updater-install/rollback path and Blender viewport behavior still require user-device verification. Releases are not code-signed.

<details>
<summary><b>Coming from Alpha 31, 32 or 33</b></summary>

- **Alpha 32 and 33** cannot complete downloads because Windows denies hashing their exclusively open temporary ZIP. Download `Lenticulizer_Windows_Portable.zip` from the [Alpha 34 updater repair prerelease](https://github.com/TechSavageWorks/Lenticulizer/releases/tag/v3.0.0-alpha.34) in your browser, close Lenticulizer, back up your existing `Lenticulizer.exe`, then extract the new executable into the **same app folder**. The stable shortcut and per-user settings are preserved. See [Alpha 34 repair notes](docs/releases/alpha34-updater-verification-fix.md).
- **Alpha 31** cannot download updates itself. Close Alpha 31 and start the newer version manually from its new folder. Keep your previous Alpha 31 folder as a rollback until you verify your projects and Blender integration.
- **Testing Alpha 34 to Alpha 35:** open your installed Alpha 34 using the existing shortcut. Use automatic update detection or **Help > Updates > Check for updates**. Select **Download**, verify that the verification stage completes, then select **Install and restart**. Confirm the title bar and Help/About show Alpha 35 and projects, settings, window position and the existing shortcut still work. See the [Alpha 35 test checklist](docs/releases/alpha35-updater-smoke-test.md).
</details>

## Requirements

- Windows x64 is the current target.
- The packaged application is portable and self-contained: no .NET SDK, Visual Studio or separate WebView2 install is required.
- Blender 5.0 is optional and needed only for Blender integration.

For source builds, see [Development](#development).

## Getting started

1. Open the [releases page](https://github.com/TechSavageWorks/Lenticulizer/releases), choose the current Windows prerelease, and download `Lenticulizer_Windows_Portable.zip`.
2. Extract the ZIP into a **new folder** such as `Documents\Lenticulizer`. Do not launch the EXE from inside the ZIP.
3. Run `Lenticulizer.exe`.
4. Add images and generate an interlaced image or heightmap to verify your workflow.
5. Optional: install the matching Blender add-on v1.18.43 and open/sync a project to Blender 5.0.

## How to use

- **Add and order** your source images.
- **Choose** Lenticular Lens or Lens-Free Relief.
- **Set** print size, lens direction, LPI, printer DPI and phase/registration.
- **Review** the calculated optical settings and adjust the controls available in the selected settings mode.
- **Generate** the interlaced image and height/depth map.
- **Preview** in the live 3D view or synchronize the project to Blender.
- **Export** production files, calibration outputs, or an optional labeled test set.

Normal production exports stay clean. Labeled test output is generated separately so test settings do not become part of production artwork or raised heightmap geometry.

## Updates and settings

Lenticulizer checks GitHub for updates and never downloads or restarts on its own: you choose **Download** and then **Install and restart**. Alpha 32 introduced update checks, but its Windows updater (also in Alpha 33) fails while hashing a temporary ZIP that remains exclusively open. Alpha 34 corrects the stream lifetime, reports verification and failed downloads, and uses a per-read stall timeout. **A live corrected-version update and rollback is still unverified until a later test release.**

<details>
<summary><b>How the updater works</b></summary>

Implemented design (some interactions still require native-device validation):

- Check in the background at startup.
- Check every five minutes while the app is running and on focus return when at least two minutes have passed.
- Use single-flight requests, ETags, cached release metadata, manual-check cooldowns, and GitHub rate-limit/backoff information.
- Report offline or failed checks as unavailable/errors rather than "up to date."
- Never download or restart automatically.
- Show explicit **Download** and **Install and restart** actions.
- Verify the release manifest, expected package SHA-256, archive layout, Windows PE identity, product identity, and version before installing.
- Stage safely, retain one rollback executable, and restore it if the new app does not complete its UI health handshake.

A SHA-256 match verifies bytes against the release manifest; it is **not publisher code signing**.

New packages use the stable filename `Lenticulizer.exe`. In-place updates preserve the executable path already used by the current installation so an older custom/versioned shortcut is not silently broken.
</details>

Mutable state is kept under the current Windows user's local application data:

| What | Where |
| --- | --- |
| Settings | `Lenticulizer\Settings` |
| Logs | `Lenticulizer\Logs` |
| Runtime | `Lenticulizer\Runtime` |
| WebView2 data | `Lenticulizer\WebView2` |
| Sessions | `Lenticulizer\Sessions` |
| Update downloads | `Lenticulizer\Updates` |

## Troubleshooting

- **Download remains near completion in Alpha 32/33:** this is a known file-sharing defect in local ZIP verification. Install Alpha 34 manually; retrying the old updater cannot fix it. An offline or failed update check must not say you are up to date.
- **Update cannot restart:** finish any active build, file dialog or Blender action before using **Install and restart**.
- **A new version fails to open:** the updater is designed to restore the one retained previous executable when the new version does not report a healthy UI startup.
- **Blender behavior differs:** keep the desktop app and documented add-on version paired. The current source baseline uses Blender add-on v1.18.43 and the Project(6) Blender scene baseline.

## Development

Read [AGENTS.md](AGENTS.md) and [DEVELOPMENT_HANDOFF.md](DEVELOPMENT_HANDOFF.md) first. The source build entry is `Build_SelfContained.bat`.

Source builds need:

- .NET SDK 10.0.400.
- The included Fixed WebView2 Runtime build assets under `vendor/FixedRuntime/`.
- `NuGet.Config` pins restore to the official NuGet v3 source so builds do not depend on machine-specific package-source settings.
- Release/source validation requires Node.js plus Python with `validation/requirements.txt`; they are not runtime dependencies of the packaged Windows application. The current validation environment used Node 22.16.0 and Python 3.13.5.

Primary source checks, also available in an extracted archive without `.git`:

```bash
node validation/BridgeTests.js
node validation/DropUiTests.js
python validation/DesktopHeightmapContractChecks.py
python validation/HeightmapFixtures.py
python validation/BlenderHeightmapChecks.py
python validation/Alpha32FoundationChecks.py
python validation/UpdaterContractChecks.py
python validation/RootGuardChecks.py
python validation/SourceArchiveChecks.py
```

`validation/RootGuardChecks.py` includes a clean-tree check and an isolated unapproved-root-file negative control.

<details>
<summary><b>Fixed WebView2 runtime, CI and release notes</b></summary>

The Git repository intentionally does not store the roughly 357 MB Fixed Version WebView2 runtime as a normal Git blob. The build restores the pinned 152.0.4191.62 x64 cabinet, verifies its SHA-256, validates every expanded runtime file against the checked-in manifest, checks critical Microsoft signatures, and then recreates the embedded runtime archive. Release source archives may include the restored runtime for offline/reproducible builds.

Windows GitHub CI built and validated the Alpha 32 executable at release commit [db2af51](https://github.com/TechSavageWorks/Lenticulizer/commit/db2af51e311f0d9df2846d608f9a6f47ba1e92e9). See the [successful workflow](https://github.com/TechSavageWorks/Lenticulizer/actions/runs/41159999807) for source, runtime, .NET parity, UI-check, packaging and archive results. End-to-end updater installation/rollback on an existing user's Windows system and live Blender rendering are not yet verified.

Release notes and plans:

- [Alpha 31 baseline](docs/releases/alpha31-baseline.md)
- [Alpha 32 updater foundation](docs/releases/alpha32-updater-foundation.md)
- [Alpha 33 updater smoke-test plan](docs/releases/alpha33-updater-smoke-test.md)
- [Alpha 34 updater verification fix](docs/releases/alpha34-updater-verification-fix.md)
- [Alpha 35 updater test checklist](docs/releases/alpha35-updater-smoke-test.md)
- [Prepared CI validation](docs/CI.md)
</details>

No repository license has been established, so this README does not claim one.
