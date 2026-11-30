"""P8 grounding: are the constants of a spec grounded in its requirement? Deterministic, no model.

Moved here from evaluation/p8_grounding.py (which re-exports it, and whose docstring has the rules) so
the L0 loop can use it: spec_checks.loop_checks reports constants a weak-spec repair invents
(CF_WEAK_GROUND). Nothing here names a field or requirement of any particular SRS.

    grounded(spec_code, entry, text=None) -> (bool, [ungrounded constants])
"""
import re
from typing import Iterable, List, Optional, Tuple

import chain_checks as C
from validate import code_defs_only

# Keys of a parser entry that hold requirement content. Ids, section numbers and step numbers
# are left out: "5.1/R4" must not ground a 4.
_TEXT_KEYS = {"text", "description", "field", "name", "goal", "preconditions", "postconditions",
              "basic_scenario", "alternative_scenarios", "steps", "quantities", "constraints",
              "value", "unit", "min_length", "max_length", "length", "charset", "format", "default",
              "max_ref", "min", "max", "signals", "comparator"}
_SKIP_KEYS = {"id", "section", "section_path", "step", "flow", "goto", "resolves_to", "kind",
              "category", "verification", "group", "actors", "type", "actor", "has_precondition"}

_WORDS = {"zero": 0, "one": 1, "two": 2, "three": 3, "four": 4, "five": 5, "six": 6, "seven": 7,
          "eight": 8, "nine": 9, "ten": 10, "eleven": 11, "twelve": 12, "fifteen": 15, "twenty": 20,
          "thirty": 30, "forty": 40, "fifty": 50, "hundred": 100, "thousand": 1000, "million": 10 ** 6}
_SCALES = (10, 60, 100, 1000, 3600, 10 ** 6)
_FORMAT = re.compile(r"\b[MDYHSmdyhs]{1,4}(?:[/\-:.][MDYHSmdyhs]{1,4})+\b")


def _collect(entry, out_text: List[str], out_nums: List[int], key: Optional[str] = None) -> None:
    if key in _SKIP_KEYS:
        return
    if isinstance(entry, dict):
        for k, v in entry.items():
            _collect(v, out_text, out_nums, k)
    elif isinstance(entry, list):
        for v in entry:
            _collect(v, out_text, out_nums, key)
    elif isinstance(entry, bool):
        return
    elif isinstance(entry, (int, float)):
        if key is None or key in _TEXT_KEYS:
            out_nums.append(int(entry))
    elif isinstance(entry, str):
        if key is None or key in _TEXT_KEYS:
            out_text.append(entry)


def source(entry: Optional[dict], text: Optional[str] = None) -> Tuple[str, set]:
    """(requirement text, numbers stated in it) for a parser entry (+ stored text)."""
    texts, nums = [], []
    _collect(entry or {}, texts, nums)
    if text:
        texts.append(text)
    t = " ".join(texts)
    for m in re.finditer(r"\d[\d,]*(?:\.\d+)?", t):
        s = m.group(0).rstrip(",")
        whole, _, frac = s.partition(".")
        nums.append(int(whole.replace(",", "")))
        if frac:
            nums.append(int(frac))
    low = t.lower()
    for w, v in _WORDS.items():
        if re.search(rf"\b{w}\b", low):
            nums.append(v)
    return t, set(nums)


def derivable_numbers(t: str, nums: Iterable[int]) -> set:
    ok = {0, 1}
    for n in nums:
        ok |= {n, n + 1, max(n - 1, 0)}
        for k in _SCALES:
            ok.add(n * k)
            if n % k == 0:
                ok.add(n // k)
    for m in _FORMAT.finditer(t):
        tok = m.group(0)
        ok.add(len(tok))
        pos = 0
        for seg in re.split(r"([/\-:.])", tok):
            ok |= {len(seg), pos, pos + len(seg)}
            pos += len(seg)
    low = t.lower()
    if re.search(r"\bMM\b", t) or re.search(r"\b(month|date)", low):
        ok.add(12)
    if re.search(r"\bDD\b", t) or re.search(r"\b(day|date)", low):
        ok.add(31)
    return ok


def _mask_strings(code: str) -> str:
    return re.sub(r'"(?:[^"\\\n]|\\.)*"', lambda m: '"' + " " * (len(m.group(0)) - 2) + '"', code)


def constants(spec_code: str) -> Tuple[List[int], List[str], List[str]]:
    """(numbers, string literals, char literals) of the spec's definitions."""
    defs = C.strip_comments(code_defs_only(spec_code))
    defs = re.sub(r"^\s*deriving\b.*$", "", defs, flags=re.MULTILINE)
    strings = re.findall(r'"((?:[^"\\\n]|\\.)*)"', defs)
    chars = re.findall(r"'((?:[^'\\\n]|\\.))'", defs)
    masked = re.sub(r"'(?:[^'\\\n]|\\.)'", "' '", _mask_strings(defs))
    # identifiers with digits (`x1`, `Spec_2`) and name suffixes are not numbers
    nums = [int(n) for n in re.findall(r"(?<![\w.'])(\d+)(?![\w])", masked)]
    return nums, strings, chars


def _alnum(s: str) -> str:
    return re.sub(r"[^0-9a-z]", "", s.lower())


def grounded(spec_code: str, entry: Optional[dict], text: Optional[str] = None) -> Tuple[bool, List[str]]:
    """(True, []) when every constant of the spec is grounded in the requirement, else
    (False, the ungrounded constants as Lean literals, each once)."""
    t, nums = source(entry, text)
    okn = derivable_numbers(t, nums)
    talnum = _alnum(t)
    bad: List[str] = []
    n, s, ch = constants(spec_code)
    for v in n:
        if v not in okn:
            bad.append(str(v))
    for v in s:
        if v == "" or (_alnum(v) and _alnum(v) in talnum):
            continue
        if not _alnum(v) and all(c in t for c in v):
            continue
        bad.append(f'"{v}"')
    for v in ch:
        if v in (" ", "\\n") or v in t or v.lower() in t.lower():
            continue
        bad.append(f"'{v}'")
    bad = list(dict.fromkeys(bad))
    return not bad, bad
