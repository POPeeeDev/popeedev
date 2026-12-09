#!/usr/bin/env python3
"""Fail if a statement that is not tagged "(New usage is discouraged.)"
depends, directly or through other local proofs, on one that is.

This is the boundary for the contained divergences in Principia
Reflectologia: a proof may reach a discouraged form, but only if it is
itself discouraged, so the divergence stays local and every untagged
theorem is clear of it.

Usage: check-discouraged.py FILE.mm [FILE.mm ...]
Each file is checked as its own database.  Included files (such as
set.mm) are not read: they cannot refer to labels defined here.

It also lists the local statements whose proofs cite a choice axiom
directly, so the use of choice stays visible.
"""
import re
import sys

TAG = "(New usage is discouraged.)"
CHOICE = {"ax-ac", "ax-ac2", "ax-cc", "ax-dc", "zfc-choice"}


def parse(path):
    text = open(path, encoding="utf-8").read()
    tokens = text.split()
    stmts = {}  # label -> (kind, refs, discouraged, file)
    last_comment = None
    i = 0
    while i < len(tokens):
        t = tokens[i]
        if t == "$(":
            j = tokens.index("$)", i)
            last_comment = " ".join(tokens[i + 1:j])
            i = j + 1
            continue
        if t == "$[":
            i = tokens.index("$]", i) + 1
            last_comment = None
            continue
        if i + 1 < len(tokens) and tokens[i + 1] in ("$a", "$p", "$e", "$f"):
            kind = tokens[i + 1]
            j = tokens.index("$.", i)
            body = tokens[i + 2:j]
            refs = []
            if kind == "$p":
                proof = body[body.index("$=") + 1:]
                if proof and proof[0] == "(":
                    proof = proof[1:proof.index(")")]
                refs = [r for r in proof if r != "?"]
            tagged = last_comment is not None and TAG in last_comment
            stmts[t] = (kind, refs, tagged, path)
            last_comment = None
            i = j + 1
            continue
        if t in ("${", "$}", "$c", "$v", "$d"):
            if t in ("$c", "$v", "$d"):
                i = tokens.index("$.", i)
            last_comment = None
        i += 1
    return stmts


def main(paths):
    # Each file is its own database: check them one at a time.
    return max(check(p) for p in paths)


def check(path):
    print(f"== {path}")
    stmts = parse(path)
    discouraged = {l for l, s in stmts.items() if s[2]}
    reach = {}

    def reaches(label, seen=()):
        # discouraged labels reachable from label's proof
        if label in reach:
            return reach[label]
        out = set()
        s = stmts.get(label)
        if s and s[0] == "$p" and label not in seen:
            for r in s[1]:
                if r in discouraged:
                    out.add(r)
                out |= reaches(r, seen + (label,))
        reach[label] = out
        return out

    leaks = []
    for label, (kind, refs, tagged, _) in stmts.items():
        if kind == "$p" and not tagged:
            hit = reaches(label)
            if hit:
                leaks.append((path, label, sorted(hit)))

    print(f"Discouraged statements: {len(discouraged)}")
    for l in sorted(discouraged):
        print(f"  {l}  ({stmts[l][3]})")
    choice = [(l, s[3]) for l, s in stmts.items()
              if s[0] == "$p" and CHOICE.intersection(s[1])]
    print(f"Local proofs citing a choice axiom directly: {len(choice)}")
    for l, p in choice:
        print(f"  {l}  ({p})")
    if leaks:
        print("FAIL: untagged statements depend on discouraged ones:")
        for path, label, hit in leaks:
            print(f"  {label} ({path}) uses {', '.join(hit)}")
        return 1
    print("OK: every proof that reaches a discouraged form is itself tagged.")
    return 0


if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    sys.exit(main(sys.argv[1:]))
