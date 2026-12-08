# 7z Secure Workspace

English | [日本語](README.ja.md)

Open a password-protected `.7z` archive as a VS Code workspace. Browse its files in Explorer, edit a note or a project file, and save your changes back to the same archive.

**Requirements** · Windows x64 · VS Code 1.136.1 or later

[Install from VS Code Marketplace](https://marketplace.visualstudio.com/items?itemName=Nishitox.7z-secure-workspace) · [Download a VSIX](https://github.com/Nishitox/7z-Secure-Workspace/releases)

![Sample archive open in VS Code. Explorer lists the files, and the Secure Text Editor shows notes.md.](media/readme/secure-editor.png)

## Get started

1. **Install the extension.** Open Extensions with `Ctrl+Shift+X`, search for **7z Secure Workspace**, and select **Install**. For a downloaded VSIX, choose **Extensions → … → Install from VSIX…**.
2. **Open your archive.** In the Activity Bar, select **7z Secure**, then **Open Encrypted Archive**. Pick a local `.7z` file. You can also run `7z Secure: Open Encrypted Archive` from the Command Palette (`Ctrl+Shift+P`) or [open a .7z file directly in VS Code](#open-a-7z-file-directly).

   ![The 7z Secure icon in the Activity Bar and the Open Encrypted Archive button in the Archive view](media/readme/open-archive.png)

3. **Choose a mode.** Pick **Secure Virtual** for a quick text edit, **Standard Virtual** for the regular VS Code editor, or **Materialized** if you need Git or external tools. Then enter the archive password.
4. **Edit and save.** Open a file from Explorer, make your changes, and press `Ctrl+S`. In either Virtual mode, this saves back to the archive. In Materialized mode, it saves to the temporary working folder, and the extension syncs the changes back to the archive. Select **Sync Materialized Now** in the **7z Secure** view to sync immediately.
5. **Close the archive.** In the **7z Secure** view, select **Close Encrypted Archive**. In Materialized mode, **complete Sync and Close before using the VS Code × button**.

The Marketplace and VSIX packages include the native bridge and `7z.dll`, so you can start using the extension right after installation. To install from a terminal, run `code --install-extension Nishitox.7z-secure-workspace`.

## Open a .7z file directly

Press `Ctrl+O` in VS Code and select a local `.7z` file, or double-click the file in the VS Code Explorer. When **7z Secure Workspace** opens, select a mode and enter the archive password.

![report-project.7z selected in the VS Code Explorer with the 7z Secure Workspace mode picker open](media/readme/direct-open.png)

If a different editor opens the file, run **View: Reopen Editor With…** from the Command Palette (`Ctrl+Shift+P`) and select **7z Secure Workspace**.

## Choose a mode

![VS Code mode picker showing Secure Virtual, Standard Virtual, and Materialized](media/readme/session-modes.png)

| Mode | Choose it when you want to… | Where your files are edited |
| --- | --- | --- |
| **Secure Virtual** | Read or edit text with the least exposure to other VS Code extensions | In the dedicated Secure Text Editor, with encrypted editor backups |
| **Standard Virtual** | Use the regular VS Code text editor and compatible extensions | In a virtual workspace, with decrypted text available to more VS Code features and extensions |
| **Materialized** | Run Git, shell commands, or external tools that need real files | In a plaintext folder under `%TEMP%`, with automatic and manual sync back to the archive |

Both Virtual modes avoid intentionally writing decrypted archive contents to disk during normal operation. Decrypted text still exists in process memory while you work. The [security model](docs/SECURITY.md) covers limits such as the clipboard, page files, and process dumps.

### Edit code in Standard Virtual

The regular VS Code editor provides syntax highlighting and find within a file (`Ctrl+F`).

![The regular VS Code editor in Standard Virtual mode showing JavaScript syntax highlighting and four search matches for records in app.js](media/readme/standard-virtual.png)

### Use Git and local files in Materialized

If your archive includes `.git`, use VS Code **Source Control** to view changes and diffs. The extension syncs `.git` with the rest of the working tree.

![VS Code Source Control in Materialized mode showing a modified README.md, its Git diff, and the main branch](media/readme/materialized-git.png)

Windows File Explorer shows the decrypted files under `%TEMP%\7z-secure-workspace-<random>\`. The files in that working folder are plaintext while you work.

![Windows File Explorer showing .git, app.js, README.md, and report.json in the Materialized working folder under Temp](media/readme/materialized-explorer.png)

Renaming a file can be treated as a deletion and an addition in the archive, which can change the original modified time or Windows attributes. If those attributes matter, choose Secure Virtual or Standard Virtual. [Materialized sync and metadata](docs/ARCHITECTURE.md#materialized-content-baseline-and-write-verification)

## Close the archive

> [!WARNING]
> **In Materialized mode, closing the window with × can leave plaintext files in `%TEMP%`.**
>
> Before exiting VS Code, select **7z Secure → Close Encrypted Archive → Sync and Close**.

In Materialized mode, a successful final sync removes the working folder using ordinary filesystem deletion. If the sync fails, the extension keeps the folder for recovery. If you already closed with **×** and the folder is still there, reopen that folder in VS Code and complete **Sync and Close**. Enter the archive password if prompted. [Final sync and cleanup details](docs/SECURITY.md#materialized-autosync-and-deletion)

For **Secure Virtual / Standard Virtual**, save your edits, then use **7z Secure → Close Encrypted Archive** or the **×** button in the top-right corner of the VS Code window.

Close and reopen the archive to switch modes.

## Manage encryption in Virtual modes

| What you want to protect | Where to change it |
| --- | --- |
| The **contents of one file** | Right-click the file in Explorer and choose **7z Secure: Toggle Data Encryption**. The **🔓** badge means that file’s contents are unencrypted. |
| **File and folder names** in the archive | Open **7z Secure** in the Activity Bar and select **Toggle Header Encryption**. This setting applies to the whole archive. |

![Toggle Header Encryption button in the 7z Secure Archive view](media/readme/header-encryption.png)

Turning Header Encryption off makes archive names visible without the password. Check **7z Header** in the VS Code status bar for the current setting.

You can mix encrypted and unencrypted file contents in the same archive. Saving an existing non-empty file in a Virtual mode keeps its data encryption setting. New non-empty file data is encrypted by default. Empty files have no data to encrypt, but Header Encryption can still protect their names.

## Documentation and support

- [Security model](docs/SECURITY.md) and [architecture](docs/ARCHITECTURE.md)
- [Development and build guide](docs/DEVELOPMENT.md), [regression testing](docs/TESTING.md), [native bridge protocol](docs/NATIVE_PROTOCOL.md), and [release packaging](docs/RELEASE.md)
- [Report a reproducible bug](https://github.com/Nishitox/7z-Secure-Workspace/issues). For security-sensitive findings, use GitHub Private vulnerability reporting when available. Keep real passwords, private archives, and sensitive plaintext out of reports. Support is best effort.

Developed by Nishitox with development assistance from OpenAI GPT-5.6 Sol. The extension source is under the [MIT License](LICENSE). Bundled components retain their [third-party licenses](THIRD_PARTY_NOTICES.md).
