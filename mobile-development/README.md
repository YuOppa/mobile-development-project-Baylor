# Drop Lab • Mobile physics prototype


Tap to drop a ball. A rotating square changes its trajectory. Each landing zone counts new contacts, including repeat bounces. Try comparing drops directly over the square with drops near the edges.

## Run the Lua version

In the Solar2D Simulator (formerly Corona SDK), open main.lua in this folder. Use landscape orientation. Tap the strip just below the instructions. RESET clears the balls and counters. The simulation removes balls after eight seconds.

## Run the browser demo

Open index.html in a modern browser, or publish the repository root as a static site. Click or tap the playfield to drop balls. Keyboard users can focus the playfield and press Space to drop a ball in the middle.

## Origin and differences

The original prototype was designed with Drawn2Code, which generated Lua for Corona SDK. It used tap, frame and collision events, separate red and green hit counts, and impact audio. The original ball filename did not match its referenced asset.

This repository is a portfolio reconstruction. The rewritten Lua uses physics bodies, a rotating kinematic obstacle and vector shapes. It adds reset and cleanup, and omits the original audio and asset dependencies. The browser demo is a separate JavaScript adaptation with simplified collision physics and no ball-to-ball interactions. Its trajectories can differ from the Lua version. Neither version requires the old SDK installers or class assets.
