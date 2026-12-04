#!/usr/bin/env python3
"""Load Lean's official Unicode input abbreviations into kakounicode.

Source: https://github.com/leanprover/vscode-lean4/blob/master/lean4-unicode-input/src/abbreviations.json
"""

import json
import sys
from collections import defaultdict


def kak_quote(value):
    return "'" + value.replace("'", "''") + "'"


with open(sys.argv[1], encoding="utf-8") as abbreviations_file:
    abbreviations = json.load(abbreviations_file)

by_symbol = defaultdict(list)
for abbreviation, symbol in abbreviations.items():
    # Lean also has snippet-like entries with cursor placeholders; these
    # aren't plain Unicode substitutions.
    if "$CURSOR" not in symbol:
        by_symbol[symbol].append(abbreviation)

for symbol, aliases in by_symbol.items():
    print(
        "add-unicode",
        kak_quote(symbol),
        kak_quote(aliases[0]),
        kak_quote("Lean Unicode input"),
    )
    for alias in aliases[1:]:
        print("add-unicode-alias", kak_quote(symbol), kak_quote(alias))
