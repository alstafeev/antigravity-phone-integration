<p align="center">
  <h1 align="center">📱⚡ Antigravity Phone Integration</h1>
  <p align="center">
    <strong>Your iPhone is now a keyboard and screen viewer for your Mac.<br>
    Text a command from your couch. The AI executes it. iMessage delivers the visual receipts.</strong>
  </p>
  <p align="center">
    <a href="#-what-this-does"><img src="https://img.shields.io/badge/📱_iMessage-Native-25D366?style=for-the-badge" alt="iMessage Native"></a>
    <a href="#-how-it-works"><img src="https://img.shields.io/badge/🔒_Privacy-100%25_Local-success?style=for-the-badge" alt="100% Local"></a>
    <a href="#-what-this-does"><img src="https://img.shields.io/badge/📸_Sends-Text_·_Images_·_Video-blue?style=for-the-badge" alt="Text · Images · Video"></a>
    <a href="#-mobile-mode--your-phone-is-the-keyboard"><img src="https://img.shields.io/badge/🎤_Mobile_Mode-Remote_Control-purple?style=for-the-badge" alt="Mobile Mode"></a>
    <a href="#-quick-start"><img src="https://img.shields.io/badge/⚡_Setup-60_seconds-orange?style=for-the-badge" alt="60-second setup"></a>
    <a href="LICENSE"><img src="https://img.shields.io/badge/📜_License-MIT-yellow?style=for-the-badge" alt="MIT"></a>
  </p>
  <p align="center">
    <a href="#-the-big-claim">💥 The Claim</a> ·
    <a href="#-what-this-does">🤯 What It Does</a> ·
    <a href="#-how-it-works">🏗️ How</a> ·
    <a href="#-detailed-setup-instructions">⚡ Detailed Setup</a> ·
    <a href="#-mobile-mode-guide">📱 Mobile Mode</a> ·
    <a href="#-post-command-hook-guide">🎣 Hook Guide</a>
  </p>
</p>

---

> ## 💥 The Big Claim
>
> **You are not chained to your desk anymore.**
>
> Text `"pull the latest, run tests, send me a screenshot of the dashboard"` from a Jacuzzi. The Mac does it — locally, privately, with a real AI driving. A minute later your phone buzzes with the results in Messages. No Telegram bot. No $20/mo SaaS. No cloud API reading your commands. Just iMessage, AppleScript, and a background daemon that turns your iPhone into a full remote control for the Antigravity GUI application.
>
> **Free yourself from the chair. Your phone is now the keyboard.** 🛋️📱→💻

---

## 🤯 What This Does

You text Antigravity. The AI does things on your computer and texts you back — with **receipts**.

| You say 📲 | Antigravity does 💻 | You get 📥 |
|---|---|---|
| "grab me that article image" | Screenshots the image | 📸 Photo in iMessage |
| "screen record what you're doing" | Records the screen | 🎥 Video in iMessage |
| "summarize that YouTube video" | Watches + summarizes | 📝 Text reply |
| "make me a highlight reel" | Edits + compresses | 🎬 Produced video |
| "pull the repo and run tests" | Shell + git + reports | 💬 Pass/fail summary |
| "go find X and send it to me" | Browses + captures | 📦 Whatever you asked for |

---

## ⚡ Detailed Setup Instructions

Follow these instructions step-by-step to configure and install the integration:

### Step 1: Clone the Repository
Clone this integration repository to a local folder on your Mac:
```bash
git clone https://github.com/alstafeev/antigravity-phone-integration
cd antigravity-phone-integration
```

### Step 2: Initialize Configuration Template
Run the setup script for the first time. This creates a gitignored `config.sh` file from the template:
```bash
bash setup.sh
```

### Step 3: Populate your Config File
Open the newly created `config.sh` in the root of the repository and fill in your personal parameters:
* **`BUDDY`**: Set to your iPhone number including country code (e.g. `BUDDY="+15551234567"`).
* **`APPLE_ID_EMAIL`**: Set to your Apple ID email address (e.g. `APPLE_ID_EMAIL="you@example.com"`).
* **`ANTIGRAVITY_APP`**: Target GUI application name. Defaults to `"Antigravity"`.
* **`FFMPEG`**: Path to your system ffmpeg executable (typically `/opt/homebrew/bin/ffmpeg`).

### Step 4: Finish Installation
Run the setup script one more time to compile the custom Swift helpers, install scripts to the target folder, and wire status configurations:
```bash
bash setup.sh
```
This installs everything cleanly to the **`~/.antigravity-phone-integration/`** folder.

