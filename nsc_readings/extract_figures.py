from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / ".local_py"))

from pypdf import PdfReader  # type: ignore


ROOT = Path("/Users/ellynkinkel/Documents/New project/nsc_readings/extractions")
MIN_WIDTH = 500
MIN_HEIGHT = 400
MIN_AREA = 200_000


def looks_like_figure(width: int, height: int) -> bool:
    return width >= MIN_WIDTH and height >= MIN_HEIGHT and (width * height) >= MIN_AREA


def extract_from_pdf(pdf_path: Path, figures_dir: Path) -> list[dict]:
    reader = PdfReader(str(pdf_path))
    manifest_rows = []
    figure_num = 1

    for page_idx, page in enumerate(reader.pages, start=1):
        try:
            images = list(page.images)
        except Exception:
            continue

        for img in images:
            pil = img.image
            width, height = pil.size
            if not looks_like_figure(width, height):
                continue

            ext = Path(img.name).suffix.lower() or ".png"
            out_name = f"figure_{figure_num:02d}{ext}"
            out_path = figures_dir / out_name
            pil.save(out_path)

            manifest_rows.append(
                {
                    "filename": out_name,
                    "page": page_idx,
                    "source_name": img.name,
                    "size": f"{width}x{height}",
                    "status": "extracted",
                    "notes": "direct embedded-image extraction",
                }
            )
            figure_num += 1

    return manifest_rows


def write_manifest(figures_dir: Path, rows: list[dict], pdf_present: bool) -> None:
    manifest = figures_dir / "figure_manifest.md"
    lines: list[str] = ["# Figure Manifest", ""]

    if not pdf_present:
        lines.append("- Status: pending")
        lines.append("- Notes: no local PDF available in this paper folder")
    elif not rows:
        lines.append("- Status: pending_review")
        lines.append("- Notes: no qualifying embedded figure images were extracted; this paper may need page rendering and manual cropping")
    else:
        lines.append(f"- Status: extracted_first_pass")
        lines.append(f"- Figures extracted: {len(rows)}")
        lines.append("")
        for row in rows:
            lines.append(f"- `{row['filename']}`")
            lines.append(f"  Page: {row['page']}")
            lines.append(f"  Source image name: `{row['source_name']}`")
            lines.append(f"  Size: {row['size']}")
            lines.append(f"  Status: {row['status']}")
            lines.append(f"  Notes: {row['notes']}")
            lines.append("")

    manifest.write_text("\n".join(lines).rstrip() + "\n")


def main() -> None:
    for folder in sorted(ROOT.iterdir()):
        if not folder.is_dir():
            continue

        figures_dir = folder / "figures"
        figures_dir.mkdir(exist_ok=True)

        for existing in figures_dir.glob("figure_*"):
            existing.unlink()

        pdfs = list(folder.glob("*.pdf"))
        if not pdfs:
            write_manifest(figures_dir, [], pdf_present=False)
            print(f"{folder.name}: no pdf")
            continue

        if len(pdfs) > 1:
            # Keep behavior predictable: use the first PDF in sorted order.
            pdfs = sorted(pdfs)

        rows = extract_from_pdf(pdfs[0], figures_dir)
        write_manifest(figures_dir, rows, pdf_present=True)
        print(f"{folder.name}: extracted {len(rows)} figure candidates")


if __name__ == "__main__":
    main()
