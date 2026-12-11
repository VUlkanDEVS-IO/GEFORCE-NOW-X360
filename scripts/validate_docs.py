from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
REQUIRED = [
    "README.md",
    "docs/FEASIBILITY.md",
    "docs/ARCHITECTURE.md",
    "docs/ROADMAP.md",
    "docs/DECISIONS.md",
]

errors = []
for relative in REQUIRED:
    path = ROOT / relative
    if not path.is_file():
        errors.append(f"Missing required file: {relative}")
        continue
    content = path.read_text(encoding="utf-8").strip()
    if not content:
        errors.append(f"Empty required file: {relative}")
    elif not content.startswith("# "):
        errors.append(f"Missing top-level Markdown heading: {relative}")

readme = ROOT / "README.md"
if readme.is_file():
    text = readme.read_text(encoding="utf-8")
    for required_phrase in ("não existe cliente funcional", "sem um PC retransmitindo", "docs/FEASIBILITY.md"):
        if required_phrase not in text:
            errors.append(f"README is missing required scope statement: {required_phrase}")

if errors:
    print("Documentation validation failed:")
    for error in errors:
        print(f"- {error}")
    sys.exit(1)

print(f"Documentation validation passed ({len(REQUIRED)} required files).")
