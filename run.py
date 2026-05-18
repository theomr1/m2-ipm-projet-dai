#!/usr/bin/env python3
"""
run.py — Concatenates all source files of a Java EE Maven project
into a single Markdown file for easy review/sharing.

Includes: pom.xml, .java, .jsp, and (optionally) other common config files.
"""

import os
from pathlib import Path

# === Configuration ===
PROJECT_ROOT = Path(__file__).parent.resolve()
OUTPUT_FILE = PROJECT_ROOT / "project_dump.md"

# Roots to scan (relative to PROJECT_ROOT). Only files under these will be included.
SCAN_ROOTS = [
    Path("src") / "main",
]

# Files at the project root to always include (e.g. pom.xml)
ROOT_FILES = {"pom.xml"}

# File extensions to include and their markdown language tag
EXTENSIONS = {
    ".java": "java",
    ".jsp": "jsp",
    ".jspf": "jsp",
    ".xml": "xml",
}

# Directories to skip
EXCLUDE_DIRS = {
    "target", "build", "out", ".git", ".idea", ".vscode",
    "node_modules", ".mvn", ".settings"
}

# Files to skip
EXCLUDE_FILES = {"project_dump.md", "run.py"}


def should_include(file_path: Path) -> bool:
    """Determine whether a file should be included in the dump."""
    if file_path.name in EXCLUDE_FILES:
        return False
    return file_path.suffix.lower() in EXTENSIONS


def get_language(file_path: Path) -> str:
    """Return the markdown code-fence language for a file."""
    return EXTENSIONS.get(file_path.suffix.lower(), "")


def collect_files(root: Path):
    """Collect files from SCAN_ROOTS plus any explicit ROOT_FILES."""
    collected = []

    # Project-root files (e.g. pom.xml)
    for name in ROOT_FILES:
        p = root / name
        if p.is_file():
            collected.append(p)

    # Walk each scan root
    for scan_root in SCAN_ROOTS:
        base = root / scan_root
        if not base.is_dir():
            print(f"  (skipping missing directory: {scan_root})")
            continue
        for dirpath, dirnames, filenames in os.walk(base):
            dirnames[:] = [d for d in dirnames if d not in EXCLUDE_DIRS]
            for filename in filenames:
                file_path = Path(dirpath) / filename
                if should_include(file_path):
                    collected.append(file_path)

    return sorted(set(collected))


def main():
    files = collect_files(PROJECT_ROOT)
    print(f"Found {len(files)} files to include.")

    with OUTPUT_FILE.open("w", encoding="utf-8") as out:
        out.write(f"# Project Dump — `{PROJECT_ROOT.name}`\n\n")
        out.write(f"Total files: **{len(files)}**\n\n")
        out.write("---\n\n")

        # Table of contents
        out.write("## Table of Contents\n\n")
        for f in files:
            rel = f.relative_to(PROJECT_ROOT).as_posix()
            anchor = rel.replace("/", "").replace(".", "").replace("_", "").lower()
            out.write(f"- [`{rel}`](#{anchor})\n")
        out.write("\n---\n\n")

        # File contents
        for f in files:
            rel = f.relative_to(PROJECT_ROOT).as_posix()
            anchor = rel.replace("/", "").replace(".", "").replace("_", "").lower()
            lang = get_language(f)

            out.write(f"## `{rel}`\n")
            out.write(f'<a id="{anchor}"></a>\n\n')

            try:
                content = f.read_text(encoding="utf-8")
            except UnicodeDecodeError:
                try:
                    content = f.read_text(encoding="latin-1")
                except Exception as e:
                    out.write(f"_⚠️ Could not read file: {e}_\n\n---\n\n")
                    continue

            out.write(f"```{lang}\n")
            out.write(content)
            if not content.endswith("\n"):
                out.write("\n")
            out.write("```\n\n---\n\n")

    print(f"✓ Markdown dump written to: {OUTPUT_FILE}")
    print(f"  Size: {OUTPUT_FILE.stat().st_size / 1024:.1f} KB")


if __name__ == "__main__":
    main()