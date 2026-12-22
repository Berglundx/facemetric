# FaceMetric

A facial proportion analyser that runs entirely in the browser. Upload, paste or capture a face photo and it:

- detects 478 face landmarks (MediaPipe Face Landmarker),
- measures 19 ratios and angles: canthal tilt, eye shape and spacing, midface ratio, FWHR, nose and mouth ratios, jaw width and angle, chin-to-philtrum, facial thirds, facial index, symmetry and more,
- draws each measurement on the photo and explains it,
- scores each one against a commonly cited ideal range and gives a harmony score and a rating out of 10,
- suggests practical tips aimed at the lowest-scoring ratios.

The photo is analysed on your device and is never uploaded. The page needs an internet connection to fetch the detection library and model when it loads.

## Run it locally

The page has to be served over `http://localhost`; opening `index.html` directly as a file blocks the model download.

- Windows: double-click `Start FaceMetric.bat` (needs Python).
- Any system: `python serve.py 5179`, then open `http://localhost:5179/`.

## About the numbers

Ideal ranges come from classical facial canons, facial-aesthetics literature and looksmaxxing community conventions. They are preference averages, not laws, and they differ across ethnic backgrounds. The score describes the geometry of one photo; it cannot see skin, hair, expression or how someone comes across in person. Use a straight-on, neutral photo taken from 1.5 m or more for the most reliable result.

## Pro (paid unlock)

The app has a built-in paywall that stays **off** until you add a checkout link, so everything is free by default.

With the paywall on, free users get the rating, the overlay, 6 headline measurements, their most relevant tip, a safety note and the share card. Pro unlocks all 19 measurements, every tip, raw measurements in millimetres, a PDF report and progress tracking across scans.

Payments run through [Lemon Squeezy](https://www.lemonsqueezy.com), which handles checkout, tax and license keys. To switch it on:

1. Create a Lemon Squeezy store and a product called e.g. "FaceMetric Pro" with a one-time price.
2. In the product's settings, turn on **License keys** (an activation limit of about 5 devices works well).
3. Copy the product's checkout link (Share → checkout URL).
4. In `index.html`, near the top of the script, set `checkoutUrl` in the `PAY` block to that link, and `price` to the price you chose. Optionally set `storeId` and `productId` so keys from other products are rejected.
5. Upload the changed `index.html` to GitHub. The live site updates within a minute.

Buyers get a license key by email and paste it into the app's unlock window. The key is checked with Lemon Squeezy from the browser and remembered on that device; refunded or disabled keys stop working on the next visit.

To preview the paywall before setting up payments, open the site with `?paywall=preview` at the end of the address and unlock with the test key `FM-PREVIEW`.

Note: the paywall runs in the browser, so a technical user could get around it. That is a reasonable trade-off for a low one-time price on a site with no server.
