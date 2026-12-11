# fixer

- Warna: `#22D3EE`
- Permission: —
- Preset free (default): model `opencode/deepseek-v4.1-flash-free`, skill `antislop`, `antislop-code`, `replica-build`, `backend-and-db`, `antislop-copywriting`
- Preset openai: model inherit (`session`), skill `antislop`, `antislop-code`, `replica-build`, `backend-and-db`, `antislop-copywriting`
- Preset opencode-go: model inherit (`session`), skill `antislop`, `antislop-code`, `replica-build`, `backend-and-db`, `antislop-copywriting`

## Prompt append

### Skills

- Load `antislop` and `antislop-code` before writing or refactoring code; apply them to the diff, not the whole repo.
- Load `replica-build` only when implementing a replicated page from a design brief.
- Do not load design skills; designer owns visual decisions.
- Verify with the narrowest build/test command and report the exact result.
