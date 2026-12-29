# Mac + iPhone setup

Ultron runs on the Mac. The iPhone uses it through a Home Screen web app, so the Mac must be on and awake.

**Don't use CrossOver.** Run Ultron natively, as below. The Windows version's screen control and
microphone features rely on Windows internals, and nobody has tested them under CrossOver.

## Mac

Needs macOS 14 or newer on Apple Silicon, and about 10 GB of free disk space.

1. Install [Homebrew](https://brew.sh), then in Terminal: `brew install uv node ollama`
2. Get this project: `git clone <this repository's address>`
3. Double-click **`Start Ultron.command`**. If macOS blocks it, run it from Terminal in this folder:
   `./"Start Ultron.command"`
4. It installs everything, asks which AI to use (you can skip every question and stay fully local), then
   opens Ultron in your browser. Allow the microphone when asked.

For a free cloud AI, pick NVIDIA and paste a key from [build.nvidia.com](https://build.nvidia.com).
Change it later with `./"Start Ultron.command" --setup`. After updating the code, use `--rebuild`.
Press Control-C in the Terminal window to stop Ultron.

## iPhone

1. Install [Tailscale](https://tailscale.com/download) on the Mac and the iPhone, with the same account.
2. In Ultron on the Mac: **Settings > Phone > Pair my phone**, then **iPhone, or no app: use the web app**.
3. Scan the code with the iPhone camera, then in Safari: **Share > Add to Home Screen**.
4. Open it from the Home Screen and paste the pairing key once more.

More detail: [Phone web app](../user-guide/phone.md).

## What doesn't work here

| Feature | Mac | iPhone |
|---|---|---|
| Talk, type, camera questions | Yes | Yes, through the Mac |
| Pilot (controls the mouse or screen) | No | No |
| Floating desktop orb and tray icon | No | No |
| Hands-free wake word from the desktop app | No | No, tap to talk |
