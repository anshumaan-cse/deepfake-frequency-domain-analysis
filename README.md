# Frequency-Domain Analysis for Deepfake Detection Under Image Noise

An experimental study that examines whether frequency-domain features can help distinguish
REAL from DEEPFAKE images, and how this performance changes when images are deliberately
degraded with Gaussian noise, Gaussian blur, and JPEG compression.

This repository contains a small, focused Python implementation for a B.Tech major project.
The code uses classical FFT / DCT analysis and a Random Forest classifier. It does not
contain deep learning, face recognition, or any pretrained model.

## Project Overview

The goal is to test a simple forensic-style hypothesis:

- Real and deepfake images have different statistical behaviour in the frequency domain.
- Controlled image degradations affect this behaviour.
- A simple classifier trained on these features can tell the two apart, with measurable
  accuracy, precision, recall, F1-score, and ROC-AUC.

## Project Objectives

1. Build a lightweight image-level pipeline for real-vs-deepfake classification.
2. Apply 2D FFT and 2D DCT to extract frequency-domain descriptors.
3. Run controlled experiments under clean, Gaussian-noise, blur, and JPEG conditions.
4. Compare FFT-only, DCT-only, and FFT+DCT feature sets using a Random Forest.
5. Produce reproducible tables and figures for an academic report.

## Methodology

1. Load image frames from a FaceForensics++ style folder structure.
2. Balance and split images source-wise (70% train / 30% test).
3. Preprocess (grayscale, resize to 224x224, normalize).
4. Generate four conditions per image: Clean, Gaussian Noise, Blur, JPEG.
5. Extract statistical frequency features (mean, std, total energy, low/high energy, ratio).
6. Train a Random Forest (200 trees, fixed random seed) for each combination.
7. Evaluate with Accuracy, Precision, Recall, F1-Score, and ROC-AUC.

## Dataset

FaceForensics++ contains real source sequences and manipulated versions (DeepFakes,
Face2Face, FaceSwap, NeuralTextures). For this image-based study you select frames from
those sequences and place them under the local `data/` directory, either as:

```
data/
  real/
  fake/
```

or as the standard FaceForensics++ tree (e.g. `data/original_sequences/...`,
`data/manipulated_sequences/...`). Use `scripts/prepare_dataset.py` to copy a balanced
subset from a local FaceForensics++ copy. **No dataset is downloaded by this project.**

## Technologies Used

- Python 3.10+
- NumPy
- OpenCV (cv2)
- SciPy
- Pandas
- scikit-learn
- Matplotlib

## Project Structure

```
deepfake-frequency-domain-analysis/
|-- README.md
|-- requirements.txt
|-- .gitignore
|-- LICENSE
|-- data/
|   |-- README.md
|-- src/
|   |-- __init__.py
|   |-- config.py
|   |-- dataset.py
|   |-- preprocessing.py
|   |-- distortions.py
|   |-- fft_analysis.py
|   |-- dct_analysis.py
|   |-- feature_extraction.py
|   |-- classifier.py
|   |-- evaluation.py
|   |-- visualization.py
|   |-- main.py
|-- results/
|   |-- README.md
|   |-- figures/
|   |-- tables/
|-- scripts/
|   |-- prepare_dataset.py
|-- run_project.py
```

## Installation

```bash
git clone https://github.com/<your-username>/deepfake-frequency-domain-analysis.git
cd deepfake-frequency-domain-analysis
python -m venv .venv
# Windows: .venv\Scripts\activate
# macOS / Linux: source .venv/bin/activate
pip install -r requirements.txt
```

## Dataset Setup

Place your image frames in one of the supported layouts under the local `data/` folder:

```
data/real/
data/fake/
```

If you only have a full FaceForensics++ tree, copy a balanced subset with:

```bash
python scripts/prepare_dataset.py --source /path/to/faceforensicspp --out data --n 500
```

If the dataset is missing, the program prints a clear instruction and exits.

## Running the Project

```bash
python run_project.py
```

Expected terminal output (simplified):

```
Loading dataset...
Preprocessing images...
Creating distortions...
Extracting FFT features...
Extracting DCT features...
Training classifier (Random Forest)...
Evaluating model...
Saving results...
Done.
```

## Output

- `results/tables/final_comparison.csv` — metrics for every experimental combination.
- `results/tables/train_features.csv`, `test_features.csv` — extracted feature tables.
- `results/figures/01_real_vs_deepfake.png`
- `results/figures/02_fft_dct_spectra_pair.png`
- `results/figures/03_clean_vs_distortions.png`
- `results/figures/04_accuracy_comparison.png`
- `results/figures/05_f1score_comparison.png`
- `results/figures/06_performance_under_distortion.png`
- `results/figures/07_confusion_matrix.png`
- `results/figures/08_roc_curve.png`

All numbers in CSVs come from the actual run of the script on your machine.

## Evaluation Metrics

- **Accuracy** — overall fraction of correctly classified images.
- **Precision** — among predicted deepfakes, how many are truly deepfake.
- **Recall** — among true deepfakes, how many we detect.
- **F1-Score** — harmonic mean of Precision and Recall.
- **ROC-AUC** — separation quality across thresholds.

## Limitations

- Frequency-domain features are a weak signal against modern diffusion-based generators.
- Image-level models ignore temporal cues that could help in video-only settings.
- The split relies on filename/source id whenever possible; if filenames do not encode
  source sequences, the split is done at the image level and leakage risk should be
  acknowledged.
- Fixed distortion parameters may not match the noise profiles of real-world pipelines.

## Reproducibility

- `RANDOM_STATE = 42` in `src/config.py`.
- Distortion parameters (noise std, blur kernel, JPEG quality) are fixed in `config.py`.
- A second user can clone the repo, install requirements, and rerun the experiment.
