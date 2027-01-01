"""Rebuild the GitHub Pages gallery from the source-of-truth gallery directory."""
from pathlib import Path
import csv
import json
import shutil
import zipfile

root = Path(__file__).resolve().parents[1]
gallery = root / "gallery"
docs = root / "docs"

categories = {
    "01": "降维", "02": "降维", "03": "细胞组成", "04": "细胞组成",
    "05": "细胞组成", "06": "表达与评分", "07": "表达与评分",
    "08": "表达与评分", "09": "差异表达", "10": "差异表达",
    "11": "表达与评分", "12": "功能富集", "13": "功能富集",
    "14": "细胞通讯", "15": "细胞通讯", "16": "质量控制",
    "17": "细胞通讯", "18": "细胞组成",
}
def scalar(v):
    try:
        return float(v)
    except (TypeError, ValueError):
        return v

data = []
for script in sorted((gallery / "single-cell").glob("*/plot.R")):
    folder = script.parent
    lines = (folder / "README.md").read_text(encoding="utf-8").splitlines()
    with (folder / "example.csv").open(encoding="utf-8", newline="") as f:
        reader = csv.DictReader(f)
        rows = [{k: scalar(v) for k, v in row.items()} for row in reader]
        columns = reader.fieldnames
    data.append({"id": folder.name, "title": lines[0].removeprefix("# "),
                 "category": categories.get(folder.name[:2], "其他"),
                 "summary": next((x for x in lines[1:] if x.strip()), ""),
                 "columns": columns, "rows": rows,
                 "script": script.read_text(encoding="utf-8")})
palettes = {}
with (gallery / "palettes/palette_catalog.csv").open(encoding="utf-8", newline="") as f:
    for row in csv.DictReader(f):
        palettes.setdefault(row["palette"], {"role": row["role"], "colors": []})["colors"].append(row["hex"])
(docs / "data.js").write_text(
    "window.BVA_DATA=" + json.dumps(data, ensure_ascii=False, separators=(",", ":")) +
    ";\nwindow.BVA_PALETTES=" + json.dumps(palettes, separators=(",", ":")) + ";",
    encoding="utf-8",
)
def ignore(directory, names):
    return [n for n in names if n in {"output", ".Rhistory", ".RData", ".Rproj.user"}]
if (docs / "gallery").exists():
    shutil.rmtree(docs / "gallery")
shutil.copytree(gallery, docs / "gallery", ignore=ignore)
with zipfile.ZipFile(docs / "BioVisAtlas_SingleCell_v0.1.0.zip", "w", zipfile.ZIP_DEFLATED) as z:
    for file in sorted((docs / "gallery").rglob("*")):
        if file.is_file():
            z.write(file, file.relative_to(docs))
print(f"Built {len(data)} templates and {len(palettes)} color palettes.")
