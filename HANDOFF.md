# Handoff: FaceMetric landing page

This file is for picking the work up in a new Claude session on another machine. Start the new session with: *"Read HANDOFF.md and continue."*

## Where things are

| | |
|---|---|
| Repo | `Berglundx/facemetric` |
| This branch | `landing-page`. It is **not merged**, so the live site is unchanged. |
| Live site | https://berglundx.github.io/facemetric/ (GitHub Pages, deployed from `main`, root folder) |
| Live site currently shows | The original app only: no Pro, no share card, no landing page |

## What this branch contains

1. **Share card and optional Pro paywall** (commit "Add share card and optional Pro paywall")
   - **Share result:** builds a story (1080x1920) or post (1080x1350) image, with or without the photo. It uses the native Share button where the browser supports it, otherwise it downloads the image.
   - **Pro unlock:** uses Lemon Squeezy license keys. Configure it in `PAY` at the top of the script in `app/index.html`.
     - While `PAY.checkoutUrl` is empty, the paywall is **off** and everything is free.
     - `?paywall=preview` shows the paywall for testing, and the test key `FM-PREVIEW` unlocks it.
   - **Pro-only features:** a PDF report (through print) and progress history (stored in `localStorage`).
2. **Landing page** (latest commit)
   - The scanner app has moved from `/index.html` to **`/app/index.html`**. Its logo links back to the landing page, and `app/?unlock` opens the unlock window when the paywall is on.
   - **New `/index.html`** is a professional landing page, inspired by the layout of qoves.com but with original copy and design. It has:
     - a hero with an animated landmark-mesh scan;
     - How it works;
     - the 19 measurements grouped by region;
     - a precision section;
     - a sample report;
     - male and female reference ranges;
     - privacy;
     - pricing;
     - FAQ;
     - a footer with an 18+ and not-medical disclaimer.
   - **Pricing card:** `PRO_LIVE` in the landing page script must match the app. While it is `false`, the card says Pro is free during launch.
   - **No fake testimonials or user counts.** Keep it that way.

## Still to do

1. **Generate the landing images with Gemini in Photoshop** (Photoshop 2027 → Generate Image → choose the Gemini model). Save them as JPGs in `assets/`, using exactly these names:
   - `assets/portrait-m.jpg`: a front-on studio portrait of a fictional man, neutral expression, soft even light, plain dark background, 4:5 portrait.
   - `assets/portrait-f.jpg`: the same for a fictional woman.
   - `assets/eye.jpg`: a close-up macro of one eye and brow, front-on, dark and moody, 5:4 landscape.

   Until these files exist, the page draws a face-mesh illustration in each slot automatically, so nothing breaks. Keep each file under about 400 KB (around 1600 px on the long side, JPEG quality 80).

   Notes from the first attempt:
   - Photoshop's home screen and menus don't respond to background clicks, so full mouse control is needed.
   - **Close or disconnect Parsec first.** It took over the mouse and the clicks ended up on the wrong computer.
2. **Test locally:** run `python serve.py 5178` and open http://localhost:5178/ for the landing page and http://localhost:5178/app/ for the scanner.
   - Check the 375 px mobile width.
   - Run a scan in the app.
3. **Publish** by merging `landing-page` into `main`, or by uploading the files through GitHub's web UI. **Ask the owner before publishing.**
   - Pages redeploys in about a minute.
   - Check https://berglundx.github.io/facemetric/ and https://berglundx.github.io/facemetric/app/ afterwards.
4. **Later:** when there is a Lemon Squeezy product, put its checkout URL and price into `PAY` in `app/index.html` and set `PRO_LIVE = true` in `index.html`.

## Files

- `index.html`: the landing page. It's self-contained, with Google Fonts and the MediaPipe mesh edges loaded from a CDN.
- `app/index.html`: the scanner. It uses MediaPipe FaceLandmarker 0.10.14 from jsdelivr, with unpkg as fallback, and the model from Google storage. Everything runs in the browser.
- `serve.py`: a local no-cache server. It is needed because the model won't load from `file://`.
- `Start FaceMetric.bat`: double-click it to run on port 5179 and open the browser.
- `README.md`: notes for users and setup, including the Pro setup steps.
