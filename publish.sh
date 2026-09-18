#!/usr/bin/env bash
# One-command publisher. Run this on YOUR LAPTOP, not from the sandbox.
# It pushes the local repo to github.com/anshumaan-cse/deepfake-frequency-domain-analysis.

set -e

REPO_URL="https://github.com/anshumaan-cse/deepfake-frequency-domain-analysis.git"

cd "$(dirname "$0")"

if ! command -v gh >/dev/null 2>&1; then
  if git remote get-url origin >/dev/null 2>&1; then
    echo "Remote 'origin' already set:"
    git remote -v
  else
    git remote add origin "$REPO_URL"
    echo "Added remote: $REPO_URL"
  fi

  echo "Pushing to origin/main..."
  git branch -M main
  git push -u origin main
else
  BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo main)
  echo "Using gh CLI to create repo (if missing) and push from current branch '$BRANCH'."
  gh repo create anshumaan-cse/deepfake-frequency-domain-analysis \
    --public \
    --description "Frequency-Domain Analysis for Deepfake Detection Under Image Noise using FFT and DCT." \
    --source=. \
    --remote=origin \
    --push || gh repo edit anshumaan-cse/deepfake-frequency-domain-analysis \
        --description "Frequency-Domain Analysis for Deepfake Detection Under Image Noise using FFT and DCT."
  git push -u origin "$BRANCH" || true
fi

echo "Done. Visit: https://github.com/anshumaan-cse/deepfake-frequency-domain-analysis"
