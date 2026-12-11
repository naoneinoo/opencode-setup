# explorer

- Warna: `#38BDF8`
- Permission: `edit: deny`, `webfetch: allow`, `websearch: allow`
- Preset free (default): model `opencode/deepseek-v4.1-flash-free`, skill `replica-recon`
- Preset openai: model inherit (`session`), skill `replica-recon`
- Preset opencode-go: model inherit (`session`), skill `replica-recon`

## Prompt append

### Skills

- Load `replica-recon` when the task is analysing a live site, screenshot, or visual reference. Use it for mapping structure and interaction, then report findings; do not implement.
- Skip skills for plain code searches and file reads; they add no value there.
