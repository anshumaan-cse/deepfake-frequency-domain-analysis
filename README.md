# Frequency-Domain Deepfake and Morph Detection

A Streamlit web app that detects deepfaked and morphed face images using **frequency-domain analysis (FFT and DCT)** together with a **CNN-based classifier**. Upload a known-real **reference image** and a **suspect image**, and the app returns a verdict (**GENUINE** or **MORPHED**) along with the evidence behind it: spectra, band-energy deltas, forensic metric checks, and a region-level heatmap of the face.

The model was trained on **~140,000 images** using **Google Colab**.

---

## Features

- **Two scan modes**: *Single Image Scan* and *Reference Comparison Scan*.
- **Verdict with score and threshold**: GENUINE or MORPHED, a score from 0 (genuine) to 1 (morphed), the decision threshold, and an auto-generated case ID (e.g. `FF-20261220-0001`).
- **Identity verification**: face similarity between reference and suspect using OpenCV SFace, shown against its own threshold.
- **Region-level evidence**: facial landmark mesh with a heatmap, and a table of evidence share and score drop for the right eye, left eye, mouth, nose, hairline/forehead, and both jawlines.
- **Spectrum comparison**: reference and suspect FFT spectra side by side, plus a radial power spectrum plot.
- **Band energy deltas**: low, mid, and high band energy for both images and the difference between them.
- **Metric status table**: eight forensic metrics checked against reference ranges, with flagged metrics listed first.
- **Live progress view** while the analysis runs.
- **Report generation** with a single click.
- Accepts JPG, JPEG, PNG, WEBP, BMP, TIF, and TIFF files up to 200 MB.

## How It Works

When you click **Run comparison**, the app runs this pipeline:

1. Decoding both images
2. Detecting and aligning faces
3. Extracting the reference spectrum
4. Extracting the suspect spectrum
5. Verifying identity
6. Comparing frequency signatures
7. Running the pair classifier
8. Calibrating the score and applying the threshold
9. Compiling findings

![Analysis pipeline](assets/01_analysis_pipeline.png)

Manipulating an image (face swap, GAN generation, morphing, re-compression) leaves traces that are hard to see but measurable in the frequency domain: changed high-frequency energy, periodic spectral peaks from upsampling, altered noise residuals, and JPEG blocking or double-compression patterns. The app measures these and compares them against the real reference image.

## Results and Output

### 1. Verdict

The app shows the verdict, score, threshold, case ID, and a score bar from *genuine* to *morphed*. Identity similarity is shown below it (for example, `0.673` against a threshold of `0.363` using `opencv-sface`).

![Verdict](assets/02_verdict.png)

### 2. Region-level evidence

A facial landmark mesh and heatmap show which parts of the face drive the result. Each region gets an **evidence share %**, a **score drop**, and a **flagged** marker.

| Region | Meaning |
|---|---|
| Eye region (right / left) | Area around each eye |
| Mouth | Lips and surrounding area |
| Hairline / forehead | Upper face boundary |
| Nose | Nose and bridge |
| Jawline (left / right) | Face contour |

![Region evidence](assets/03_region_evidence.png)

### 3. FFT spectrum comparison

The reference and suspect images are shown next to their FFT magnitude spectra, so differences in frequency structure are visible directly.

![FFT comparison](assets/04_fft_comparison.png)

### 4. Radial power spectrum and band energy deltas

The radial power spectrum plots mean power (log scale) against radial frequency bin for both images. The band energy table lists the **low**, **mid**, and **high** band energy of the reference and suspect, the delta between them, and `hf_lf_log` (log ratio of high to low frequency energy).

![Radial spectrum and band deltas](assets/05_radial_spectrum_band_deltas.png)

### 5. Metric status

Each metric is compared with its reference range and marked **PASS** or **FLAG**. Flagged metrics are listed first. The *delta* column shows the difference from the reference image's value.

![Metric status](assets/06_metric_status.png)

| Metric | What it measures |
|---|---|
| `band_high` | Share of FFT energy in the high band |
| `res_std` | Standard deviation of the high-pass noise residual |
| `band_hf_lf_log` | Log ratio of high vs low band FFT energy |
| `dct_blocking_score` | 8px JPEG blocking-grid score |
| `dct_double_jpeg_score` | Histogram periodicity of the first AC DCT coefficients |
| `peak_count` | Periodic spectral peaks above median + k·MAD (GAN upsampling grids) |
| `spectral_flatness` | Flatness of the power spectrum |
| `spectral_slope` | Slope of the log-log radial power spectral density |

The footer of the app shows the model version, backend, and training time (e.g. `model v3.0.0 (cnn backend) · trained 2026-11-20`).

## Model and Training

- **Classifier:** CNN backend (model v3.0.0), run as a pair classifier on the reference and suspect.
- **Forensic features:** FFT band energies, radial power spectrum statistics, noise residual statistics, DCT blocking and double-JPEG scores, and spectral peak counts.
- **Identity check:** OpenCV SFace.
- **Training:** ~140,000 images on Google Colab.
- The score is calibrated, then compared against a decision threshold to produce the verdict.

## Installation

```bash
git clone https://github.com/anshumaan-cse/deepfake-frequency-domain-analysis.git
cd deepfake-frequency-domain-analysis
python -m venv .venv
# Windows: .venv\Scripts\activate
# macOS / Linux: source .venv/bin/activate
pip install -r requirements.txt
```

Requires Python 3.10+. Place the trained model files in the `models/` folder.

## Usage

```bash
streamlit run app.py
```

Then open `http://localhost:8501` and:

1. Choose **Reference Comparison Scan** (or **Single Image Scan**).
2. Upload the real reference image and the suspect image.
3. Click **Run comparison**.
4. Review the verdict, region evidence, spectra, and metric table.
5. Click **Generate report** to export the findings.

## Project Structure

```
deepfake-frequency-domain-analysis/
|-- app.py              # Streamlit app
|-- requirements.txt
|-- README.md
|-- LICENSE
|-- models/             # trained model files
|-- assets/             # screenshots used in this README
```

## Limitations

- Results are decision support for a human reviewer, not forensic proof.
- Differences in lighting, pose, camera, or compression between the reference and suspect images can affect frequency metrics.
- The decision threshold controls the balance between false positives and false negatives.
- New generation methods not seen in training, such as newer diffusion models, may not be detected.

## License

Released under the [MIT License](LICENSE).
