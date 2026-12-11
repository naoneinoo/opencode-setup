# Agent definitions

Digenerate dari `oh-my-opencode-slim.json` oleh `scripts/export-agents.py`.
Jangan edit manual; ubah JSON lalu jalankan ulang script.

| Agent | Deskripsi | Prompt append |
|---|---|---|
| [`orchestrator`](orchestrator.md) | — | ya |
| [`council`](council.md) | — | — |
| [`councillor`](councillor.md) | — | — |
| [`oracle`](oracle.md) | — | ya |
| [`explorer`](explorer.md) | — | ya |
| [`observer`](observer.md) | — | — |
| [`designer`](designer.md) | — | ya |
| [`fixer`](fixer.md) | — | ya |
| [`eksekutor`](eksekutor.md) | Eksekutor — pemeriksa kedua: menimbang ulang keputusan, memverifikasi klaim, dan mengecek hasil sebelum dianggap selesai | — |
| [`debugger`](debugger.md) | Traces errors and failing tests down to the root cause | — |
| [`researcher`](researcher.md) | Researches codebases and the web, returning a concise answer with sources | — |
| [`reviewer`](reviewer.md) | Reviews changes for correctness, regressions, and security issues (read-only) | — |
| [`tester`](tester.md) | Writes and runs tests, then reports coverage gaps | — |
