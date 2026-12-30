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

## Use Ultron instead of Siri

Apple doesn't let any app replace Siri. A Shortcut gets close: you say "Ultron", ask, and hear Ultron's answer.
Pair the iPhone first (above). You need the **PC address** and **Pairing key** from **Settings > Phone**.

In the iPhone's **Shortcuts** app, make a new shortcut named **Ultron** with these actions, in order:

1. **Dictate Text**
2. **Get Contents of URL**
    - URL: the PC address followed by `/v1/ultron/ask`, like `https://my-mac.tail1234.ts.net/v1/ultron/ask`
    - Method: **POST**
    - Headers: add `x-ultron-phone` with the pairing key as its value
    - Request Body: **JSON**, with one **Text** field: key `text`, value **Dictated Text**
3. **Get Dictionary Value**: get the value for `text` in **Contents of URL**
4. **Speak Text**: **Dictionary Value**

Run it once by hand and allow what it asks for. Then choose how to start it:

- **Just say "Ultron"** (iOS 18 or newer): **Settings > Accessibility > Vocal Shortcuts**, add one, choose the
  Ultron shortcut and record the word "Ultron".
- **"Siri, Ultron"**: works as soon as the shortcut has that name.
- **Action button**: on iPhones that have one, **Settings > Action Button > Shortcut > Ultron**.

To stop Siri from answering as well, turn off its wake phrase and side button in Siri's settings. "Siri, Ultron" then
stops working too, so set up one of the other two first.

Follow-up questions work for ten minutes. The Mac must be awake with Ultron running, and Tailscale must be on.
The shortcut holds your pairing key: don't share the shortcut. If the key gets out, press **Unpair all phones**.

## What doesn't work here

| Feature | Mac | iPhone |
|---|---|---|
| Talk, type, camera questions | Yes | Yes, through the Mac |
| Pilot (controls the mouse or screen) | No | No |
| Floating desktop orb and tray icon | No | No |
| Hands-free wake word | No | Through a Vocal Shortcut (above) |
