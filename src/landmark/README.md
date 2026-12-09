# LM — Landmark Extraction

**MediaPipe landmark extraction pipeline for BISINDO (Bahasa Isyarat Indonesia) Sign Language Recognition**

Processes raw sign language video recordings — extracting pose and hand landmarks using [MediaPipe Tasks API](https://developers.google.com/mediapipe/solutions/vision/pose_landmarker) for downstream deep learning classification. Designed for the **BISINDO** (Indonesian Sign Language) dataset with multi-signer, multi-word video recordings.

## Overview

```
videoset/  ──►  augmentation.sh  ──►  augmented/  ──►  extract.sh  ──►  data/  +  landmarked/
(raw MP4s)      (ffmpeg variants)     (10× videos)     (MediaPipe)      (.npz landmarks)
                                                                        (annotated MP4s)
```

The pipeline supports **5 signers**, **20 word classes**, and **5 repetitions** per signer (500 raw clips), with **10 augmentation variants** per source video (1 original + 9 augmented), yielding **5,000 total samples**.

## Directory Layout

| Path          | Purpose                                         |
| ------------- | ----------------------------------------------- |
| `videoset/{signer}/{word}/` | Raw input videos                                       |
| `augmented/{signer}/{word}/` | ffmpeg-augmented video variants (10 per source)      |
| `data/{signer}/{word}/`      | Extracted landmarks as compressed `.npz` arrays       |
| `landmarked/{signer}/{word}/` | Output videos with landmarks drawn on frames         |
| `reformated/`                | Re-encoded landmark videos (libx264)                 |
| `tasks/`                     | MediaPipe model files (`.task`)                      |
| `analysis/`                  | Dataset analytics report and visualizations          |

## Requirements

- **Python** ≥ 3.10
- **ffmpeg** (required for augmentation scripts)
- Python packages: `opencv-python`, `mediapipe`, `numpy`, `seaborn`

## Installation

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

Or via the included Makefile:

```bash
make venv
```

## Usage

### Full Pipeline

```bash
make all
```

This runs: `venv → augmentation.sh → extract.sh`

### Step by Step

**1. Data Augmentation** — generates 9 ffmpeg-based variants per video:

```bash
./augmentation.sh
```

Variants: `slow`, `fast`, `hflip`, `shift_left`, `shift_right`, `hflip_slow`, `hflip_fast`, `hflip_shift_left`, `hflip_shift_right` (plus `orig` copy).

**2. Landmark Extraction** — runs MediaPipe PoseLandmarker + HandLandmarker:

```bash
./extract.sh .venv
```

**3. Re-encode Output Videos** (optional, for compatibility):

```bash
./reformat.sh
```

### Manual Landmark Extraction

Export options:
1. **Landmark points only**: `--out-npy` (single) or `--out-npy-dir` (batch) saves compressed `.npz` files.
2. **Original video with landmarks drawn**: `--out-video` (single) or `--out-video-dir` (batch).
3. **Landmark only with blank video**: `--out-blank-video` (single) or `--out-blank-video-dir` (batch), or use `--blank` flag.

```bash
# Single video — export all 3 types in one pass:
python main.py single input.mp4 \
    --out-npy output.npz \
    --out-video output_annotated.mp4 \
    --out-blank-video output_blank.mp4

# Single video — landmark-only with blank video:
python main.py single input.mp4 --out-blank-video output_blank.mp4

# Batch folder — export to directories:
python main.py batch videos/ --recursive \
    --out-npy-dir data/ \
    --out-video-dir landmarked/ \
    --out-blank-video-dir landmarked_blank/
```

### Dataset Analysis

```bash
./analyze.sh .venv
```

Generates an analytics report with visualizations in `analysis/`.

## Extracted Landmarks

- **Pose** (9 upper-body keypoints): nose, shoulders, elbows, wrists, hips — shape `[T, 9, 4]` (x, y, z, visibility)
- **Hands** (21 landmarks per hand): 2 hands — shape `[T, 2, 21, 3]` (x, y, z)

Selected from MediaPipe's 33 full-body pose landmarks, retaining only the upper body keypoints relevant for sign language.

## MediaPipe Models

Place model files in `tasks/`:

- `pose_landmarker_heavy.task` — Heavy (most accurate) pose model
- `hand_landmarker.task` — Hand landmark model
- `face_landmarker.task` — Face landmark model (available but not extracted by default)

## Project Structure

| File              | Purpose                                              |
| ----------------- | ---------------------------------------------------- |
| `main.py`         | CLI entry point for landmark extraction              |
| `extractor.py`    | Core `LandmarkExtractor` class (MediaPipe Tasks API) |
| `augmentation.sh` | ffmpeg-based video augmentation                      |
| `extract.sh`      | Batch extraction orchestration                       |
| `analyze.py`      | Dataset analytics and visualization                  |
| `analyze.sh`      | Wrapper script to invoke `analyze.py` via venv       |
| `reformat.sh`     | Video re-encoding with libx264                       |
| `Makefile`        | Pipeline automation (`make all`)                     |

## License

This project is provided for research and educational purposes.
