# How to publish to GitHub

## Option A — Using GitHub CLI (recommended)
1. Install: https://cli.github.com/ and run `gh auth login`.
2. Create the **profile** repo:
   ```bash
   cd Ahs0042_profile_repo
   git init
   git add . && git commit -m "chore: init profile README"
   gh repo create Ahs0042 --public --source=. --remote=origin --push
   ```
3. Create the **projects** repo:
   ```bash
   cd ../projects_portfolio_repo
   git init
   git add . && git commit -m "feat: portfolio + homelab prefill"
   gh repo create projects --public --source=. --remote=origin --push
   ```
4. Enable GitHub Pages for `projects`:
   - Go to **Settings → Pages** → “Deploy from a branch” → `main` → `/docs`.

## Option B — Using the GitHub website
1. Create a new public repo named **Ahs0042**. Upload files from `Ahs0042_profile_repo/`, commit.
2. Create a new public repo named **projects**. Upload files from `projects_portfolio_repo/`, commit.
3. Enable Pages as above.
