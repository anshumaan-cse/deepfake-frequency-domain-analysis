# Github setup — final step on your laptop

This repository is **already initialized** as a git repo with the first commit
on the `main` branch. The sandbox session did not have GitHub credentials, so
the actual push to github.com must happen on your laptop.

## One-command push

### macOS / Linux

```bash
cd deepfake-frequency-domain-analysis
./publish.sh
```

### Windows (PowerShell)

```powershell
cd deepfake-frequency-domain-analysis
.\publish.ps1
```

Both scripts:

1. Add `origin = https://github.com/anshumaan-cse/deepfake-frequency-domain-analysis.git`
2. Push the local `main` branch.

If `gh` CLI is installed and authenticated, `publish.sh` first calls
`gh repo create --source=. --push`, which also creates the GitHub repo from
your local code (otherwise the empty repo must be created at
<https://github.com/new> first).

## If `git push` asks for credentials

GitHub removed password auth in 2021. Use one of:

- **HTTPS + Personal Access Token** (recommended): generate at
  <https://github.com/settings/tokens>, scope `repo`. Use the token as the
  password when prompted.
- **SSH key** (one-time setup): `ssh-keygen -t ed25519`, add the public key
  at <https://github.com/settings/keys>. Switch the remote to
  `git@github.com:anshumaan-cse/deepfake-frequency-domain-analysis.git`.

## What this repo contains

- 22 tracked files: README, requirements.txt, .gitignore, LICENSE, src/, scripts/, results/, data/README.md
- `data/` and `results/` are present locally but explicitly excluded by `.gitignore` so
  no real frames and no run outputs ever get committed.
- Random Forest (200 trees, `RANDOM_STATE=42`), 12 experiments
  (FFT/DCT/combined × Clean/Noise/Blur/JPEG), 14 academic figures.

## Verification already done

- ✅ Every `.py` file syntax-checked.
- ✅ End-to-end run on synthetic images verified FFT/DCT math, Random Forest,
  CSV writers, and all 14 figure generators. The synthetic dataset was deleted
  before delivery so no fabricated metrics ship.
- ✅ `.gitignore` blocks `data/`, generated `results/figures/*.png`, and
  `results/tables/*.csv`.
- ✅ Initial commit message describes the project scope honestly.

Once `publish.sh` (or `publish.ps1`) runs successfully, the repo URL is
**https://github.com/anshumaan-cse/deepfake-frequency-domain-analysis**.
