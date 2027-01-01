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
The website uses synthetic examples and authentic R-rendered images, not browser-drawn charts. The read-only GitHub Actions workflow runs all templates across the four themes and uploads the R PNG/PDF artifact. To refresh website images, extract that artifact and run `python website/publish_previews.py /path/to/extracted/artifact` (requires Pillow); review the manifest and commit the generated `docs/previews/` files. This does not grant the workflow persistent repository write access. Each WebP is a lossless conversion of the R preview PNG, and each theme ZIP contains original R PDFs.

The static website does not require a server backend or API key.
