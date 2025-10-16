# VS Code Extensions Backup

This repository stores your list of VS Code extensions and scripts to export/import them so you can sync them across machines or push to GitHub.

Files:

- `extensions.txt` - list of extension identifiers (one per line) exported from a machine.
- `export-extensions.sh` - Bash script to export currently installed extensions to `extensions.txt`.
- `install-extensions.sh` - Bash script to install extensions from `extensions.txt`.
- `export-extensions.ps1` - PowerShell script to export extensions (Windows).
- `install-extensions.ps1` - PowerShell script to install extensions (Windows).
- `.gitignore` - ignores common OS and editor files.

Usage

On the source machine (to export):

In Bash (WSL, Git Bash, or macOS/Linux):
```
./export-extensions.sh
```

In PowerShell (Windows):
```
.\export-extensions.ps1
```

On the target machine (to install):

In Bash:
```
./install-extensions.sh
```

In PowerShell:
```
.\install-extensions.ps1
```

Notes

- These scripts use the `code` CLI shipped with VS Code. Ensure `code` is on your PATH. In Windows, open a Developer PowerShell or enable the `code` command from the Command Palette: "Shell Command: Install 'code' command in PATH".
- This repo stores only extension IDs, not full .vsix packages. For offline installs, see `Optional` section in this README.
