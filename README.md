# ab-pd

**Abstractions for Pure Data (vanilla)**

![Pure Data](https://img.shields.io/badge/Pure%20Data-vanilla-1f6feb)
![Abstractions](https://img.shields.io/badge/abstractions-84%20%2B%205%20modules-2ea44f)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)

A collection of Pure Data abstractions written by Achim Bornhoeft. The
oldest date from 2006. They came out of composition, live electronics,
spatialisation and teaching work. The collection covers audio and
control utilities, envelopes and dynamics, pitch and time conversions,
random generators, sound-file handling, multichannel I/O and
spatialisation.

All abstractions are written in **Pd vanilla** and need no externals.
Nearly all of them come with their own help patch.

---

## Contents

- [Features](#features)
- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [Repository structure](#repository-structure)
- [Abstractions by category](#abstractions-by-category)
- [Credits and third-party code](#credits-and-third-party-code)
- [License](#license)
- [Author](#author)

---

## Features

- **84 abstractions and 5 larger modules**, sorted into 15 thematic
  folders
- **Vanilla only**: no externals, works on any platform that runs Pd
- **Help patches** (`<name>-help.pd`) with examples and creation
  arguments for nearly every abstraction
- **Ready-made modules** for concerts and installations: input/output
  channel strips, 8 × 8 I/O matrices, cue lists and spatialisation
  controllers for 4 and 8 channels
- **Test sound files** in [`samples/`](samples) that the help patches
  use

## Requirements

- [Pure Data](https://puredata.info/downloads/pure-data) (vanilla). A
  current version is recommended, 0.52 or newer, because the patches
  were saved in a recent Pd file format.
- An audio interface for the signal abstractions. The I/O and
  spatialisation modules are designed for up to 8 channels.

## Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/bornhoeft/ab-pd.git
   ```

2. Make the abstractions visible to Pd. Pd does **not** search
   subfolders, so add each category folder to the search path.

   **Option A: global search path (recommended)**

   Open *Pd → Preferences → Path…* and add the folders you need, for
   example:

   ```
   …/ab-pd/audio
   …/ab-pd/collected
   …/ab-pd/control
   …/ab-pd/dynamics
   …/ab-pd/in-out
   …/ab-pd/lists
   …/ab-pd/math
   …/ab-pd/pitch
   …/ab-pd/sequencing
   …/ab-pd/soundfiles
   …/ab-pd/spatialisation
   …/ab-pd/synthesis
   …/ab-pd/system
   …/ab-pd/timing
   …/ab-pd/utilities
   ```

   **Option B: per patch with `[declare]`**

   Relative paths are resolved from the location of your patch:

   ```
   [declare -path ab-pd/timing -path ab-pd/control -path ab-pd/math]
   ```

3. Restart Pd, or open a new patch, and create an object such as
   `[clock]` or `[frandom 0 10 2]`.

## Usage

- Type the name of an abstraction into an object box, with creation
  arguments where needed: `[expenv~ 100 0.7 1000 3]`.
- **Right-click → Help** opens the help patch, which documents
  arguments, inlets and outlets and has working examples.
- Abstractions ending in `~` process audio signals. All others work at
  control rate.
- Many abstractions have a small graphical interface (graph-on-parent).
  Some modules, for example `input~`, `output~` and `konrad`, let you
  switch the GUI on or off with a creation argument.

## Repository structure

```
ab-pd/
├── audio/            general signal processing and routing
├── collected/        abstractions by other authors (see Credits)
├── control/          message flow, gates, switches, keyboard input
├── dynamics/         envelopes, levels, metering, normalisation
├── in-out/           channel strips, I/O matrices, speaker test
├── lists/            list operations
├── math/             conversions, rounding, random generators
├── pitch/            frequency, MIDI, semitone and pitch-shift tools
├── samples/          test sound files used by the help patches
├── sequencing/       cue lists and step sequencing
├── soundfiles/       recording, playback and sound-file utilities
├── spatialisation/   panning and multichannel movement
├── synthesis/        oscillators and synthesis
├── system/           DSP and GUI handling
├── timing/           clocks, metronomes, time and tempo conversions
├── utilities/        patching helpers and GUI elements
├── LICENSE
└── README.md
```

## Abstractions by category

### audio

| Abstraction | Description |
|---|---|
| `bass-boost` | Frequency-dependent amplification (bass boost) |
| `eq-pow-mix~` | Equal-power crossfade between two audio inputs (0 = left input, 1 = right input) |
| `inswitch~` | Switches between two audio inputs, with a toggle or a crossfade time |
| `outswitch~` | Sends an audio signal to one of two outputs, with a toggle or a crossfade time |

### collected

Abstractions by other authors. See
[Credits](#credits-and-third-party-code).

| Abstraction | Description |
|---|---|
| `curved` | Turns a linear 0–1 movement into a curve. The argument sets the curve (−1 … 1, 0 = linear) |
| `dcblock~` | DC blocker: removes DC offset from a signal |
| `dust` | Random impulse generator in the style of SuperCollider's `Dust` |
| `list-sum` | Sum of all numbers in a list |
| `range` | Maps an input range to an output range, with an optional exponential factor: `[range 0 127 100 2000 1]` |

### control

| Abstraction | Description |
|---|---|
| `each` | Passes only every *n*-th message: `[each 4]` |
| `init` | Sends a number on load: `[init 1]` |
| `inswitch` | Switches between two control inputs with a toggle |
| `outswitch` | Sends control messages to one of two outlets with a toggle |
| `key-lock` | `[key]` with a toggle that locks all keyboard input |
| `konrad` | Threshold detection with high and low thresholds and a retrigger time. GUI optional: `[konrad 1 50 50 200 0 1]` |
| `line-receive` | `[receive]` with line interpolation: `[line-receive <name> <ms>]` |
| `mod-inv` | Inverts toggle or counter values (0 → 1, 1 → 0) |
| `once` | Lets only the first message through until reset |
| `one-bang` | Suppresses all bangs after the first one until reset |
| `revtgl` | Reversed toggle (0 → 1, 1 → 0) |
| `symbol-change` | Converts messages to symbols |
| `symmetric-gate` | Passes values within ± a range around a target value: `[symmetric-gate 10 0.3]` |

### dynamics

| Abstraction | Description |
|---|---|
| `adc-min-max~` | Measures the overall minimum and maximum level of an incoming signal |
| `arenv~` | Attack/release envelope set by duration, attack %, release % and a duration factor |
| `expenv~` | Exponential AR envelope: `[expenv~ <attack ms> <attack curve> <release ms> <release curve>]` |
| `exp-env~` | Exponentially curved envelope (`[vline~]` → `[pow~]`) |
| `normalize~` | Normalises an audio signal |
| `rnd-bang-env` | Random bang generator combined with a random envelope generator |
| `vu-meter` | Converts a signal into RMS and peak values (dBFS) for Pd's `[vu]` meter, with adjustable peak decay |

### in-out

| Abstraction | Description |
|---|---|
| `8-in-out~/` | 8 × 8 matrices that route hardware inputs to the patch and patch outputs to the audio interface. Presets for stereo, quad and octo setups (quad → stereo, octo → stereo, 4 → 4, 8 → 8) |
| `dac-4to2` | Maps output channels 1–4 onto channels 1–2 (quad → stereo fold-down) |
| `input~` | Input channel strip with gain, limiter, RMS/peak metering and recording: `[input~ <chan> <name> <gui 0/1>]` |
| `output~` | Output channel strip with the same features: `[output~ <chan> <name> <gui 0/1>]` |
| `speaker-test` | Speaker test with noise bursts moving around 2, 4, 8 or any number of channels |

### lists

| Abstraction | Description |
|---|---|
| `list-normalise-sum` | Normalises a list so that its elements add up to 1 |
| `nth` | Returns the *n*-th element of a list (0-based) |

### math

| Abstraction | Description |
|---|---|
| `bitoun~` | Converts a bipolar signal (−1 … 1) to a unipolar signal (0 … 1) |
| `untobi~` | Converts a unipolar signal (0 … 1) to a bipolar signal (−1 … 1) |
| `unsig~` | Samples an audio signal into control-rate numbers: `[unsig~ <interval ms>]` |
| `decimal` | Outputs numbers with a set number of decimal places: `[decimal 2]` |
| `delta` | Difference between successive incoming numbers |
| `frandom` | Floating-point random numbers with min, max, number of digits and seed: `[frandom 0 10 2 17]` |
| `frand-sym` | Symmetric floating-point random numbers (−x … +x) with digits and seed: `[frand-sym 2 1 12]` |
| `norep_random` | Random integers 0 … *n*−1 without direct repetitions: `[norep_random 10]` |
| `ptoc` | Polar to cartesian conversion (angle 0 … 2π) |
| `quant` | Quantises a stream of floats to the nearest multiple of a step: `[quant 0.4]` |
| `round` | Rounds to a given number of decimal places: `[round 2]` |

### pitch

| Abstraction | Description |
|---|---|
| `combtones` | Calculates combination tones (sum and difference tones) of two frequencies up to a given order, after Heinrich Husmann (*Vom Wesen der Konsonanz*, 1953) |
| `ftoc` | Frequency → cycle length in ms |
| `fton` | Frequency → MIDI note number and note name |
| `hz-to-semi` | Frequency → semitone transposition (440 Hz = no transposition) |
| `pitchshift-tape~` | Pitch shifter modelled on a rotating tape head. Transposition in semitones |
| `semi2srt` | Semitone transposition → playback-speed factor (12 → 2) |
| `transp-hz-semi` | Transposes a frequency by a number of semitones |
| `ttof` | Cycle length in ms → frequency |

### sequencing

| Abstraction | Description |
|---|---|
| `cuelist/` | Manual stepper for qlist files, keyboard controlled: `[cuelist 1 1-qlist.txt]` |
| `cuelist+clock/` | Cue list with clock. Space = next cue, backspace = previous cue, `r` = reset, a number jumps to that cue |
| `kbstep` | Keyboard step counter. Space = +1, backspace = −1, `r` = reset |

### soundfiles

| Abstraction | Description |
|---|---|
| `hdrec~` | Hard-disk recorder with optional timed recording and automatic file numbering |
| `make_pathname` | Builds numbered sound-file paths: `[make_pathname ../snd floete]` → `../snd/1-floete.aiff` |
| `playlist` | Plays sound files listed in a text file, navigated from the keypad (`+`, `−`, `1`–`9`, `0`): `[playlist playlist.txt]` |
| `snd-duration` | Duration of a sound file in ms (limited by Pd's maximum array size) |
| `timed-recording` | Timed hard-disk recording with automatic fade-in and fade-out and a file counter |

### spatialisation

| Abstraction | Description |
|---|---|
| `eq-pow-pan~` | Equal-power stereo panning |
| `rnd-pos` | Random x/y movements for spatialisation, with ranges and times for both axes |
| `spat-control-4ch/` | Spatialisation controller for 4 channels based on control points: lines, diagonals and random points. Movements can be recorded to and played back from text files |
| `spat-control-8ch/` | The same for 8 channels, with circular movements (radius, direction, start position, loop) |

### synthesis

| Abstraction | Description |
|---|---|
| `fm~` | Frequency-modulation synthesiser with randomly moving parameters, after Mark Polishook's SuperCollider FM tutorial: `[fm~ 440 1 1.02 1.5 4]` |
| `moddel~` | Synthesis with a modulated delay line and feedback |
| `pulse~` | Pulse oscillator with pulse-width modulation: `[pulse~ <freq> <width>]` |

### system

| Abstraction | Description |
|---|---|
| `audio-on-off` | Safe audio switch: DSP on, then fade up; fade down, then DSP off |
| `guinogui` | Template for opening an abstraction with or without its GUI: `[guinogui 0]` / `[guinogui 1]` |

### timing

| Abstraction | Description |
|---|---|
| `bangs` | Sends a number of bangs at a fixed interval: `[bangs 5 500]` |
| `beat-to-bpm` | Beat duration in ms → BPM |
| `bpm-to-beat` | BPM → beat duration in ms |
| `clock` | Settable stopwatch |
| `delmetro` | Like `[metro]`, but faster (sub-millisecond intervals): `[delmetro 0.01]` |
| `entry_points` | Counts the milliseconds between points in time |
| `hourglass` | Settable countdown (ms) with display |
| `mm-measures-to-min-secs` | Duration of a number of 4/4 measures at a given metronome marking, in minutes and seconds |
| `rnd-bang` | Bangs at random intervals: `[rnd-bang <on/off> <initial delay> <min ms> <max ms>]` |
| `score-duration` | Score duration from BPM and number of quarter notes |
| `time-converter` | Converts between seconds, milliseconds and samples |
| `timed-bangs` | Repeats a bang *n* times with a given delay |
| `timed-gate` | Suppresses input for a set time after each pass: `[timed-gate 3000]` |
| `timed-interval` | Time intervals in ms between successive bangs, counted from 0 |

### utilities

| Abstraction | Description |
|---|---|
| `hnslider` | Horizontal slider with number display |
| `node` | Extension node for control cords, for tidier patches. Click to toggle graph-on-parent |
| `node~` | Extension node for audio cords |

## Credits and third-party code

This repository includes code by other authors or code based on their
work. Their copyrights, and their licences where stated, still apply.

| Abstraction | Author / source |
|---|---|
| `curved` | © 2004 Hans-Christoph Steiner, released under the GNU GPL |
| `dcblock~` | slp, 2008 (based on the DC blocker at dsprelated.com) |
| `dust` | Dan Wilcox, 2008, taken from Pd's `delay-help.pd` |
| `list-sum` | [breedx2/pure-data](https://github.com/breedx2/pure-data/blob/main/abstractions/list-sum.pd) |
| `range` | © 2020 João Pais |
| `eq-pow-pan~`, `eq-pow-mix~` | After *equal power panning*, © 2005 Christopher Burns |
| `once`, `timed-interval` | Contain IEM's `once` by Thomas Musil and IOhannes m zmölnig |
| `list-normalise-sum` | Uses `[list-reduce]` and `[list-math]` from *list-abs* by Frank Barknecht and Mathieu Bouchard |
| `normalize~` | Adapted from a thread on the [Pd patch repository forum](https://forum.pdpatchrepo.info/topic/10559/normalize) |
| `vu-meter` | RMS/peak conversion based on the Pd documentation |
| `frandom`, `frand-sym` | List iteration based on Pd's `list-help.pd` |
| `fm~` | Modelled on Mark Polishook's SuperCollider tutorial *18_Frequency_modulation* |

## License

Achim Bornhoeft's own work is released under the [MIT License](LICENSE).
Third-party code keeps its original licence (see
[Credits](#credits-and-third-party-code)).

## Author

**Achim Bornhoeft**, composer
[bornhoeft.org](https://bornhoeft.org)
