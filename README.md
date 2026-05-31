<p align="center">
  <h1 align="center">📱⚡ Antigravity Phone Integration</h1>
  <p align="center">
    <strong>Your iPhone is now a keyboard for your Mac.<br>
    Text a command. The AI builds it. iMessage delivers the receipts.</strong>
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
    <a href="#-mobile-mode--your-phone-is-the-keyboard">📱 Mobile Mode</a> ·
    <a href="#-quick-start">⚡ Setup</a>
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

## 💬 iMessage — No Extra Apps Required

If you have a Mac and an iPhone, you already have iMessage. It's built in, encrypted, and the app you use every day. This project is a documented, working method for sending text, images, and video from your Mac to your iPhone using nothing but iMessage — no Telegram, no Discord, no third-party services required.

### 📎 How file sending actually works

Sending file attachments via AppleScript on macOS Sequoia is unreliable with the standard approach. The `send file to buddy` command fails silently — it returns success but the attachment never arrives on the phone.

**The method that works:**

```
1. Finder selects the file and copies it  (Cmd+C)
   → creates the correct clipboard type Messages accepts
2. open imessage://+1XXXXXXXXXX
   → opens/focuses the conversation
3. Cmd+V paste → Enter to send
   → delivered ✅
```

This works for images and video files. Video files over 95MB are automatically compressed first using Apple's hardware encoder so they fit within iMessage limits.

That's it. No extra apps. No accounts. No monthly fees. 🍎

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

## 📱 Mobile Mode — Your Phone Is the Keyboard

**This is the part that flips the whole thing around.** Toggle mobile mode on and a background daemon (`imessage-listener.sh`) starts watching `~/Library/Messages/chat.db` every two seconds. When a text arrives from your phone, the daemon automatically activates the Antigravity window, focuses the text input, and pastes the message directly — submitting it instantly. Antigravity replies? A short summary comes back to your phone via `imessage-send.sh`.

```
        🛋️  COUCH / JACUZZI / ANYWHERE                🖥️  DESK (AWAKE / FRONTMOST)
                      │                                         │
                      │  "commit the changes and push"          │
                      ▼                                         │
              📱 iPhone iMessage   ───────────────────────►  💻 Mac (awake — caffeinated)
                      ▲                                         │
                      │                                         ├── listener.sh reads chat.db
                      │                                         ├── activates Antigravity GUI
                      │                                         ├── pastes message + hits Enter
                      │                                         │   + runs agents / MCP tools
                      │  "✅ pushed to main (7 files)"          ├── texts the summary back
                      └─────────────────────────────────────────┘
```

**Short-reply contract:** phone replies are capped at 3 sentences so you can read them at a glance.

**Turn it on, walk away:**
```bash
bash ~/.antigravity-phone-integration/imessage-toggle.sh        # targets the Antigravity GUI window
# from here: your phone is the keyboard. text "stop" from the phone to turn it off.
```

---

## 🏗️ How It Works

```
Your iPhone 📲
     │
     ▼  iMessage
Your Mac 💻 (Antigravity GUI running)
     │
     ├── reads your message from Messages SQLite DB
     ├── executes the task (browse, record, screenshot, edit)
     └── sends result back → text / image / video
```

Antigravity reads incoming messages directly from `~/Library/Messages/chat.db` — no server, no API, no internet middleman. 100% local. 🔒

---

## ⚡ Quick Start

