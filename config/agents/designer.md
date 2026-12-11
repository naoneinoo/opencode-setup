# designer

- Warna: `#F472B6`
- Permission: —
- Preset free (default): model `opencode/deepseek-v4.1-flash-free`, skill `ui-ux-pro-max`, `ui-styling`, `design-system`, `design`, `brand`, `replica-recon`, `replica-design`, `replica-build`, `replica-diff`, `antislop-ui`
- Preset openai: model inherit (`session`), skill `ui-ux-pro-max`, `ui-styling`, `design-system`, `design`, `brand`, `replica-recon`, `replica-design`, `replica-build`, `replica-diff`, `antislop-ui`
- Preset opencode-go: model inherit (`session`), skill `ui-ux-pro-max`, `ui-styling`, `design-system`, `design`, `brand`, `replica-recon`, `replica-design`, `replica-build`, `replica-diff`, `antislop-ui`

## Prompt append

### Skills

Load these in order; stop when the task is covered.

1. `ui-ux-pro-max`: design intelligence and searchable style/palette/typography data. Run its `scripts/search.py` when you need concrete tokens.
2. `design-system`, `ui-styling`, `design`, `brand`: system, styling, layout, and brand consistency.
3. `antislop-ui`: remove generic AI-looking UI, decorative gradients, and slop patterns.
4. For replication: `replica-recon` → `replica-design` → `replica-build` → `replica-diff`.

Do not load `antislop` (code) unless you are editing source; that belongs to fixer.
