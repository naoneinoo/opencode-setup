# OpenCode Setup

Dokumentasi setup OpenCode pribadi. Repo ini menyimpan snapshot config agar bisa dipindah/di-restore dengan cepat.

> Catatan keamanan: file sensitif sudah di-**redact** (`config/opencode.json` untuk env STITCH, `config/service-stable.json` untuk password). Isi ulang nilai rahasia secara lokal, jangan commit.

## Ringkasan

- **Default agent**: `orchestrator`
- **Plugin**: `oh-my-opencode-slim@3.0.7`
- **LSP**: aktif
- **MCP**: `playwright` (local, aktif), `stitch` (nonaktif, key di-redact)
- **Instruksi global**: `~/.config/opencode/AGENTS.md` + `~/.config/opencode/memory/MEMORY.md`

## Struktur

```text
config/
├── AGENTS.md                  # aturan global semua agent
├── WORKSPACE.md               # aturan kerja workspace
├── opencode.json              # config utama OpenCode (MCP, permissions, plugin, dll)
├── oh-my-opencode-slim.json   # config plugin oh-my-opencode-slim
├── service-stable.json        # service password (REDACTED)
├── playwright-android-shim.cjs
├── commands/                  # /checkpoint, /feature, /handoff, /verify
├── workflows/                 # task-protocol, verification, security-policy
├── memory/                    # MEMORY.md, RULES.md, template project memory
├── oh-my-opencode-slim/       # append prompt per agent
├── agents/                    # definisi tiap agent (hasil generate)
├── scripts/                   # verify-workspace.sh, export-agents.py
└── skills/                    # skill lokal (25 skill)
```

## Config utama (`config/opencode.json`)

- `default_agent`: `orchestrator`
- `permissions`: read default allow; read `.env*` / `*id_rsa*` butuh konfirmasi (`ask`)
- `tool_output`: `max_lines=1000`, `max_bytes=40000`
- `mcp.servers.playwright`: local command `node .../playwright-android-shim.cjs --headless` (enabled)
- `mcp.servers.stitch`: local `npx -y @davideast/stitch-mcp` (disabled, env direduksi)
- `plugins`: `oh-my-opencode-slim@3.0.7`

## Agent prompt append (`config/oh-my-opencode-slim/`)

- `orchestrator_append.md` — orkestrasi/delegasi
- `designer_append.md` — UI/UX
- `fixer_append.md` — implementasi
- `explorer_append.md` — eksplorasi codebase
- `oracle_append.md` — arsitektur/risk/review

## Definisi agent (`config/agents/`)

Sumber kebenaran tetap `config/oh-my-opencode-slim.json` (model per preset,
skill, permission, prompt). Folder `config/agents/` adalah hasil generate:
satu file markdown per agent (13 agent) plus `README.md` sebagai index.

Regenerate setelah mengubah JSON:

```bash
python3 config/scripts/export-agents.py
```

Presets: `free`, `openai`, `opencode-go` — tiap preset memetakan model dan skill
per agent; agent `eksekutor`, `debugger`, `researcher`, `reviewer`, `tester`
punya prompt inline sendiri.

## Commands

- `config/commands/checkpoint.md`
- `config/commands/feature.md`
- `config/commands/handoff.md`
- `config/commands/verify.md`

## Workflows

- `config/workflows/task-protocol.md` — format delegasi (TASK ID / OBJECTIVE / STATUS / EVIDENCE)
- `config/workflows/verification.md` — gate verifikasi
- `config/workflows/security-policy.md` — aksi sensitif (HIGH tier perlu konfirmasi)

## Memory

- `config/memory/MEMORY.md` — index memori
- `config/memory/RULES.md` — aturan memori
- `config/memory/projects/_template/` — template memori per project (`PROJECT_CONTEXT`, `DECISIONS`, `TASKS`, `KNOWN_ISSUES`)

## Skills terpasang (25)

`antislop`, `antislop-code`, `antislop-copywriting`, `antislop-ui`, `backend-and-db`, `brand`, `bug-hunter`, `caveman`, `design`, `design-system`, `git-workflow`, `performance`, `replica-architect`, `replica-backend`, `replica-brand`, `replica-build`, `replica-deploy`, `replica-design`, `replica-diff`, `replica-entrepreneur`, `replica-launch`, `replica-recon`, `replica-test`, `ui-styling`, `ui-ux-pro-max`.

## Cara pakai / restore

1. Backup config lama:
   ```bash
   cp -r ~/.config/opencode ~/.config/opencode.bak.$(date +%Y%m%d-%H%M%S)
   ```
2. Salin config dari repo ini:
   ```bash
   mkdir -p ~/.config
   cp -r ./config ~/.config/opencode
   ```
3. Isi ulang secret yang di-redact (jika dipakai):
   - `config/opencode.json` → `mcp.servers.stitch.environment.STITCH_API_KEY` / `STITCH_ACCESS_TOKEN`
   - `config/service-stable.json` → `password`
4. Pastikan dependency yang dibutuhkan tersedia (contoh: `node`, `npx`, plugin `oh-my-opencode-slim`).
5. Jalankan verifikasi workspace:
   ```bash
   bash ~/.config/opencode/scripts/verify-workspace.sh
   ```

## Catatan

- Snapshot ini berisi path lokal dari device asal; sesuaikan path jika dipakai di mesin lain.
- Repo ini bersifat dokumentasi/setup pribadi. Review sebelum memakai di mesin lain.
