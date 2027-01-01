"""Convert an extracted read-only R render artifact into website assets.

Usage: python website/publish_previews.py /path/to/extracted/artifact
The conversion to lossless WebP preserves every RGB pixel of R's resized PNG.
PDF bundles retain the original R-produced PDFs.
"""
from pathlib import Path
import hashlib
import json
import shutil
import sys
import zipfile
from PIL import Image, ImageChops

root = Path(__file__).resolve().parents[1]
artifact = Path(sys.argv[1]).resolve()
out = root / "docs" / "previews"
manifest = json.loads((artifact / "manifest.json").read_text())
for entry in manifest["images"]:
    folder = artifact / entry["style"] / entry["id"]
    png = folder / "preview.png"
    assert hashlib.sha256(png.read_bytes()).hexdigest() == entry["image_sha256"]
    target = out / entry["style"] / entry["id"] / "preview.webp"
    target.parent.mkdir(parents=True, exist_ok=True)
    with Image.open(png) as original:
        original = original.convert("RGB")
        original.save(target, format="WEBP", lossless=True, method=4)
        with Image.open(target) as copy:
            assert ImageChops.difference(original, copy.convert("RGB")).getbbox() is None
    entry["webp_sha256"] = hashlib.sha256(target.read_bytes()).hexdigest()
for style in manifest["styles"]:
    target = out / style / "r-figures.pdf.zip"
    with zipfile.ZipFile(target, "w", zipfile.ZIP_DEFLATED) as archive:
        for entry in manifest["images"]:
            if entry["style"] == style:
                pdf = artifact / style / entry["id"] / "plot.pdf"
                assert pdf.read_bytes().startswith(b"%PDF")
                archive.write(pdf, entry["id"] + ".pdf")
manifest["website_format"] = "lossless WebP (identical RGB pixels to R-generated resized PNG)"
(out / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
print(f"Published {manifest['count']} authentic R rendering previews.")
