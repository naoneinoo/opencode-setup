#!/usr/bin/env python3
"""Render one markdown file per agent from oh-my-opencode-slim.json.

Run from anywhere:  python3 config/scripts/export-agents.py
Writes into config/agents/ (index + per-agent files). Regenerate after any
change to oh-my-opencode-slim.json so the repo stays the source of truth.
"""

from __future__ import annotations

import json
from pathlib import Path

CONFIG = Path(__file__).resolve().parent.parent
SOURCE = CONFIG / "oh-my-opencode-slim.json"
APPENDS = CONFIG / "oh-my-opencode-slim"
OUT = CONFIG / "agents"


def fmt_model(entry: dict) -> str:
    if entry.get("inheritModelFrom"):
        return f"inherit (`{entry['inheritModelFrom']}`)"
    if entry.get("model"):
        variant = f", variant `{entry['variant']}`" if entry.get("variant") else ""
        return f"`{entry['model']}`{variant}"
    return "—"


def fmt_list(values) -> str:
    if not values:
        return "—"
    return ", ".join(f"`{v}`" for v in values)


def demote(text: str) -> str:
    """Push headings down one level so embedded prompts stay under their section."""
    out = []
    for line in text.splitlines():
        if line.startswith("#") and not line.startswith("######"):
            out.append("#" + line)
        else:
            out.append(line)
    return "\n".join(out)


def fmt_permission(perm: dict) -> str:
    if not perm:
        return "—"
    return ", ".join(f"`{k}: {v}`" for k, v in sorted(perm.items()))


def main() -> None:
    data = json.loads(SOURCE.read_text(encoding="utf-8"))
    agents = data.get("agents", {})
    presets = data.get("presets", {})
    default_preset = data.get("preset", "")
    OUT.mkdir(parents=True, exist_ok=True)

    rows = []
    for name, cfg in agents.items():
        lines = [f"# {name}", ""]
        if cfg.get("description"):
            lines += [cfg["description"], ""]
        lines.append(f"- Warna: `{cfg.get('color', '—')}`")
        lines.append(f"- Permission: {fmt_permission(cfg.get('permission', {}))}")

        for preset_name, preset in presets.items():
            entry = preset.get(name)
            if not entry:
                continue
            label = f"{preset_name} (default)" if preset_name == default_preset else preset_name
            lines.append(f"- Preset {label}: model {fmt_model(entry)}, skill {fmt_list(entry.get('skills'))}")

        append = APPENDS / f"{name}_append.md"
        if append.is_file():
            lines += ["", "## Prompt append", "", demote(append.read_text(encoding="utf-8").strip())]

        if cfg.get("prompt"):
            lines += ["", "## Prompt", "", demote(cfg["prompt"].strip())]

        (OUT / f"{name}.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
        rows.append((name, cfg.get("description", ""), append.is_file()))

    index = [
        "# Agent definitions",
        "",
        "Digenerate dari `oh-my-opencode-slim.json` oleh `scripts/export-agents.py`.",
        "Jangan edit manual; ubah JSON lalu jalankan ulang script.",
        "",
        "| Agent | Deskripsi | Prompt append |",
        "|---|---|---|",
    ]
    for name, desc, has_append in rows:
        index.append(f"| [`{name}`]({name}.md) | {desc or '—'} | {'ya' if has_append else '—'} |")
    (OUT / "README.md").write_text("\n".join(index) + "\n", encoding="utf-8")
    print(f"{len(rows)} agent -> {OUT}")


if __name__ == "__main__":
    main()
