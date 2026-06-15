#!/usr/bin/env bash
# Create GitHub repo and enable Pages for eye-care-pages.
# Requires: gh auth login
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"
REPO_NAME="eye-care-pages"

if ! gh auth status >/dev/null 2>&1; then
  echo "Please log in first:"
  echo "  gh auth login"
  exit 1
fi

USER="$(gh api user -q .login)"
echo "GitHub user: $USER"

if [[ ! -d .git ]]; then
  git init
  git branch -M main
fi

git add index.html privacy.html support.html .nojekyll README.md
git diff --cached --quiet && echo "Nothing to commit" || git commit -m "Add EyeCare privacy and support pages"

if gh repo view "$USER/$REPO_NAME" >/dev/null 2>&1; then
  echo "Repo exists, pushing..."
  git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$USER/$REPO_NAME.git"
  git push -u origin main
else
  echo "Creating public repo $USER/$REPO_NAME ..."
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
fi

echo "Enabling GitHub Pages..."
gh api "repos/$USER/$REPO_NAME/pages" -X POST \
  -f build_type=legacy \
  -f 'source[branch]=main' \
  -f 'source[path]=/' 2>/dev/null || \
gh api "repos/$USER/$REPO_NAME/pages" -X PUT \
  -f build_type=legacy \
  -f 'source[branch]=main' \
  -f 'source[path]=/' 2>/dev/null || true

echo ""
echo "Done! URLs (may take 1-3 min to go live):"
echo "  https://$USER.github.io/$REPO_NAME/"
echo "  https://$USER.github.io/$REPO_NAME/privacy.html"
echo "  https://$USER.github.io/$REPO_NAME/support.html"
echo ""
echo "App Store Connect:"
echo "  Support URL:        https://$USER.github.io/$REPO_NAME/support.html"
echo "  Privacy Policy URL: https://$USER.github.io/$REPO_NAME/privacy.html"
