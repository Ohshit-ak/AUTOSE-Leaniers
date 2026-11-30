"""Spec-directed implementation skeleton for L2 (v11, issue 3). No model.

A contract's `post` is relational, but many of its conjuncts already say what the code must
be. The harness reads them and pre-fills the implementation; the model only fills what
cannot be derived:

    conjunct                                   field value / hint
    o.f = e        (e does not mention o)      f := e
    o.f = true ↔ c / c ↔ o.f = true / o.f ↔ c  f := decide (c)          (o.f = false ↔ c: decide (¬ c))
    A → o.f = e    (A is about the input)      f := if A then e else FILL; with ¬A → o.f = e' as well:
                                               f := if A then e else e'
    o.f = v ↔ c    (v not a Bool)              f := if c then v else FILL
    ∀ e ∈ o.L, P e                             L := x.M.filter (fun e => decide (P e)), M an input list
                                               of the same type (+ `.take n` when `o.L.length ≤ n`)
    anything else                              hint: "compute `o.f` so that … holds"

A field that no conjunct mentions is unconstrained: it gets the same-named input field or a
constant. `build` returns the derived fields, the holes and the hints; `render` writes the
function with `FILL` where the model must write code; `complete` says whether nothing is left
to fill (then the harness can try its own implementation, which is correct by construction
for the conjuncts it came from; PO3 still decides). Results report harness-derived and
model-written fields separately (`provenance`).
"""
import re
from dataclasses import dataclass, field
from typing import Dict, List, Optional, Tuple

import chain_checks as C

FILL = "FILL"
_DEFAULTS = {"Nat": "0", "Int": "0", "Bool": "false", "String": '""', "Float": "0.0"}


@dataclass
class Skeleton:
    impl: str
    dom: str
    cod: str
    values: Dict[str, str] = field(default_factory=dict)      # field → Lean expression (may contain FILL)
    how: Dict[str, str] = field(default_factory=dict)         # field → "derived" | "branch" | "free" | "hole"
    hints: List[str] = field(default_factory=list)             # what the model still has to do

    @property
    def complete(self) -> bool:
        return all(FILL not in v for v in self.values.values())

    @property
    def derived(self) -> List[str]:
        return [f for f, h in self.how.items() if h in ("derived", "free") and FILL not in self.values[f]]


def _norm(t: str) -> str:
    return " ".join(t.split())


def _split_top(text: str, op: str) -> Optional[Tuple[str, str]]:
    """(left, right) at the first top-level `op` (outside brackets), or None."""
    flat = C._mask(text)
    k = flat.find(op)
    while k >= 0:
        before, after = flat[k - 1:k], flat[k + len(op):k + len(op) + 1]
        if op == "=" and (before in ":=<>!≠" or after in "=>"):
            k = flat.find(op, k + 1)
            continue
        return text[:k].strip(), text[k + len(op):].strip()
    return None


def _rename(expr: str, var: str, to: str = "x") -> str:
    if var in ("_", to):
        return expr
    return re.sub(rf"(?<![\w.']){re.escape(var)}(?![\w'])", to, expr)


def _out_field(text: str, o: str) -> Optional[str]:
    m = re.fullmatch(rf"{re.escape(o)}\.([A-Za-z_][\w']*)", C._unparen(text))
    return m.group(1) if m else None


def _paren(e: str) -> str:
    e = e.strip()
    return e if re.fullmatch(r"[\w.'\"]+|\(.*\)|\[.*\]", e) else f"({e})"


def _negation_of(a: str, b: str) -> bool:
    """`b` is `¬ a` (or the other way round), syntactically."""
    na, nb = _norm(C._unparen(a)), _norm(C._unparen(b))
    for x, y in ((na, nb), (nb, na)):
        m = re.fullmatch(r"¬\s*(.+)", y)
        if m and _norm(C._unparen(m.group(1))) == x:
            return True
    return False


