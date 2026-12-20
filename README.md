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
