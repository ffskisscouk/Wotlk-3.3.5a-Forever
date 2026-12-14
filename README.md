# WotLK 3.3.5a Forever Installation Guide

## Requirements

- World of Warcraft: Wrath of the Lich King 3.3.5a client
- Internet connection (required to download game data files)

---

## Installation

### 1. Extract the Files

Extract the archive into the **root directory** of your WoW 3.3.5a client.

The files should be placed alongside `WoW.exe`, for example:

```text
World of Warcraft/
├── WoW.exe
├── down data files.ps1
├── down data files.sh
├── Data/
└── ...
```

Do **not** extract the files into a separate subfolder.

---

### 2. Download Required Data Files

The included download script will automatically download all required game asset files into the `Data` folder.

#### Windows

Right-click:

```text
down data files.ps1
```

and select:

```text
Run with PowerShell
```

#### Linux / Steam Deck

Open a terminal in the game folder and run:

```bash
chmod +x "down data files.sh"
./down\ data\ files.sh
```

#### Script Features

- Downloads all required game asset files
- Shows download progress
- Skips files that already exist
- Safe to run multiple times
- Can be reviewed and edited with any text editor

---

### 3. Launch the Game

Once all downloads have completed successfully, start the game using:

```text
WoW.exe
```

---

# About the Installer

This installer was created as a self-extracting archive using WinRAR.

If you prefer, you can inspect the contents of the installer before running it or manually extract the files using WinRAR or another compatible archive manager.

Download WinRAR:

https://www.win-rar.com/

---

# About the Download Scripts

The following files are plain text scripts:

```text
down data files.ps1
down data files.sh
```

You can open them with any text editor to review exactly what they do before running them.

These scripts do not modify your operating system or game client. Their only purpose is to download the required game asset files from the Project Reforged download server into the `Data` folder.

---

# Manual Downloads

If you do not wish to use the included scripts, all required files can be downloaded manually from:

https://projectreforged.github.io/wotlk/downloads/

Download the required patch files and place them into your game's `Data` folder.

---

# Troubleshooting

### Missing Patch Files

If the game fails to load custom content:

1. Run the download script again.
2. Verify the patch files exist inside the `Data` folder.
3. Ensure the files were extracted into the same folder as `WoW.exe`.

### PowerShell Script Will Not Run

If Windows blocks the PowerShell script:

1. Right-click `down data files.ps1`
2. Select **Run with PowerShell**
3. If prompted, allow the script to run

Alternatively, you can download the files manually from the Project Reforged downloads page.

### Linux / Steam Deck Script Will Not Run

Make the script executable:

```bash
chmod +x "down data files.sh"
```

Then run:

```bash
./down\ data\ files.sh
```

---

# Support

Before requesting support, please verify that:

- The archive was extracted into your WoW 3.3.5a installation folder.
- The download script completed without errors.
- All required patch files exist in the `Data` folder.
- The game is launched using `WoW.exe`.
