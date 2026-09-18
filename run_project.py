# Top-level runner. Executes src.main with simple progress messages.

import sys
from src.main import main


if __name__ == "__main__":
    print("===== Frequency-Domain Analysis for Deepfake Detection Under Image Noise =====")
    print("Loading dataset...")
    print("Preprocessing images...")
    print("Creating distortions...")
    print("Extracting FFT features...")
    print("Extracting DCT features...")
    print("Training classifier (Random Forest)...")
    print("Evaluating model...")
    print("Saving results...")
    try:
        main()
    except FileNotFoundError as e:
        print(str(e))
        sys.exit(1)
