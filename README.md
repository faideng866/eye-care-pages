# EyeCare Routine — GitHub Pages

Privacy policy and support pages for the [EyeCare Routine](https://github.com/faideng/eye-care-pages) iOS app.

| Page | URL |
|------|-----|
| Home | `https://faideng.github.io/eye-care-pages/` |
| Privacy | `https://faideng.github.io/eye-care-pages/privacy.html` |
| Support | `https://faideng.github.io/eye-care-pages/support.html` |

## App Store Connect

```
Support URL:          https://faideng.github.io/eye-care-pages/support.html
Privacy Policy URL:   https://faideng.github.io/eye-care-pages/privacy.html
```

Contact: faideng@163.com

## Deploy

Pages is served from the `main` branch root. Push any update to `main` to redeploy.

```bash
cd apps/eye-care-pages
git add .
git commit -m "Update pages"
git push
```

First-time setup (if repo does not exist yet):

```bash
gh auth login
gh repo create eye-care-pages --public --source=. --remote=origin --push
gh api repos/faideng/eye-care-pages/pages -X POST -f build_type=legacy -f source[branch]=main -f source[path]=/
```