def _default_expr(typ: str, fields: Dict[str, Dict[str, str]], depth: int = 0) -> Optional[str]:
    """A simple default Lean expression for `typ`, or None."""
    t = _norm(C._unparen(typ))
    if t in _DEFAULTS:
        return _DEFAULTS[t]
    if t.startswith("List ") or t == "List":
        return "[]"
    if t.startswith("Option "):
        return "none"
    if t in fields and depth < 3:
        parts = []
        for f, ft in fields[t].items():
            d = _default_expr(ft, fields, depth + 1)
            if d is None:
                return None
            parts.append(f"{f} := {d}")
        return "{ " + ", ".join(parts) + " }"
    return None


def _neq_val(typ: str, val: str, fields: Optional[Dict[str, Dict[str, str]]] = None) -> Optional[str]:
    """An expression of type `typ` guaranteed to differ from `val` for every input."""
    t = _norm(C._unparen(typ))
    if t in ("Nat", "Int"):
        return f"({val}) + 1"
    if t == "String":
        return f"({val}) ++ \"!\""
    if t == "Bool":
        return f"!({val})"
    if t == "List String":
        return f"\"\" :: ({val})"
    if t in ("List Nat", "List Int"):
        return f"0 :: ({val})"
    if t == "List Bool":
        return f"true :: ({val})"
    m = re.fullmatch(r"Option\s+(.+)", t)
    if m:
        d = _default_expr(m.group(1), fields or {})
        if d is not None:
            if _norm(val) == "none":
                return f"some ({d})"
            return f"(match {val} with | none => some ({d}) | some _ => none)"
    return None


def _neq_all(typ: str, vals: List[str], fields: Optional[Dict[str, Dict[str, str]]] = None) -> Optional[str]:
    """An expression of type `typ` guaranteed to differ from every expression in `vals`."""
    if len(vals) == 1:
        return _neq_val(typ, vals[0], fields)
    t = _norm(C._unparen(typ))
    stripped = [v.strip() for v in vals]
    if t == "String" and all(re.fullmatch(r'"[^"\n\\]*"', v) for v in stripped):
        lits = set(stripped)
        if '""' not in lits:
            return '""'
        n = max(len(v) - 2 for v in lits) + 1
        return '"' + ("!" * n) + '"'
    if t in ("Nat", "Int") and all(re.fullmatch(r"\d+", v) for v in stripped):
        return str(max(int(v) for v in stripped) + 1)
    return None


def _is_taut_mem(conj: str, v: str, in_var: str, src: str) -> bool:
    """True when `conj` holds automatically for every `v ∈ in_var.src`."""
    c = _norm(C._unparen(conj))
    iv, sr, vv = re.escape(in_var), re.escape(src), re.escape(v)
    if re.fullmatch(rf"{vv}\s*∈\s*{iv}\.{sr}|{iv}\.{sr}\.contains\s+{vv}", c):
        return True
    m = re.fullmatch(rf"∃\s*\(?\s*([\w']+)\s*\)?\s*∈\s*{iv}\.{sr}\s*,\s*(.+)", c)
    if not m:
        return False
    w, body = m.group(1), m.group(2)
    we = re.escape(w)
    for q in C.conjuncts(body):
        qn = _norm(C._unparen(q))
        if not (re.fullmatch(rf"{vv}\s*=\s*{we}|{we}\s*=\s*{vv}", qn)
                or re.fullmatch(rf"{vv}\.([\w']+)\s*=\s*{we}\.\1|{we}\.([\w']+)\s*=\s*{vv}\.\2", qn)):
            return False
    return True


def _nonempty_list(typ: str, fields: Dict[str, Dict[str, str]]) -> Optional[str]:
    """A concrete one-element list of type `typ`, or None."""
    el = _elem_type(typ)
    if not el:
        return None
    d = _default_expr(el, fields)
    return f"[{d}]" if d is not None else None


def _split_disj(text: str) -> List[str]:
    """Split `text` at top-level `∨`."""
    p = C._unparen(text)
    d = _split_top(p, "∨")
    if not d:
        return [p]
    return _split_disj(d[0]) + _split_disj(d[1])


