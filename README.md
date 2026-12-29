# Daily-Use-Utilities (DUU)

Small scripts for everyday tasks on Windows and Linux, all in one menu. :3

## Utilities

| Utility | Windows | Linux |
| --- | --- | --- |
| **CleanTemp** | Deletes the contents of `%TEMP%` and shows what was freed | Deletes the contents of `/tmp` (keeps system, SSH and tmux folders) and shows what was freed |
| **docxANDpdf** | `.docx` to `.pdf` and back for a whole folder | `.docx` to `.pdf` and back for a whole folder |
| **folderTOarchive** | Folder to `.zip` | Folder to `.tar.gz` |
| **pngANDjpg** | `.png` to `.jpg` and back for a whole folder | `.png` to `.jpg` and back for a whole folder |
| **SystemCheck** | Repairs system files with `DISM` and `sfc` | Checks package integrity (`debsums` or `pacman -Qkk`), without repairing |

Transparent areas in images are filled with white.

## Quick start

```bash
git clone https://github.com/RuslOFFICIAL/Daily-Use-Utilities.git
cd Daily-Use-Utilities
```

**Windows:** double-click `DUU-Windows.bat`.

**Linux:**

```bash
bash DUU-Linux.sh
```

Then enter the number of the utility you want.

You can also run `DUU-Launcher_Windows.bat` from the `Windows/` folder, or `DUU-Launcher_Linux.sh` from the `Linux/` folder.

### Administrator rights

**CleanTemp** and **SystemCheck** need them:

- **Windows:** right-click `Windows\DUU-Launcher_Windows.bat` and choose **Run as administrator**.
- **Linux:** run `sudo bash DUU-Linux.sh`.

The other utilities don't need them.

> [!WARNING]
> CleanTemp permanently deletes temporary files. Close your programs and save your work before running it.

## Requirements

| Task | Windows | Linux |
| --- | --- | --- |
| DOCX to PDF | Python, Microsoft Word | LibreOffice |
| PDF to DOCX | Python | Python 3, pip |
| PNG to JPG and back | Python | Python 3, pip |
| SystemCheck | Built-in tools | `debsums` (Debian/Ubuntu) |

The scripts don't install Python packages. Install `docx2pdf`, `pdf2docx` and `Pillow` yourself (on Linux, in a venv).
On Windows, Python has to be in `PATH`.

## Configuration

Files in `Configs/`:

- `Variables.conf` holds the version numbers.
- `DUU-Launcher_Info.conf` defines the menu, one option per line:

```text
Number|Label|FileName
```

`FileName` is the script's name without `.bat` or `.sh`.
The script must be in the `Windows/` or `Linux/` folder.
See `DUU-Launcher_Info.conf.example` for details.

## Building a release

Run the script for your target in `Compress-For-Release/`:

- `Windows-ZIP.bat` creates `Releases/DUU_<version>-Windows.zip`.
- `Linux-TARGZ.sh` creates `Releases/DUU_<version>-Linux.tar.gz`.

## Versioning

A change in the first two numbers means a notable change.
A change in the third means a small one.

See the [changelog](CHANGELOG.md).

## Contributing

See the [contributing guide](CONTRIBUTING.md), the [Code of Conduct](CODE_OF_CONDUCT.md) and the [list of contributors](CONTRIBUTORS.md).

Report security problems privately, as described in the [security policy](SECURITY.md).

## License

See the [license](LICENSE.md). By contributing, you agree that your contributions will be licensed under the project's [license](LICENSE.md).
