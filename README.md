# SYNTH

A monophonic subtractive synthesizer that runs in the browser, built on the Web Audio API. Two oscillators, a resonant filter with envelope modulation, an ADSR amp envelope, a live oscilloscope and a preset system — playable with the mouse, touch or your computer keyboard.

---

## Features

- **Two oscillators** — sine, sawtooth, square or triangle, each with octave (±2), semitone (±12), fine detune (±100 cents), level and on/off switch
- **Resonant filter** — low-pass, high-pass or band-pass, logarithmic cutoff from 20 Hz to 20 kHz, resonance (Q up to 30) and envelope amount
- **ADSR envelope** — drives the amplitude and modulates the filter cutoff (attack/decay up to 5 s, release up to 10 s)
- **Oscilloscope** — real-time waveform display from an `AnalyserNode`
- **Presets** — five factory sounds (Techno Bass, Acid Bass, Lead Synth, Pad, Pluck) plus your own presets, saved in the browser's `localStorage`
- **Two-octave on-screen keyboard** (C3–B4) with mouse and touch support, plus computer-keyboard playing
- **Knob controls** — drag vertically to change a value, hold Shift for fine adjustment, use the mouse wheel, or double-click to reset
- **Master volume and PANIC button** to silence any stuck note

---

## Stack

| Layer | Technology |
|---|---|
| Audio engine | Web Audio API (`OscillatorNode`, `BiquadFilterNode`, `GainNode`, `AnalyserNode`) |
| Frontend | Vanilla HTML/CSS/JavaScript, single file (`static/index.html`), SVG knobs |
| Server | Node.js + Express (static file server only) |

All sound is generated in the browser; the server only serves the page.

---

## Requirements

- [Node.js](https://nodejs.org) 18 or newer (includes npm)
- A modern browser with Web Audio support (Chrome, Firefox, Safari, Edge)

---

## Installation

```bash
git clone https://github.com/DirtyProds/synth.git
cd synth
npm install
```

---

## Usage

Start the server:

```bash
npm start
```

Then open [http://localhost:3333](http://localhost:3333) in your browser.

On macOS you can also use the launcher script, which installs dependencies, starts the server and opens the browser for you:

```bash
./run.sh
```

Browsers only start audio after a user gesture, so the sound engine initialises on the first note you play.

### Computer keyboard

| Keys | Notes |
|---|---|
| `A S D F G H J K L` | White keys, C3 to D4 |
| `W E T Y U O ;` | Black keys (C♯3, D♯3, F♯3, G♯3, A♯3, C♯4, D♯4) |

The synth is monophonic: playing a new note retriggers the envelope on that pitch.

### Saving presets

Shape a sound, click **SAVE** next to the preset selector and give it a name. Custom presets are stored in your browser and appear in the preset list alongside the factory ones.

---

## Project Structure

```
synth/
├── server.js          # Express static server (port 3333)
├── run.sh             # macOS launcher: npm install + start + open browser
├── package.json
└── static/
    └── index.html     # UI, audio engine and presets
```

---

## License

[MIT](LICENSE) © 2026 Daniel Candel

---

## Author

**Daniel Candel** — [github.com/DirtyProds](https://github.com/DirtyProds)
