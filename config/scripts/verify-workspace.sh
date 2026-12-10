#!/usr/bin/env bash
# Verify the OpenCode workspace config. Read-only. Exit 0 = all checks pass.
set -uo pipefail
C="${HOME}/.config/opencode"
fail=0
ok()   { printf '  OK   %s\n' "$1"; }
bad()  { printf '  FAIL %s\n' "$1"; fail=$((fail+1)); }
chk()  { if out=$(eval "$2" 2>&1); then ok "$1"; else bad "$1"; [ -n "$out" ] && printf '       %s\n' "$out"; fi; }

json() { node -e 'JSON.parse(require("fs").readFileSync(process.argv[1],"utf8"))' "$1"; }

echo "== config =="
chk "opencode.json parses"            "json $C/opencode.json"
chk "oh-my-opencode-slim.json parses" "json $C/oh-my-opencode-slim.json"
chk "default_agent set"               "node -e 'const c=require(process.argv[1]);process.exit(c.default_agent?0:1)' $C/opencode.json"

echo "== agents =="
n=$(node -e 'const c=require(process.argv[1]);console.log(Object.keys(c.agents||{}).length)' "$C/oh-my-opencode-slim.json")
[ "$n" -ge 13 ] && ok "agents declared: $n" || bad "agents declared: $n (expect >=13)"
chk "disabled_agents empty"  "node -e 'const c=require(process.argv[1]);process.exit((c.disabled_agents||[]).length===0?0:1)' $C/oh-my-opencode-slim.json"

echo "== skills =="
s=$(find "$C/skills" -maxdepth 1 -mindepth 1 -type d | wc -l)
[ "$s" -ge 22 ] && ok "skill dirs: $s" || bad "skill dirs: $s (expect >=22)"
m=$(find "$C/skills" -maxdepth 1 -mindepth 1 -type d ! -exec test -f '{}/SKILL.md' \; -print | wc -l)
[ "$m" -eq 0 ] && ok "every skill dir has SKILL.md" || bad "$m skill dirs without SKILL.md"

echo "== memory + workflows =="
for f in memory/MEMORY.md memory/RULES.md memory/projects workflows/task-protocol.md workflows/verification.md workflows/security-policy.md; do
  chk "exists: $f" "test -e $C/$f"
done
for f in PROJECT_CONTEXT.md DECISIONS.md TASKS.md KNOWN_ISSUES.md; do
  chk "template: $f" "test -f $C/memory/projects/_template/$f"
done

echo "== permissions (v2) =="
chk "top-level permissions present" "node -e 'const c=require(process.argv[1]);process.exit(Array.isArray(c.permissions)&&c.permissions.length?0:1)' $C/opencode.json"

echo "== agent permission enforcement =="
for pair in "reviewer edit deny" "eksekutor edit deny" "observer edit deny" "explorer edit deny" "researcher shell deny"; do
  set -- $pair
  chk "$1: $2=$3" "node -e 'const c=require(process.argv[1]);const p=(c.agents[process.argv[2]]||{}).permission||{};process.exit(p[process.argv[3]]===process.argv[4]?0:1)' $C/oh-my-opencode-slim.json $1 $2 $3"
done

echo "== commands =="
for f in verify checkpoint handoff feature; do
  chk "command: /$f" "test -f $C/commands/$f.md"
done

echo "== domain skills =="
for s in backend-and-db git-workflow performance; do
  chk "skill: $s" "test -f $C/skills/$s/SKILL.md"
done

echo "== wiring =="
chk "every agent has a unique color" "node -e '
const c=require(process.argv[1]);
const names=Object.keys(c.agents), cols=[], miss=[];
for (const n of names){const k=(c.agents[n].color||\"\").toLowerCase(); if(!k) miss.push(n); cols.push(k);}
const dup=cols.filter((x,i)=>x&&cols.indexOf(x)!==i);
if(miss.length||dup.length){console.error(\"tanpa warna:\"+miss.join(\",\")+\" duplikat:\"+[...new Set(dup)].join(\",\"));process.exit(1);}' $C/oh-my-opencode-slim.json"
chk "no unsupported keys" "node -e '
const schema=require(process.argv[1]+\"/oh-my-opencode-slim.schema.json\");
const c=require(process.argv[2]+\"/oh-my-opencode-slim.json\");
const bad=Object.keys(c).filter(k=>k[0]!==String.fromCharCode(36)&&!(k in schema.properties));
if(bad.length){console.error(\"key tak dikenal: \"+bad.join(\", \"));process.exit(1);}' /data/data/com.termux/files/home/.bun/install/cache/oh-my-opencode-slim@3.0.7@@@1 $C"
chk "reviewer may load bug-hunter" "node -e 'const c=require(process.argv[1]);const p=((c.agents.reviewer||{}).permission||{}).skill||{};process.exit(p[\"bug-hunter\"]===\"allow\"?0:1)' $C/oh-my-opencode-slim.json"
chk "no dead skill refs in presets" "! grep -q 'requesting-code-review' $C/oh-my-opencode-slim.json"
chk "no dead skill refs in appends" "! grep -q 'requesting-code-review' $C/oh-my-opencode-slim/*.md"
chk "agent skills exist" "node -e '
const fs=require(\"fs\"),path=require(\"path\");
const c=require(process.argv[1]);
const local=process.argv[2]+\"/skills\";
const homes=[process.env.HOME];
const roots=[];
for (const h of homes) for (const parent of [h+\"/.cache/opencode/node_modules\", h+\"/.bun/install/cache\", h+\"/repos\"]) {
  if (!fs.existsSync(parent)) continue;
  for (const d of fs.readdirSync(parent)) if (d.startsWith(\"oh-my-opencode-slim\")) roots.push(path.join(parent,d));
}
const found=(s)=>fs.existsSync(path.join(local,s,\"SKILL.md\")) ||
  roots.some(r=>fs.existsSync(path.join(r,\"src/skills\",s,\"SKILL.md\")) || fs.existsSync(path.join(r,\"skills\",s,\"SKILL.md\")));
const missing=[];
for (const p of Object.values(c.presets||{})) for (const [a,v] of Object.entries(p))
  for (const s of (v.skills||[])) if (s!==\"*\" && !found(s) && !missing.includes(a+\":\"+s)) missing.push(a+\":\"+s);
if (missing.length){console.error(missing.join(\", \"));process.exit(1);}' $C/oh-my-opencode-slim.json /data/data/com.termux/files/home/.config/opencode"

echo "== tooling =="
chk "gh installed" "command -v gh"
chk "git installed" "command -v git"

echo "== instructions =="
chk "instructions include AGENTS.md" "grep -q 'AGENTS.md' $C/opencode.json"
chk "instructions include MEMORY.md" "grep -q 'memory/MEMORY.md' $C/opencode.json"

echo "== plugin =="
chk "plugin pinned" "grep -q 'oh-my-opencode-slim@' $C/opencode.json"

echo
if [ "$fail" -eq 0 ]; then echo "RESULT: LULUS"; exit 0; else echo "RESULT: TOLAK ($fail failed)"; exit 1; fi