def _lit_neq(rhs: str, other: str) -> bool:
    """True when `rhs` and `other` are syntactically distinct simple literals."""
    r, o = rhs.strip(), other.strip()
    if re.fullmatch(r'"[^"\n\\]*"', r) and re.fullmatch(r'"[^"\n\\]*"', o):
        return r != o
    if re.fullmatch(r"\d+", r) and re.fullmatch(r"\d+", o):
        return int(r) != int(o)
    return False


def _map_expr(body: str, v: str, w: str, dst_t: str, fields: Dict[str, Dict[str, str]],
              x_fn, mentions_o) -> Optional[str]:
    """Build `{ f := ..., ... }` for `∀ v ∈ i.M, ∃ w ∈ o.L, body`, or None if unsafe."""
    el_t = _elem_type(dst_t)
    if not el_t or el_t not in fields:
        return None
    dst_fields = fields[el_t]
    assigned: Dict[str, str] = {}
    we = re.escape(w)
    for q in C.conjuncts(body):
        qn = C._unparen(q)
        if any(_split_top(qn, op) for op in ("↔", "→", "∨", "∧")):
            return None
        eq = _split_top(qn, "=")
        if eq:
            for lhs, rhs in (eq, eq[::-1]):
                m = re.fullmatch(rf"{we}\.([A-Za-z_][\w']*)", C._unparen(lhs))
                if m and m.group(1) in dst_fields and not C._mentions(rhs, w) and not mentions_o(rhs):
                    assigned[m.group(1)] = x_fn(C._unparen(rhs))
                    break
            else:
                return None
            continue
        neq = _split_top(qn, "≠")
        if neq:
            for lhs, rhs in (neq, neq[::-1]):
                m = re.fullmatch(rf"{we}\.([A-Za-z_][\w']*)", C._unparen(lhs))
                if m and m.group(1) in dst_fields and not C._mentions(rhs, w) and not mentions_o(rhs):
                    rep = _neq_val(dst_fields[m.group(1)], x_fn(C._unparen(rhs)), fields)
                    if rep is None:
                        return None
                    assigned[m.group(1)] = rep
                    break
            else:
                return None
            continue
        return None
    if not assigned:
        return None
    ordered = []
    for fld, ft in dst_fields.items():
        val = assigned.get(fld) or _default_expr(ft, fields)
        if val is None:
            return None
        ordered.append(f"{fld} := {val}")
    return "{ " + ", ".join(ordered) + " }"


def _field_len(text: str, o: str) -> Optional[str]:
    m = re.fullmatch(rf"{re.escape(o)}\.([A-Za-z_][\w']*)\.length", C._unparen(text))
    return m.group(1) if m else None


def _field_nonempty(text: str, o: str) -> Optional[str]:
    u = _norm(C._unparen(text))
    oe = re.escape(o)
    m = re.fullmatch(rf"{oe}\.([A-Za-z_][\w']*)\.length\s*>\s*0|0\s*<\s*{oe}\.([A-Za-z_][\w']*)\.length|{oe}\.([A-Za-z_][\w']*)\s*≠\s*\[\]|\[\]\s*≠\s*{oe}\.([A-Za-z_][\w']*)", u)
    return next((g for g in m.groups() if g), None) if m else None


def _elem_type(list_typ: str) -> Optional[str]:
    m = re.fullmatch(r"List\s+(.+)", _norm(C._unparen(list_typ)))
    return C._unparen(m.group(1)) if m else None


