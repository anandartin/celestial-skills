#!/usr/bin/env python3
"""Run Anthropic's own skill validator on every exported skill, and check the site's copy of its rules is current.

  python3 .github/sync/anthropic_check.py <quick_validate.py> <site-rules.json> <skills-dir>

<quick_validate.py> is fetched fresh from github.com/anthropics/skills on every sync, so a change Anthropic makes applies here
at once. <site-rules.json> is what the deployed site enforces (skillRules() in its page): the allowed frontmatter keys and the
name, description and compatibility limits. Exit 1 if a skill fails Anthropic's validator; exit 2 if Anthropic's rules no longer
match the site's (the site's SKILL_RULES must be updated); 0 when both pass.
"""
import ast, importlib.util, json, re, sys
from pathlib import Path

validator_path, rules_path, skills_dir = sys.argv[1:4]
src = Path(validator_path).read_text()

# Anthropic's rules, read from its source: the allowed keys and every "len(x) > N" limit
allowed = None
for node in ast.walk(ast.parse(src)):
    if isinstance(node, ast.Assign) and any(getattr(t, 'id', '') == 'ALLOWED_PROPERTIES' for t in node.targets):
        allowed = sorted(ast.literal_eval(node.value))
limits = {m.group(1): int(m.group(2)) for m in re.finditer(r'len\((\w+)\)\s*>\s*(\d+)', src)}
upstream = {'allowed': allowed, 'nameMax': limits.get('name'), 'descMax': limits.get('description'), 'compatMax': limits.get('compatibility')}

drift = []
try:
    site = json.loads(Path(rules_path).read_text())
    for k, v in upstream.items():
        s = sorted(site.get(k)) if k == 'allowed' and site.get(k) else site.get(k)
        if v is None: drift.append(f"could not read {k} from Anthropic's validator — its code changed shape; review it")
        elif s != v: drift.append(f"{k}: Anthropic's validator says {v}, the site enforces {s}")
except FileNotFoundError:
    print("! the deployed site does not publish its rules yet (skillRules); comparing skipped")

spec = importlib.util.spec_from_file_location('quick_validate', validator_path)
qv = importlib.util.module_from_spec(spec); spec.loader.exec_module(qv)
fails = []
dirs = sorted(p for p in Path(skills_dir).iterdir() if p.is_dir())
for d in dirs:
    ok, msg = qv.validate_skill(d)
    if not ok: fails.append(f'{d.name}: {msg}')

print(f"Anthropic's skill validator: {len(dirs) - len(fails)} of {len(dirs)} skills pass")
for f in fails[:40]: print('✗ ' + f)
for d in drift: print('✗ rules changed — ' + d)
if fails: sys.exit(1)
if drift: sys.exit(2)
