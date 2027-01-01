"""Run each R plotting template and publish actual R-rendered PNG and PDF files."""
from pathlib import Path
import concurrent.futures
import hashlib
import json
import os
import re
import shutil
import subprocess
import tempfile
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
GALLERY = ROOT / "gallery"
PREVIEWS = ROOT / "docs" / "previews"
STYLES = ("atlas", "shanshui", "macaron", "dopamine")
SCRIPTS = sorted((GALLERY / "single-cell").glob("*/plot.R"))

def render(script, style, temp_root):
    slug = script.parent.name
    source = script.read_text(encoding="utf-8")
    selected, n = re.subn(r'(?m)^style\s*<-\s*"atlas"', f'style <- "{style}"', source, count=1)
    if n != 1:
        raise ValueError(f"Cannot set palette for {slug}")
    work = temp_root / style / slug
    work.mkdir(parents=True)
    program = work / "plot.R"
    program.write_text(selected, encoding="utf-8")
    output = work / "out"
    run = subprocess.run(["Rscript", str(program), str(script.parent / "example.csv"), str(output)],
                         cwd=GALLERY, text=True, capture_output=True, timeout=180)
    if run.returncode:
        raise RuntimeError(f"{slug}/{style}\n{run.stdout}\n{run.stderr}")
    png = output / "preview.png"
    pdf = output / "plot.pdf"
    if not png.is_file() or not pdf.is_file():
        raise RuntimeError(f"Missing R outputs: {slug}/{style}")
    dest = temp_root / "published" / style / slug
    dest.mkdir(parents=True)
    # The website thumbnail is a resize of the actual R raster, never a re-drawing.
    with Image.open(png) as image:
        image.load()
        original_size = list(image.size)
        image.thumbnail((1600, 1600), Image.Resampling.LANCZOS)
        image.convert("RGB").save(dest / "preview.png", optimize=True)
        web_size = list(image.size)
    shutil.copy2(pdf, dest / "plot.pdf")
    return {"id": slug, "style": style, "original_size": original_size,
            "web_size": web_size, "script_sha256": hashlib.sha256(script.read_bytes()).hexdigest(),
            "data_sha256": hashlib.sha256((script.parent / "example.csv").read_bytes()).hexdigest(),
            "image_sha256": hashlib.sha256((dest / "preview.png").read_bytes()).hexdigest()}

def main():
    if not SCRIPTS:
        raise RuntimeError("No templates discovered")
    with tempfile.TemporaryDirectory(prefix="biovisatlas-r-") as temp:
        temp_root = Path(temp)
        jobs = [(s, style) for s in SCRIPTS for style in STYLES]
        records, failures = [], []
        with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
            futures = {pool.submit(render, script, style, temp_root): (script.parent.name, style) for script, style in jobs}
            for future in concurrent.futures.as_completed(futures):
                try:
                    record = future.result()
                    records.append(record)
                    print("OK", record["id"], record["style"], flush=True)
                except Exception as exc:
                    failures.append(str(exc))
                    print("ERROR", exc, flush=True)
        if failures:
            raise RuntimeError(f"{len(failures)} of {len(jobs)} renderings failed")
        manifest = {"renderer": "Rscript", "count": len(records),
                    "styles": list(STYLES),
                    "r_version": subprocess.check_output(["Rscript", "-e", "cat(R.version.string)"], text=True),
                    "source_commit": os.environ.get("GITHUB_SHA", ""),
                    "images": sorted(records, key=lambda r: (r["id"], r["style"]))}
        generated = temp_root / "published"
        (generated / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
        if PREVIEWS.exists():
            shutil.rmtree(PREVIEWS)
        shutil.copytree(generated, PREVIEWS)
        print(f"Published {len(records)} real R plots and PDFs.", flush=True)

if __name__ == "__main__":
    main()