def build(c: "C.Contract", fields: Dict[str, Dict[str, str]], impl: Optional[str] = None) -> Skeleton:
    """The skeleton of `def <impl> (x : c.dom) : c.cod` from `c.post`."""
    o, i = c.out_var, c.in_var
    out_t, in_t = fields.get(c.cod, {}), fields.get(c.dom, {})
    sk = Skeleton(impl or f"{c.name}Impl", c.dom, c.cod)
    if o == "_" or not out_t:
        return sk
    branches: Dict[str, List[Tuple[str, str]]] = {}
    iff_fields: set = set()
    imp_fields: set = set()
    bounds: Dict[str, Tuple[str, str]] = {}
    list_srcs: Dict[str, str] = {}
    x = lambda e: _rename(e, i)  # noqa: E731
    mentions_o = lambda e: C._mentions(e, o)  # noqa: E731

    parts = C.conjuncts(c.post)
    exact_lens: Dict[str, str] = {}
    for part in parts:
        p = C._unparen(part)
        if not any(_split_top(p, op) for op in ("↔", "→", "∨", "∧")):
            eq = _split_top(p, "=")
            if eq:
                for lhs, rhs in (eq, eq[::-1]):
                    lf = _field_len(lhs, o)
                    if lf and not mentions_o(rhs):
                        exact_lens[lf] = _norm(rhs)

    def _safe_disj_field(f: str, rhs_u: str, cur_part: str) -> bool:
        pat = rf"(?<![\w.']){re.escape(o)}\.{re.escape(f)}(?![\w'])"
        for q in parts:
            if q == cur_part or not re.search(pat, q):
                continue
            qu = C._unparen(q)
            neq = _split_top(qu, "≠")
            if neq and not any(_split_top(qu, op) for op in ("↔", "→", "∨", "∧")):
                for a, b in (neq, neq[::-1]):
                    if _out_field(a, o) == f and _lit_neq(rhs_u, C._unparen(b)):
                        break
                else:
                    return False
            else:
                return False
        return True

    def _process(work_parts: List[str], subst_x: bool = False) -> List[str]:
        leftover: List[str] = []
        for part in work_parts:
            p = C._unparen(part)
            # ∀ v ∈ i.M, ∃ w ∈ o.L, P v w  →  List.map
            m_map = re.fullmatch(
                rf"∀\s*\(?\s*([\w']+)\s*\)?\s*∈\s*{re.escape('x' if subst_x else i)}\.([\w']+)\s*,\s*"
                rf"∃\s*\(?\s*([\w']+)\s*\)?\s*∈\s*{re.escape(o)}\.([\w']+)\s*,\s*(.+)",
                p, re.DOTALL)
            if m_map and not mentions_o(m_map.group(5)):
                v, src_f, w, lst, body = m_map.groups()
                if src_f in in_t and lst in out_t and lst not in sk.values and _norm(in_t[src_f]).startswith("List"):
                    def _is_len_eq(q_str: str) -> bool:
                        eq_q = _split_top(C._unparen(q_str), "=")
                        return bool(eq_q and (_field_len(eq_q[0], o) == lst or _field_len(eq_q[1], o) == lst))
                    has_extra = any(
                        q != part and re.search(rf"(?<![\w.']){re.escape(o)}\.{re.escape(lst)}(?![\w'])", q)
                        and not _is_len_eq(q)
                        for q in parts
                    )
                    if not has_extra:
                        rec = _map_expr(body, v, w, out_t[lst], fields, (lambda e: e) if subst_x else x, mentions_o)
                        if rec is not None:
                            sk.values[lst] = f"x.{src_f}.map (fun {v} => {rec})"
                            sk.how[lst] = "derived"
                            list_srcs[lst] = src_f
                            continue
            # ∀ e ∈ o.L, P e
            m = re.fullmatch(rf"∀\s*\(?\s*([\w']+)\s*\)?\s*∈\s*{re.escape(o)}\.([\w']+)\s*,\s*(.+)", p, re.DOTALL)
            if m and not mentions_o(m.group(3)):
                v, lst, pred = m.group(1), m.group(2), m.group(3)
                src = [g for g, t in in_t.items() if _norm(t) == _norm(out_t.get(lst, "")) and _norm(t).startswith("List")]
                src.sort(key=lambda g: g != lst)
                if src and lst not in sk.values:
                    iv = "x" if subst_x else i
                    rem = [q.strip() for q in C.conjuncts(pred) if not _is_taut_mem(q, v, iv, src[0])]
                    if not rem:
                        sk.values[lst] = f"x.{src[0]}"
                        sk.how[lst] = "derived"
                        list_srcs[lst] = src[0]
                        continue
                    has_perm = any("List.Perm" in q and re.search(rf"(?<![\w.']){re.escape(o)}\.{re.escape(lst)}(?![\w'])", q)
                                   for q in parts)
                    if lst not in exact_lens and not has_perm:
                        pred_expr = " ∧ ".join(rem)
                        sk.values[lst] = f"x.{src[0]}.filter (fun {v} => decide ({pred_expr if subst_x else x(pred_expr)}))"
                        sk.how[lst] = "derived"
                        list_srcs[lst] = src[0]
                        continue
                    # Exact length match to the same input list + simple single-element inequality: map instead of filter.
                    if exact_lens.get(lst) == f"{i}.{src[0]}.length" and len(rem) == 1 and not has_perm:
                        el_t = _elem_type(out_t.get(lst, ""))
                        neq_m = re.fullmatch(rf"{re.escape(v)}\s*≠\s*(.+)|(.+?)\s*≠\s*{re.escape(v)}", _norm(C._unparen(rem[0])))
                        if el_t and neq_m:
                            val = (neq_m.group(1) or neq_m.group(2)).strip()
                            val_x = val if subst_x else x(val)
                            rep = _neq_val(el_t, val_x, fields) if not C._mentions(val, v) else None
                            if rep is not None and not mentions_o(val):
                                sk.values[lst] = f"x.{src[0]}.map (fun {v} => if {v} = {val_x} then {rep} else {v})"
                                sk.how[lst] = "derived"
                                list_srcs[lst] = src[0]
                                continue
            # o.L.length ≤ n  (remembered: applied to a derived list with `.take`)
            m = re.fullmatch(rf"{re.escape(o)}\.([\w']+)\.length\s*(?:≤|<=)\s*(.+)", p)
            if m and not mentions_o(m.group(2)):
                n_expr = m.group(2) if subst_x else x(m.group(2))
                bounds[m.group(1)] = (n_expr, part)
                continue
            iff = _split_top(p, "↔")
            if iff:
                lhs, rhs = iff
                for side, cond in ((lhs, rhs), (rhs, lhs)):
                    if mentions_o(cond):
                        continue
                    cond_x = cond if subst_x else x(cond)
                    s_unp = C._unparen(side)
                    eq = _split_top(s_unp, "=")
                    f = _out_field(side, o) if not eq else _out_field(eq[0], o)
                    val = None if not eq else C._unparen(eq[1])
                    # Recognize o.L.length = 0 / o.L.isEmpty / o.opt.isNone / o.opt.isSome / o.L.length > 0
                    if f is None and eq:
                        lf = _field_len(eq[0], o) or _field_len(eq[1], o)
                        other = eq[1] if _field_len(eq[0], o) else eq[0]
                        if lf and _norm(C._unparen(other)) == "0" and _norm(out_t.get(lf, "")).startswith("List"):
                            f, val = lf, "[]"
                    if f is None and not eq:
                        ne_f = _field_nonempty(s_unp, o)
                        if ne_f and _norm(out_t.get(ne_f, "")).startswith("List"):
                            if ne_f not in branches and not any("∀" in q and re.search(rf"\b{re.escape(o)}\.{re.escape(ne_f)}\b", q) for q in parts):
                                f, val, cond_x = ne_f, "[]", f"¬ ({cond_x})"
                    if f is None and not eq:
                        m_sp = re.fullmatch(rf"{re.escape(o)}\.([A-Za-z_][\w']*)\.(isEmpty|isNone|isSome)", _norm(s_unp))
                        if m_sp:
                            cand_f, prop = m_sp.group(1), m_sp.group(2)
                            cand_t = _norm(out_t.get(cand_f, ""))
                            if prop == "isEmpty" and cand_t.startswith("List"):
                                f, val = cand_f, "[]"
                            elif prop == "isNone" and cand_t.startswith("Option"):
                                f, val = cand_f, "none"
                            elif prop == "isSome" and cand_t.startswith("Option"):
                                other_refs = sum(1 for q in parts if re.search(rf"(?<![\w.']){re.escape(o)}\.{re.escape(cand_f)}\b", q))
                                if other_refs == 1:
                                    f, val, cond_x = cand_f, "none", f"¬ ({cond_x})"
                    if f is None or f in sk.values:
                        continue
                    typ = _norm(out_t.get(f, ""))
                    if val is None and typ == "Bool":
                        sk.values[f], sk.how[f] = f"decide ({cond_x})", "derived"
                    elif val == "true":
                        sk.values[f], sk.how[f] = f"decide ({cond_x})", "derived"
                    elif val == "false":
                        sk.values[f], sk.how[f] = f"decide (¬ ({cond_x}))", "derived"
                    elif val is not None and not mentions_o(val):
                        val_x = val if subst_x else x(val)
                        branches.setdefault(f, []).append((cond_x, val_x))
                        iff_fields.add(f)
                    else:
                        continue
                    break
                else:
                    leftover.append(part)
                continue
            imp = _split_top(p, "→")
            if imp:
                if not mentions_o(imp[0]):
                    cond, then = imp
                    cond_x = cond if subst_x else x(cond)
                    done = False
                    for q in C.conjuncts(then):
                        qu = C._unparen(q)
                        eq = _split_top(qu, "=")
                        f = _out_field(eq[0], o) if eq else None
                        if f and not mentions_o(eq[1]):
                            val_raw = C._unparen(eq[1])
                            branches.setdefault(f, []).append((cond_x, val_raw if subst_x else x(val_raw)))
                            imp_fields.add(f)
                            done = True
                            continue
                        ne_f = _field_nonempty(qu, o)
                        if ne_f and _norm(out_t.get(ne_f, "")).startswith("List"):
                            ne_val = _nonempty_list(out_t[ne_f], fields)
                            if ne_val is not None:
                                branches.setdefault(ne_f, []).append((cond_x, ne_val))
                                imp_fields.add(ne_f)
                                done = True
                    if not done:
                        leftover.append(part)
                else:
                    leftover.append(part)
                continue
            if _split_top(p, "∨") and not any(_split_top(p, op) for op in ("↔", "→")):
                solved = False
                for d in _split_disj(p):
                    if any(_split_top(d, op) for op in ("↔", "→", "∨", "∧")):
                        continue
                    eq = _split_top(d, "=")
                    if not eq:
                        continue
                    for lhs, rhs in (eq, eq[::-1]):
                        f = _out_field(lhs, o)
                        rhs_u = C._unparen(rhs)
                        if f and not mentions_o(rhs) and f not in sk.values and _safe_disj_field(f, rhs_u, part):
                            sk.values[f], sk.how[f] = (rhs_u if subst_x else x(rhs_u)), "derived"
                            solved = True
                            break
                    if solved:
                        break
                if solved:
                    continue
            if not any(_split_top(p, op) for op in ("↔", "→", "∨", "∧")):
                eq = _split_top(p, "=")
                if eq:
                    for lhs, rhs in (eq, eq[::-1]):
                        f = _out_field(lhs, o)
                        if f and not mentions_o(rhs) and f not in sk.values:
                            rhs_u = C._unparen(rhs)
                            sk.values[f], sk.how[f] = (rhs_u if subst_x else x(rhs_u)), "derived"
                            break
                    else:
                        leftover.append(part)
                    continue
            leftover.append(part)
        return leftover

    pending = _process(parts, subst_x=False)
    # Second pass: propagate already-derived output fields into pending conjuncts (when safe wrt `x` binder).
    derived_o = {f: sk.values[f] for f, h in sk.how.items() if h == "derived" and FILL not in sk.values[f]}
    if derived_o and pending:
        still_pending: List[str] = []
        rewritten: List[str] = []
        for part in pending:
            if "x" in C._bound(part):
                still_pending.append(part)
                continue
            xp = x(part)
            for gf, gv in derived_o.items():
                xp = re.sub(rf"(?<![\w.']){re.escape(o)}\.{re.escape(gf)}(?![\w'])", f"({gv})", xp)
            rewritten.append(xp)
        pending = still_pending + _process(rewritten, subst_x=True)

    for f, bs in branches.items():
        if f in sk.values:
            continue
        if len(bs) == 2 and _negation_of(bs[0][0], bs[1][0]):
            sk.values[f] = f"if {bs[0][0]} then {bs[0][1]} else {bs[1][1]}"
        else:
            else_expr = (_neq_all(out_t.get(f, ""), [v for _, v in bs], fields)
                         if f in iff_fields and f not in imp_fields else None) or FILL
            expr = else_expr
            for cond, val in reversed(bs):
                expr = f"if {cond} then {val} else {expr}"
            sk.values[f] = expr
        sk.how[f] = "branch"
    for f, (n, part) in bounds.items():
        if f in sk.values and FILL not in sk.values[f] and sk.how.get(f) == "derived":
            if f in list_srcs and _norm(n) == f"x.{list_srcs[f]}.length":
                continue
            sk.values[f] = f"({sk.values[f]}).take {_paren(n)}"
        else:
            pending.append(part)
    for f, t in out_t.items():
        if f in sk.values:
            continue
        if any(re.search(rf"(?<![\w.']){re.escape(o)}\.{re.escape(f)}(?![\w'])", p) for p in parts):
            sk.values[f], sk.how[f] = FILL, "hole"
            continue
        same = [g for g, tg in in_t.items() if _norm(tg) == _norm(t)]
        same.sort(key=lambda g: g != f)
        const = _DEFAULTS.get(_norm(t)) or ("[]" if _norm(t).startswith("List") else
                                            "none" if _norm(t).startswith("Option") else None)
        val = f"x.{same[0]}" if same and same[0] == f else const or (f"x.{same[0]}" if same else None)
        sk.values[f], sk.how[f] = (val, "free") if val else (FILL, "hole")
    sk.values = {f: sk.values[f] for f in out_t}            # declaration order
    sk.how = {f: sk.how[f] for f in out_t}
    for part in pending:
        fs = list(dict.fromkeys(C._refs(part, o)))
        target = ", ".join(f"`{f}`" for f in fs) or "the result"
        sk.hints.append(f"compute {target} so that `{_norm(x(part)).replace(o + '.', 'result.')}` holds")
    for f, h in sk.how.items():
        if h == "hole":
            sk.hints.append(f"write the value of `{f}`")
        elif h == "branch" and FILL in sk.values[f]:
            sk.hints.append(f"`{f}`: write the value for the remaining case (the `else {FILL}` branch)")
    return sk