---

## 🔒 macOS System Permissions Guide

For macOS security reasons, you **MUST** grant specific permissions to the parent application running your terminal/commands (e.g., **Ghostty**, **Terminal**, or **iTerm2**). Open **System Settings ➔ Privacy & Security** and configure the following:

1. 📂 **Full Disk Access**:
   * **Why**: The background daemon needs permission to read the Messages SQLite database at `~/Library/Messages/chat.db` to listen to incoming texts.
   * **Action**: Locate **Full Disk Access**, click `+`, and add your terminal application.
2. ♿ **Accessibility**:
   * **Why**: AppleScript and System Events require assistive access to simulate keystrokes (`Cmd+V` paste and `Enter` keys) inside the Antigravity GUI application.
   * **Action**: Locate **Accessibility** and toggle the switch ON for your terminal application.
3. 🎬 **Screen & System Audio Recording**:
   * **Why**: The window capture utility uses `screencapture -l` to capture only the Antigravity window area instead of taking full desktop screenshots.
   * **Action**: Locate **Screen & System Audio Recording** and toggle it ON for your terminal application.

---

## 📱 Mobile Mode Guide

Mobile Mode turns your iPhone into a remote keyboard and viewer.

### How to Turn ON Mobile Mode
To start the daemon on your Mac, run:
```bash
bash ~/.antigravity-phone-integration/imessage-toggle.sh
```
* You will receive a confirmation iMessage on your iPhone.
* A background daemon (`imessage-listener.sh`) will start polling `chat.db` every 2 seconds.
* When a message arrives from your phone, the daemon uses AppleScript to bring the `Antigravity` GUI application to the front, focus its text box, paste the message, and hit `Enter` automatically.

### How to Turn OFF Mobile Mode
To stop the daemon and return to normal keyboard mode, you can do either:
* **From your phone**: Simply text the word **`stop`** to your iMessage thread. The daemon will capture it, shut down cleanly, and text back confirmation.
* **From your computer**: Run the toggle command again in your terminal:
  ```bash
  bash ~/.antigravity-phone-integration/imessage-toggle.sh
  ```

---

## 🎣 Post-Command Hook Guide

You can configure the integration to automatically text you status messages and screenshots after each step or command execution.

### Installation
Add the following line to your **`~/.gemini/settings.json`** (or `~/.gemini/antigravity/settings.json`) file:
```json
{
  "postCommand": "bash ~/.antigravity-phone-integration/post-command-hook.sh"
}
```

### Safety and Fallback Rules
To make the hook comfortable and non-intrusive, it implements the following logic:
1. **Working at Desk Check (Safety Guardrail)**: If Mobile Mode is turned OFF, the hook exits immediately without sending anything. You will **never** be spammed while typing commands at your computer.
2. **GUI App Detection**: If Mobile Mode is ON, it attempts to find the active `Antigravity` window, captures only the GUI layout, and sends the image.
3. **CLI/Terminal Fallback**: If the GUI application is closed or not running, the hook automatically searches for active window instances of your shell/IDE (**Ghostty**, **Terminal**, **iTerm2**, or **Xcode**), captures that window instead, and texts it to you.
4. **Text-Only Fallback**: If no terminal window can be identified, it falls back to sending only the text status update to conserve bandwidth and prevent sending full desktop spam.

---

## 🏗️ How It Works (Native Stack)

* **iMessage SQLite Reading**: The bash script reads incoming messages natively from `~/Library/Messages/chat.db` using sqlite3 commands. No third-party network APIs or gateways are used.
* **get_window_id**: A compiled Swift helper utilizing macOS `CoreGraphics` APIs to locate active window numbers without triggering accessibility alert panels.
* **copy_file_to_clipboard**: A compiled Swift helper interacting with AppKit `NSPasteboard` to copy raw file URLs to the system clipboard, allowing visual pasting into GUI drop areas.

---

## 🐛 Troubleshooting

* **Permission denied on `chat.db`**: Go to System Settings ➔ Privacy & Security ➔ Full Disk Access and ensure your terminal process is toggled ON.
* **System Events got an error / Assistive access not allowed (-1719)**: Go to System Settings ➔ Privacy & Security ➔ Accessibility and ensure your terminal process is toggled ON.
* **Screenshots are blank or fail**: Go to System Settings ➔ Privacy & Security ➔ Screen & System Audio Recording and ensure your terminal process is toggled ON.
