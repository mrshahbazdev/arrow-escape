# Arrow Escape

An arrow puzzle game that runs in the browser. Tap bent arrows in the right order so each one can slide off the board; tap a blocked arrow and you lose a heart. No ads, and progress is saved locally.

## Play

Open `index.html` in any modern browser, or serve this folder with any static file server.

## Features

- Unlimited levels, getting harder every level: bigger boards, more and longer arrows, fewer free arrows
- Every level's arrows form a different shape (Circle, Heart, Diamond, Star, Crescent, Hexagon, Ring, Cross, Flower, Shield and more, flipped/rotated on repeats)
- Very many arrows per level (65 on Level 1, up to ~98 later), drawn thinner as the count grows
- Step-by-step unlocking: complete a level to unlock the next; locked levels can be viewed as a preview only, not played
- 3 hearts, score, coins, combo streaks, hints, undo, restart, revive and star ratings
- Locked arrows, golden arrows and Boss levels every 10 levels
- Difficulty labels from Easy to God Mode, 3 themes, endless mode, sound effects
- Progress (level, stars, coins, best score, theme, sound) saved in localStorage
- English-only UI

## Android app

The `android/` folder contains the native Android wrapper (single Activity, full-screen portrait WebView) bundling the game from `android/app/assets/index.html` for offline play, with progress saved in localStorage.

- Package: `com.muhammad.arrowescape`, version 1.0
- Min Android: 7.0 (API 24), target Android 14 (API 34)
- `android/build.sh` builds the signed APK with the Android SDK build-tools (aapt2, d8, zipalign, apksigner); adjust the JDK/SDK paths at the top for your machine. Launcher icon PNGs and the debug keystore are not included in this repository.