def render(sk: Skeleton) -> str:
    body = ",\n    ".join(f"{f} := {v}" for f, v in sk.values.items())
    return f"def {sk.impl} (x : {sk.dom}) : {sk.cod} :=\n  {{ {body} }}"


def prompt_text(sk: Skeleton) -> str:
    """The skeleton as a prompt section ("" when nothing could be derived)."""
    if not sk.values or all(v == FILL for v in sk.values.values()):
        return ""
    derived = [f for f, h in sk.how.items() if h in ("derived", "branch") and FILL not in sk.values[f]]
    text = ("The harness derived this skeleton from the contract's `post`"
            + (f" (fields {', '.join(f'`{f}`' for f in derived)} follow directly from it)" if derived else "")
            + f". Start from it and replace every `{FILL}` with code:\n```lean\n{render(sk)}\n```")
    if sk.hints:
        text += "\nStill to do:\n" + "\n".join(f"- {h}" for h in sk.hints)
    return text


def action_for(conj: str, c: "C.Contract", fields: Dict[str, Dict[str, str]]) -> str:
    """What to change in the function so that the failing conjunct `conj` holds: an action,
    not a restatement ("add a branch on `x.mode`")."""
    o, i = c.out_var, c.in_var
    p = C._unparen(conj)
    x = lambda e: _norm(_rename(e, i))  # noqa: E731
    one = C.Contract(c.name, c.dom, c.cod, c.pre_var, c.pre, i, o, p)
    sk = build(one, fields)
    done = {f: v for f, v in sk.values.items() if sk.how.get(f) in ("derived", "branch")}
    if done:
        f, v = next(iter(done.items()))
        if v.startswith("if ") and FILL in v:
            cond = re.match(r"if (.+?) then", v).group(1)
            return f"add a branch on `{cond}`: `{f} := {v.replace(FILL, '<value otherwise>')}`"
        return f"set `{f} := {v}`"
    fs = list(dict.fromkeys(C._refs(p, o)))
    names = ", ".join(f"`{f}`" for f in fs) or "the result"
    if "List.Pairwise" in p or "List.Perm" in p:
        return f"sort {names} (preserving all input elements, e.g. insertion sort) so that `{x(p)}` holds"
    if re.search(rf"(?<![\w.']){re.escape(o)}\.[A-Za-z_][\w']*\.[A-Za-z_][\w']*", p):
        return f"construct record {names} field-by-field so that `{x(p)}` holds"
    if re.search(r"\.length|[<≤>≥+\-*]|\bsum\b|\bcount\b", p):
        return (f"compute {names} from the input (count / compare / "
                f"arithmetic) so that `{x(p)}` holds; do not copy it unchanged")
    if "∀" in p or "∃" in p:
        return (f"build {names} with `List.filter` / `List.map` over an "
                f"input list so that `{x(p)}` holds for every element")
    if "≠" in p or ".isSome" in p or ".isNone" in p:
        return f"set {names} to a distinct / matching value (not a blind copy) so that `{x(p)}` holds"
    return f"change {names} so that `{x(p)}` holds"


