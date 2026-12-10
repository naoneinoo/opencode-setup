# WORKSPACE — apa yang aktif

Referensi cepat. Dokumen ini **tidak** dimuat ke context (hanya `AGENTS.md` +
`memory/MEMORY.md` yang masuk lewat `instructions`).

## Struktur

```
~/.config/opencode/
├── opencode.json          # permissions global, MCP, plugin, instructions
├── oh-my-opencode-slim.json # agent, preset, permission per agent
├── oh-my-opencode-slim/    # <agent>_append.md — prompt tambahan, dibaca saat sync config
├── AGENTS.md              # aturan global (selalu dimuat)
├── memory/
│   ├── MEMORY.md          # indeks memori (selalu dimuat, ~40 baris)
│   ├── RULES.md           # preferensi kerja (dibaca saat tugas non-trivial)
│   └── projects/_template/  # PROJECT_CONTEXT, DECISIONS, TASKS, KNOWN_ISSUES
├── workflows/
│   ├── task-protocol.md   # header TASK ID/STATUS/EVIDENCE, aturan delegasi
│   ├── verification.md    # 4 gate + verdict
│   └── security-policy.md # tier LOW/MEDIUM/HIGH
├── commands/              # /verify, /checkpoint, /handoff, /feature
├── scripts/verify-workspace.sh
└── skills/                # 25 skill
```

Skill domain baru: `backend-and-db` (API, auth, schema, migrasi),
`git-workflow` (branch, commit, PR, `gh`), `performance` (ukur dulu, baru
optimasi).

Memori proyek: `<project>/.opencode/memory/` (salin dari `memory/projects/_template/`).

## Batas teknis (jujur)

| Fitur | Status | Dasar |
|---|---|---|
| `permissions` global | aktif | `opencode debug agents` menampilkan 42 rule per agent, termasuk rule global |
| Permission per agent | aktif | edit/shell/skill per agent muncul di dump yang sama |
| Memory file-based | aktif sebagai konvensi + instruksi | file nyata, dimuat lewat `instructions`; tidak ada injeksi otomatis selain itu |
| `experimental.home_memory` | **tidak** diaktifkan | hanya bekerja bila direktori sesi = `$HOME`, membuat memory sendiri di data dir, dan isinya tidak di-load otomatis — duplikat dari sistem ini |
| Slash command | terdeteksi lewat konvensi `commands/*.md` | belum diuji di TUI pada sesi ini |
| Delegasi agent | didukung oleh `subagent` tool | sudah dipakai di sesi ini (explorer) |
| MCP | context7, gh_grep, playwright connected; stitch disabled | `opencode mcp list` |
| Prompt agent (`*_append.md`) | dibaca saat sync config, lalu **di-cache di `~/.local/share/opencode/opencode-stable.db`** | uji marker: perubahan file tidak muncul di `opencode debug agents` sampai server/config reload |
| Sidebar kanan (agent list) | 13 agent config tampil; `councillor-alpha/beta/gamma` **hidden by design** | `hidden` tidak ada di daftar field yang bisa dioverride (`model, variant, temperature, color, options, displayName, description, permission, ...`) |
| `sidebarShowHiddenAgents` | **bukan key valid** — tidak ada di schema, 0 kemunculan di `dist/` | sudah dihapus 2026-12-10 |
| Warna per councillor seat | **tidak didukung** — dua cara sudah dicoba dan gagal | `council.presets.<preset>.<seat>.color` diabaikan; `agents["councillor-*"]` justru **membuat plugin gagal load** (dump tinggal 7 agent builtin), sudah di-revert |
| Daftar agent di sidebar | dibaca dari `~/.local/share/opencode/storage/oh-my-opencode-slim/<hash>/tui-state.json` (`agentModels` + `agentColors`), satu file per direktori proyek | entri `atlas`/`quill` dibersihkan manual 2026-12-10 |
| `liveConfigRefresh` | **tidak jalan di Android** | `opencode.log`: `ERROR watcher backend not supported` → setiap perubahan config butuh restart |
| `gh` (GitHub CLI) | terpasang 2.106.0, **belum login** | `gh auth status` |

## Perubahan konfigurasi

- Backup: `~/.config/opencode.bak-2026-12-06-1426`, `~/.config/opencode.bak-2026-12-10-1822`
- Verifikasi: `scripts/verify-workspace.sh` → `RESULT: LULUS`
- 2026-12-10: perbaikan referensi skill mati (`requesting-code-review` → `simplify`/
  `bug-hunter`), klaim MCP Playwright dikoreksi jadi *connected*, `bug-hunter`
  dibuka untuk reviewer, tambah skill `backend-and-db`/`git-workflow`/`performance`,
  tambah command `/feature`, `gh` diinstal, checker diperluas.
- 2026-12-10: agent `atlas` dan `quill` dihapus (15 → 13 agent). Konsekuensi yang
  diterima: tidak ada lagi lane dokumen yang terkunci ke Markdown saja, sehingga
  dokumentasi ditangani `fixer` (akses edit penuh + shell, skill
  `antislop-copywriting` ditambahkan). Tidak ada lagi lane Office/Canva/otomasi.
  Ambang checker diturunkan ke 13, cek `quill` dibuang.
- 2026-12-10: 13 agent diberi warna unik (sebelumnya oracle/explorer/observer tiga biru
  yang hampir sama). Key mati `sidebarShowHiddenAgents` dihapus. Checker sekarang
  menolak warna duplikat dan key yang tidak ada di schema. Restart OpenCode perlu
  agar terbaca.
- Paket portable di `~/opencode-setup/opencode/` **belum** disinkron dengan
  perubahan ini; kalau `install.sh` dijalankan ulang, file lama akan menimpa.
