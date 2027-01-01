# BioVisAtlas interactive gallery

The source of truth for R templates and palette data is `gallery/`. The static
website is hosted under `docs/`; `docs/gallery/`, `docs/data.js`, and the
downloadable ZIP are generated copies for GitHub Pages.

After editing templates, run from the repository root:

```bash
python website/build.py
python -m http.server 8000 --directory docs
```

Open http://localhost:8000. Commit the regenerated docs assets. The HTML,
JavaScript and stylesheet under docs/ are the website implementation.

To activate GitHub Pages, a repository owner must select Settings → Pages →
Build and deployment → Deploy from a branch → main → /docs → Save.
The website uses synthetic examples; the browser charts are interactive previews,
not actual R rendering. R outputs can be generated separately with
`cd gallery && Rscript tests/render_all.R`.

The static website does not require a server backend or API key.