# ---------------------------------------------------------------------------
# Provenance: which fields of the final implementation the harness wrote
# ---------------------------------------------------------------------------

def _mask_strings(text: str) -> str:
    """`text` with the contents of string literals replaced by spaces (positions kept,
    backslash escapes honoured), so a word inside a string is not read as syntax."""
    out, in_str, esc = [], False, False
    for c in text:
        if in_str:
            if esc:
                esc = False
            elif c == "\\":
                esc = True
            elif c == '"':
                in_str = False
                out.append(c)
                continue
            out.append(" ")
        else:
            if c == '"':
                in_str = True
            out.append(c)
    return "".join(out)


def _impl_record(code: str, impl: str) -> Optional[Dict[str, str]]:
    from validate import literal_fields
    m = re.search(rf"^def\s+{re.escape(impl)}\b[^\n]*?:=\s*(.*?)(?=^\S|\Z)", C.strip_comments(code),
                  re.MULTILINE | re.DOTALL)
    if not m:
        return None
    body = m.group(1).strip()
    if not (body.startswith("{") and body.endswith("}")) or " with " in C._mask(_mask_strings(body[1:-1])):
        return None
    return literal_fields(body)


def provenance(code: str, sk: Optional[Skeleton]) -> Dict[str, List[str]]:
    """{"harness": fields whose final value is the skeleton's, "model": the rest}."""
    if sk is None or not sk.values:
        return {"harness": [], "model": []}
    rec = _impl_record(code, sk.impl)
    if rec is None:
        return {"harness": [], "model": list(sk.values)}
    harness = [f for f in sk.values if FILL not in sk.values[f] and f in rec
               and _norm(rec[f]) == _norm(sk.values[f])]
    return {"harness": harness, "model": [f for f in sk.values if f not in harness]}
