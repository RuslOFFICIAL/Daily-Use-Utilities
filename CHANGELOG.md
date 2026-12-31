# Changelog

All notable changes to **Daily-Use-Utilities** are listed here, newest first.

The format is based on [Keep a Changelog](https://keepachangelog.com/), and this project follows [Semantic Versioning](https://semver.org/).

Each version's date is the date of its last commit.

## [Unreleased]

## [8.0.2] - 2026-12-31

### Fixed
- Changed `&` to `&&` in batch where needed.

## [8.0.1] - 2026-12-29

### Security
- Restricted reading configuration files to only needed variables.

## [8.0.0] - 2026-12-29

### Changed
- Linux launcher runs utilities other than `CleanTemp` and `SystemCheck` without root.
- Windows conversion and archive utilities refuse to run as Administrator.
- Missing Python packages are no longer installed automatically.
- Launchers no longer remove download protection.
- `Compress-For-Release_Win.bat` runs only the two release scripts.

### Security
- Fixed code injection through file names in Windows `docxANDpdf` and `pngANDjpg`.
- Stopped Windows `CleanTemp` from following directory junctions when deleting files.
- Fixed PowerShell and CMD injection through paths in `folderTOarchive.bat` and `Windows-ZIP.bat`.
- Unpredictable temporary file name in `folderTOarchive.sh`.

## [7.8.1] - 2026-12-26

### Added
- `v` before version.

### Changed
- Rewrote `README.md`.
- `[]` names in `.md` files.

### Fixed
- Bug in Windows `docxTOpdf`.

## [7.8.0] - 2026-12-21

### Added
- `CHANGELOG.md`, `SECURITY.md`, `CONTRIBUTORS.md`, `.gitattributes`.
- `-r` flag to `read` commands in Linux scripts.
- `{}` to `$` variables in Linux scripts to prevent possible bugs.

### Changed
- Updated `.gitignore`.
- `#!/bin/bash` to `#!/usr/bin/env bash` in `.sh` scripts.

### Fixed
- Bugs.

## [7.7.4] - 2026-11-14

### Changed
- Updated `.gitignore` and release compression scripts (`Linux-TARGZ.sh`, `Windows-ZIP.bat`).

## [7.7.3] - 2026-11-07

### Changed
- Removed `you` phrasing across scripts, examples, and configuration files.

## [7.7.2] - 2026-11-06

### Changed
- Created directory via variable in `DUU-Linux.sh`.
- Replaced `set +H` with a Bash release check (`[ -n 5.3.15(2)-release ] && set +H`) across Linux scripts.

## [7.7.1] - 2026-10-30

### Changed
- Changed `LICENSE.md` from MIT to GPL and removed redundant license files from subdirectories.
- Replaced `echo && echo` with `echo -e "\n` and added extra newlines in Linux scripts.
- Updated `CONTRIBUTING.md`, `Y/n` prompts, and code formatting.

### Fixed
- Bugs in Linux scripts.

## [7.7.0] - 2026-10-20

### Added
- `Configs/DUU-Launcher_Info.conf.example`.

### Changed
- Updated `DUU-Launcher_Linux.sh` and `DUU-Launcher_Windows.bat`.

## [7.6.0] - 2026-10-20

### Added
- Execution loops in Windows and Linux utilities.

## [7.5.4] - 2026-10-20

### Added
- `LICENSE.md` (MIT), `CONTRIBUTING.md`, and `CODE_OF_CONDUCT.md`.

### Changed
- Added trailing newlines across scripts.

## [7.5.3] - 2026-09-18

### Added
- Deletion statistics to `CleanTemp` on both Windows and Linux.

## [7.5.2] - 2026-08-27

### Added
- Warning with full path output on Windows when the `Variables` file is missing.

### Changed
- Cosmetic updates across Linux scripts.

### Fixed
- Bugs in Windows scripts and `Compress-For-Release_Win.bat`.

## [7.5.1] - 2026-08-26

### Added
- `VARIABLES_FILE_NAME` variable across all Linux scripts.

### Removed
- `TempReleaseLinux` folder.

## [7.5.0] - 2026-08-25

### Changed
- Converted line endings from CRLF to LF across the Linux version.

### Fixed
- Bugs across Linux scripts.

## [7.4.0] - 2026-08-25

### Changed
- Converted line endings from CRLF to LF across the Linux version.

### Fixed
- Bugs across Linux scripts.

## [7.3.1] - 2026-08-23

### Changed
- Cosmetic update in `DUU-Linux.sh`.

## [7.3.0] - 2026-08-05

### Changed
- Replaced `read -p` and `read -r -p` with `read -r -e -p` in Linux scripts.
- Updated `README.md`.

## [7.2.1] - 2026-08-05

### Changed
- Updated `Configs/Variables.conf`.

## [7.2.0] - 2026-08-05

### Fixed
- Version number in Windows `pngANDjpg.bat`.

## [7.1.0] - 2026-07-31

### Changed
- Renamed `Conf-Files` directory to `Configs`.
- Removed tool subfolders inside the `Linux/` and `Windows/` directories.

## [7.0.0] - 2026-07-30

### Changed
- Renamed `.conf-files` directory to `Conf-Files`.

## [6.3.5] - 2026-07-26

### Changed
- Updated confirmation prompts in `CleanTemp` and `SystemCheck`.

## [6.3.4] - 2026-07-26

### Changed
- Cosmetic update for Windows `CleanTemp.bat`.

## [6.3.3] - 2026-07-25

### Changed
- Cosmetic updates in `docxANDpdf` and `pngANDjpg` for Windows and Linux.

## [6.3.2] - 2026-07-20

### Changed
- Cosmetic updates across Linux scripts.

## [6.3.1] - 2026-07-20

### Changed
- Updated `README.md`.

## [6.3.0] - 2026-07-20

### Changed
- Switched line endings to LF on Linux.

## [6.2.0] - 2026-07-17

### Changed
- Switched prompts in Linux scripts to use the Enter key.

## [6.1.0] - 2026-07-16

### Changed
- Updated `Compress-For-Release` with separate Windows and Linux packaging scripts (`Compress-For-Release_Win.bat`, `Windows-ZIP.bat`, `Linux-TARGZ.sh`).

## [6.0.0] - 2026-07-16

### Added
- Linux support with Bash equivalents (`DUU-Linux.sh`, `DUU-Launcher_Linux.sh`, `CleanTemp.sh`, `SystemCheck.sh`, `docxANDpdf.sh`, `pngANDjpg.sh`, `folderTOarchive.sh`).

## [5.3.1] - 2026-07-12

### Changed
- Cosmetic update in `Compress-For-Release.bat`.

## [5.3.0] - 2026-07-12

### Added
- `Compress-For-Release` utility.

## [5.2.1] - 2026-07-08

### Changed
- Switched to three-part version numbering and made slight cosmetic updates to `WindowsCheck.bat`.

## [5.2] - 2026-07-08

### Changed
- Cosmetic update in `WindowsCheck.bat`.

## [5.1] - 2026-07-08

### Changed
- Made temporary folder detection more reliable in `CleanTemp.bat`.

## [5.0] - 2026-07-08

### Added
- `WindowsCheck` and `CleanTemp` utilities.

### Changed
- Replaced `.lnk` launcher shortcut with `DUU.bat`.

## [4.2] - 2026-07-06

### Fixed
- Bug in `docxANDpdf.bat`.

## [4.1] - 2026-07-06

### Added
- `DUU-Launcher.lnk` to releases and fixed `docxANDpdf` naming.

## [4.0] - 2026-07-06

### Changed
- Combined `docxTOpdf` and `pdfTOdocx` into a single `docxANDpdf` utility.

## [3.0] - 2026-07-06

### Added
- `DUU-Launcher` and `pngANDjpg` utility.

## [2.0] - 2026-07-06

### Added
- `pdfTOdocx` utility.

## [1.1] - 2026-07-06

### Fixed
- Bug in `docxTOpdf.bat` and typos in `README.md`.

## [1.0] - 2026-07-06

### Added
- Initial release with `docxTOpdf`, `folderTOzip`, `.conf-files/Variables.conf`, `README.md`, and `.gitignore`.