### Requirements
- 🍎 Mac (macOS 12+)
- 📱 iPhone with iMessage
- 🤖 [Antigravity GUI](https://github.com/alstafeev/antigravity-phone-integration) installed and running
- 🍺 `ffmpeg` — `brew install ffmpeg`
- 🐍 Python 3 + deps — `pip install -r studio-record/requirements.txt`
- ✅ Messages app signed into your Apple ID

### Setup (60 seconds)

```bash
# 1. Clone the repo
git clone https://github.com/alstafeev/antigravity-phone-integration
cd antigravity-phone-integration

# 2. Run setup — creates config.sh template
bash setup.sh

# 3. Fill in your details
nano config.sh
#   → Set BUDDY to your iPhone number (+15551234567)
#   → Set APPLE_ID_EMAIL to your Apple ID

# 4. Run setup again to install
bash setup.sh

# 5. Test it
~/.antigravity-phone-integration/imessage-send.sh "Hello from Antigravity! 👋"
```

---

## 📂 What's Inside

```
📁 scripts/
   📜 imessage-send.sh          — send a text message to your phone
   📜 imessage-send-image.sh    — send an image (PNG/JPG/GIF)
   📜 imessage-send-video.sh    — send a video (auto-compresses if >95MB)
   📜 imessage-toggle.sh        — toggle mobile mode on/off
   📜 imessage-receive.sh       — wait for your reply (polls Messages DB)
   🐍 build_production_video.py — full video editor: silence cut + title card + subtitles

🌐 browser-agent.py              — autonomous browser agent (CDP + MLX/Antigravity)

📁 studio-record/
   🎬 studio_record.py          — recording app (screen / webcam / PiP)
   📄 requirements.txt          — Python deps
   📄 README.md                 — setup + API docs
   🖼️  backgrounds/              — 32 virtual backgrounds included

📁 examples/
   🎬 uv-jars-example-output.mp4 — produced with this exact pipeline

📄 config.example.sh            — your personal settings template
📄 setup.sh                     — one-command installer
```

---

## 🎬 The Video Pipeline

Antigravity can build **fully produced videos** from raw screen recordings and send them to your phone:

```
Raw screen recording
       │
       ▼
✂️  Silence cut (keeps only the good parts)
       │
       ▼
🎨  Title card rendered (Pillow — Navy + Cyan style)
       │
       ▼
📝  Subtitles overlaid (timed to speech)
       │
       ▼
🏁  End card added
       │
       ▼
🗜️  Compressed to <95MB for iMessage
       │
       ▼
📲  Sent to your iPhone
```

See `scripts/build_production_video.py` for the full script. Customize title/end cards, branding, subtitle timing — it's all in there.

---

## 🌐 Browser Agent

Autonomous browser agent — the agent controls **Brave** directly via Chrome DevTools Protocol to grab anything from the web before sending it to your phone.

```bash
# Prerequisites: Brave with remote debugging + MLX server running
open -a "Brave Browser" --args --remote-debugging-port=9222
python ~/.local/mlx-native-server/server.py &

# Run it
python browser-agent.py "Find a cool article about X and screenshot it"
```

**Why it's different from normal browser automation:**

Most tools break on news sites because comment widgets and embedded content live inside cross-origin iframes + Shadow DOM. This agent uses raw CDP primitives that bypass all of that:

```
DOM.getDocument(pierce: true)   → sees through iframes + Shadow DOM
DOM.focus(nodeId)               → focuses any element regardless of origin
Input.insertText(text)          → types into anything
```

**Works with both local AI and cloud APIs** — just point it at the right server.

---

## 🎬 Studio Record

The repo includes **Studio Record** — a full dark-glass recording app with a built-in HTTP API so Antigravity can control it autonomously.

```bash
# Install deps
cd studio-record && pip install -r requirements.txt

# Download the ML model for background removal
curl -L -o studio-record/selfie_segmenter.tflite \
  "https://storage.googleapis.com/mediapipe-models/image_segmenter/selfie_segmenter/float16/latest/selfie_segmenter.tflite"

# Launch it
python studio-record/studio_record.py
```

Once running, the agent can control it:
```bash
curl -X POST http://127.0.0.1:17494/start?mode=screen   # 🔴 start recording
curl -X POST http://127.0.0.1:17494/stop                 # ⏹️  stop + save
curl http://127.0.0.1:17494/status                       # 📊 check status
```

**Recording modes:** `screen` | `face` | `screen_face` (PiP)
**32 virtual backgrounds** included — swap live in the UI 🌅

---

## 🔧 Permissions You'll Need

Grant these in **System Settings → Privacy & Security**:

| Permission | Why |
|---|---|
| 📂 **Full Disk Access** → Terminal / Antigravity | Read `~/Library/Messages/chat.db` |
| ♿ **Accessibility** → Terminal / Antigravity | Control Messages app to send |
| 🎬 **Screen Recording** → Terminal / Antigravity | Capture your screen / window |

---

## 🤖 Wiring Into Antigravity

Add this to your `AGENTS.md` so the agent knows how to use the pipeline:

```markdown
## 📱 iMessage Agent

Send/receive iMessages to control Antigravity from your phone.

### Send a message:
bash ~/.antigravity-phone-integration/imessage-send.sh "Your message"

### Send an image:
bash ~/.antigravity-phone-integration/imessage-send-image.sh /path/to/image.png

### Send a video:
bash ~/.antigravity-phone-integration/imessage-send-video.sh /path/to/video.mp4

### Wait for reply:
bash ~/.antigravity-phone-integration/imessage-receive.sh

### Toggle mobile mode (starts the background listener):
bash ~/.antigravity-phone-integration/imessage-toggle.sh
```

---

## 💡 Pro Tips

- 🔄 **Loop it** — The loop can run in a send → wait → reply cycle indefinitely. Text "stop" to end it.
- 📹 **Screen recordings** — The agent uses the Studio Record API (`http://127.0.0.1:17494`) to start/stop recordings programmatically.
- 🗜️ **Video compression** — `imessage-send-video.sh` auto-compresses anything over 95MB using Apple's hardware encoder (`h264_videotoolbox`) — fast and quality.
- 🔒 **`config.sh` is gitignored** — your phone number and email never leave your machine.

---

## 🐛 Troubleshooting

**Messages won't send?**
→ Check Accessibility permissions for Terminal in System Settings.

**Video not arriving on phone?**
→ The Finder clipboard trick is required — direct AppleScript file sends fail silently on iMessage. The script handles this automatically.

**`chat.db` permission denied?**
→ Grant Full Disk Access to Terminal (or your application).

**Receive script times out immediately?**
→ Double-check `BUDDY` and `APPLE_ID_EMAIL` in `config.sh` match what's in your Messages conversations.
