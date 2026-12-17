# ExiledAnvil releases

Public downloads of **ExiledAnvil**, the desktop build planner for Path of Exile 1 and 2.

**[Download the latest version](https://github.com/jercle/exiledanvil-releases/releases/latest)** · [All versions](https://github.com/jercle/exiledanvil-releases/releases) · [ExiledAnvil Web](https://app.exiledanvil.com)

This repository holds no code. It only mirrors the desktop app's releases so
anyone can download them. Each release is copied here, files and all, by the
Release workflow of the ExiledAnvil repository as soon as it is published.

## Which file do I want?

| System | File | What it is |
| --- | --- | --- |
| Windows | `ExiledAnvil-<version>-windows-amd64-setup.exe` | Installer: installs ExiledAnvil and adds it to the Start menu. |
| Windows | `ExiledAnvil-<version>-windows-amd64-portable.zip` | Portable: unzip anywhere and run `ExiledAnvil.exe`; nothing is installed. |
| macOS | `ExiledAnvil-<version>-macos-universal.dmg` | Open it and drag ExiledAnvil to Applications. Apple silicon and Intel. |
| macOS | `ExiledAnvil-<version>-macos-universal.zip` | The same app, zipped. |
| Linux | `ExiledAnvil-<version>-linux-x86_64.AppImage` | `chmod +x` it and run it; nothing is installed. |
| Linux | `ExiledAnvil-<version>-linux-amd64.deb` | Package for Debian and Ubuntu. |
| Linux | `ExiledAnvil-<version>-linux-x86_64.rpm` | Package for Fedora and openSUSE. |

The macOS app is not notarized by Apple: the first time, right-click it and
choose **Open**. On Linux it needs GTK 4 and WebKitGTK 6.0, which the
packages install for you.

Every release has a `SHA256SUMS.txt` to check the files against.

## Versions

ExiledAnvil and ExiledAnvil Web share version numbers: the same version has
the same features and calculations. Versions such as `0.2.0-beta.1` are
marked as prereleases.

Inside the app, the tab at the top of the window lists the latest downloads,
and **Help → Downloads and versions** lists every version released here.
