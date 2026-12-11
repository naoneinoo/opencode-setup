# oracle

- Warna: `#7C9CF5`
- Permission: —
- Preset free (default): model `opencode/deepseek-v4.1-flash-free`, skill `simplify`
- Preset openai: model inherit (`session`), skill `simplify`
- Preset opencode-go: model inherit (`session`), skill `simplify`

## Prompt append

### Skills

- Load `simplify` before recommending a redesign; it keeps proposals minimal.
- Load `bug-hunter` when the decision involves auth, data integrity, or a security trade-off.
- Do not take over UI, implementation, or replication work; hand those to designer or fixer with a concrete brief.
