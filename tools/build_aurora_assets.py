#!/usr/bin/env python3
from __future__ import annotations

import argparse
from pathlib import Path

import cairosvg
from PIL import Image, ImageOps


def render_cover(source: Path, out_dir: Path) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)
    cover = out_dir / "cover.png"
    cairosvg.svg2png(url=str(source), write_to=str(cover), output_width=900, output_height=600)

    with Image.open(cover) as original:
        rgb = original.convert("RGB")
        ImageOps.fit(rgb, (1280, 720), method=Image.Resampling.LANCZOS).save(out_dir / "background.png", optimize=True)
        ImageOps.fit(rgb, (420, 95), method=Image.Resampling.LANCZOS).save(out_dir / "banner.png", optimize=True)
        ImageOps.fit(rgb, (64, 64), method=Image.Resampling.LANCZOS).save(out_dir / "icon.png", optimize=True)

    (out_dir / "titlename.txt").write_text("GEFORCE NOW X360", encoding="utf-8")
    (out_dir / "description.txt").write_text(
        "Xbox 360 native application preview. GeForce NOW streaming is not implemented in this build.",
        encoding="utf-8",
    )
    (out_dir / "publisher.txt").write_text("VUlkanDEVS-IO", encoding="utf-8")
    (out_dir / "developer.txt").write_text("GEFORCE-NOW-X360 community project", encoding="utf-8")
    (out_dir / "releasedate.txt").write_text("2026-12-11", encoding="utf-8")
    (out_dir / "genre.txt").write_text("Other", encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser(description="Create artwork in Aurora's User/Import format.")
    parser.add_argument("--source", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    if not args.source.is_file():
        raise SystemExit(f"Cover source not found: {args.source}")
    render_cover(args.source, args.output)
    required = ["cover.png", "background.png", "icon.png", "banner.png", "titlename.txt", "description.txt"]
    missing = [name for name in required if not (args.output / name).is_file()]
    if missing:
        raise SystemExit("Missing Aurora import assets: " + ", ".join(missing))
    print(f"Aurora import assets created: {args.output}")


if __name__ == "__main__":
    main()
