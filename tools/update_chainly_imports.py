#!/usr/bin/env python3
"""
Fix package:chainly/ imports/exports/part of lines to match actual lib/ PascalCase paths.
Runs in-place, backing up modified files with .bak.
"""
import re
import os
#!/usr/bin/env python3
"""
Fix package:chainly/ imports/exports/part of lines to match actual lib/ PascalCase paths.
Runs in-place, backing up modified files with .bak.
Skips files that cannot be read/written and reports them.
"""
import re
import os
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LIB = ROOT / 'lib'

IMPORT_RE = re.compile(r"^(\s*)(import|export)\s+'package:chainly/([^']+)';\s*$")
PARTOF_RE = re.compile(r"^(\s*)part of\s+'package:chainly/([^']+)';\s*$")
REL_IMPORT_RE = re.compile(r"^(\s*)(import|export)\s+'(\.{1,2}/[^']+)';\s*$")

# We'll convert relative imports that point into lib (contain 'core' or 'feature' or 'Config' etc)
REL_KEYWORDS = ['core/', 'feature/', 'Feature/', 'Core/', 'config/', 'Config/']

# Build a map of lowercased relative paths to actual relative paths
file_map = {}
for p in LIB.rglob('*.dart'):
    try:
        rel = p.relative_to(LIB).as_posix()
    except Exception:
        continue
    file_map[rel.lower()] = rel

# Also map by filename -> list of candidates
name_map = {}
for rel_lower, rel in file_map.items():
    name = Path(rel).name.lower()
    name_map.setdefault(name, []).append(rel)

changes = []
skipped = []

def find_best_candidate(target):
    # Try exact match (case-insensitive)
    tnorm = target.strip().lstrip('/')
    if tnorm.lower() in file_map:
        return file_map[tnorm.lower()]
    # Otherwise try by filename
    base = os.path.basename(tnorm).lower()
    candidates = name_map.get(base, [])
    if not candidates:
        return None
    # Prefer candidate that contains most path segments from target
    target_parts = [p.lower() for p in tnorm.split('/') if p]
    best = None
    best_score = -1
    for c in candidates:
        c_parts = [p.lower() for p in c.split('/') if p]
        # score is number of matching suffix segments
        score = 0
        for i in range(1, min(len(target_parts), len(c_parts)) + 1):
            if target_parts[-i] == c_parts[-i]:
                score += 1
            else:
                break
        if score > best_score:
            best_score = score
            best = c
    return best

# Walk files and patch
for dart in LIB.rglob('*.dart'):
    try:
        text = dart.read_text(encoding='utf-8')
    except Exception as e:
        skipped.append((str(dart), f'read error: {e}'))
        continue
    lines = text.splitlines()
    new_lines = []
    modified = False
    bak = None
    for ln in lines:
        m = IMPORT_RE.match(ln)
        pm = PARTOF_RE.match(ln)
        rm = REL_IMPORT_RE.match(ln)
        if m:
            indent, kind, path = m.groups()
            candidate = find_best_candidate(path)
            if candidate:
                new_path = candidate
                if new_path != path:
                    new_ln = f"{indent}{kind} 'package:chainly/{new_path}';"
                    new_lines.append(new_ln)
                    changes.append((dart.relative_to(ROOT).as_posix(), ln, new_ln))
                    modified = True
                    continue
        elif pm:
            indent, path = pm.groups()
            candidate = find_best_candidate(path)
            if candidate:
                new_ln = f"{indent}part of 'package:chainly/{candidate}';"
                if new_ln != ln:
                    new_lines.append(new_ln)
                    changes.append((dart.relative_to(ROOT).as_posix(), ln, new_ln))
                    modified = True
                    continue
        elif rm:
            indent, kind, relpath = rm.groups()
            lower = relpath.lower()
            if any(k in lower for k in REL_KEYWORDS):
                # Try to find candidate by filename
                candidate = find_best_candidate(relpath.split('/')[-1])
                if candidate:
                    new_ln = f"{indent}{kind} 'package:chainly/{candidate}';"
                    new_lines.append(new_ln)
                    changes.append((dart.relative_to(ROOT).as_posix(), ln, new_ln))
                    modified = True
                    continue
        new_lines.append(ln)
    if modified:
        try:
            bak = dart.with_suffix(dart.suffix + '.bak')
            # If bak exists already, append a numeric suffix
            if bak.exists():
                i = 1
                while True:
                    bak2 = dart.with_suffix(dart.suffix + f'.bak{i}')
                    if not bak2.exists():
                        bak = bak2
                        break
                    i += 1
            dart.rename(bak)
            dart.write_text('\n'.join(new_lines) + '\n', encoding='utf-8')
        except Exception as e:
            skipped.append((str(dart), f'write error: {e}'))
            # attempt to restore from bak if exists
            try:
                if bak and bak.exists():
                    bak.rename(dart)
            except Exception:
                pass

# Print summary
print(f"Processed imports. Total changes: {len(changes)}")
for f, old, new in changes:
    print('FILE:', f)
    print('  -', old)
    print('  +', new)

if skipped:
    print('\nSkipped files:')
    for s, reason in skipped:
        print(' -', s, '|', reason)

if len(changes) == 0:
    print('No changes made.')
else:
    print('\nBacked up modified files with .bak extension in-place.')

sys.exit(0)
