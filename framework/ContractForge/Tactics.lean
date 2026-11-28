import ContractForge.Contract

namespace ContractForge

/-- First-try automation for proof obligations: unfold the PO definitions,
then try a few closers. Agents fall back to manual tactics if this fails. -/
macro "discharge_po" : tactic => `(tactic| (
  try simp only [ContractForge.Contract.Satisfies, ContractForge.Contract.Compatible,
    ContractForge.Contract.Refines, ContractForge.Contract.seq] at *
  first
  | done
  | (intros; simp_all; done)
  | (intros; omega)
  | (intros; grind)
  | decide))

/-- `discharge_po [A, B, Spec]`: unfold the named contracts too, then the same closers.
Without the names, `pre`/`post` of user contracts stay opaque and the closers fail. -/
macro "discharge_po" " [" ids:ident,* "]" : tactic => `(tactic| (
  simp only [ContractForge.Contract.Satisfies, ContractForge.Contract.Compatible,
    ContractForge.Contract.Refines, ContractForge.Contract.seq, $[$ids:ident],*] at *
  first
  | done
  | (intros; simp_all; done)
  | (refine ⟨fun _ h => by simp_all, ?_⟩; intros; simp_all; done)
  | (intros; omega)
  | (intros; grind)))

/-- PO1 `Compatible A B` after unfolding the named contracts: the goal is
`∀ x y, A.pre x → A.post x y → B.pre y`. Tries the hypotheses as they are, then with the
records split into their fields. (`done` first: unfolding alone closes a `True` goal.) -/
macro "discharge_po1" " [" ids:ident,* "]" : tactic => `(tactic| (
  simp only [ContractForge.Contract.Compatible, $[$ids:ident],*]
  first
  | done
  | (intro x y hpre hpost
     first
     | done
     | (simp_all; done)
     | omega
     | grind
     | (cases x; cases y; simp_all; done)
     | (cases x; cases y; grind))))

/-- PO2 `Refines (A.seq B) Spec` after unfolding the named contracts. The `pre` half is
`Spec.pre x → A.pre x`. In the `post` half the middle value of `seq` is a hypothesis
`∃ y, A.post x y ∧ B.post y z`: it is taken apart (`obtain`) before the closers run, which
`simp_all`/`omega`/`grind` on their own never do. -/
macro "discharge_po2" " [" ids:ident,* "]" : tactic => `(tactic| (
  simp only [ContractForge.Contract.Refines, ContractForge.Contract.seq, $[$ids:ident],*]
  first
  | done
  | (refine ⟨?_, ?_⟩
     · first
       | done
       | (intro x h
          first
          | done
          | exact h
          | (simp_all; done)
          | omega
          | grind)
     · first
       | done
       | (intro x z hpre h
          obtain ⟨y, hA, hB⟩ := h
          first
          | done
          | (simp_all; done)
          | omega
          | grind
          | (cases x; cases y; cases z; simp_all; done)
          | (cases x; cases y; cases z; grind)))))

/-- General list/option lemmas used by `discharge_po3_list`. -/
theorem all_zip_self_eq_true {α} (l : List α) (p : α × α → Bool) :
    (l.zip l).all p = true ↔ ∀ a ∈ l, p (a, a) = true := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.zip_cons_cons, List.all_cons, Bool.and_eq_true, List.mem_cons,
      forall_eq_or_imp, ih]

theorem filter_eq_self_of_forall {α} {l : List α} {p : α → Bool}
    (h : ∀ a ∈ l, p a = true) : l.filter p = l :=
  List.filter_eq_self.mpr h

theorem length_filter_add_filter {α} (l : List α) (p q : α → Bool)
    (h : ∀ x ∈ l, (p x = true) ↔ ¬(q x = true)) :
    (l.filter p).length + (l.filter q).length = l.length := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a (List.mem_cons_self ..)
    have ih' := ih (fun x hx => h x (List.mem_cons_of_mem a hx))
    simp only [List.filter_cons, List.length_cons]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

theorem take_filter_length {α} (l : List α) (p : α → Bool) :
    (l.filter p).take l.length = l.filter p :=
  List.take_of_length_le (List.length_filter_le p l)

theorem exists_mem_append_right {α} {xs : List α} {a : α} {P : α → Prop}
    (h : P a) : ∃ x ∈ xs ++ [a], P x :=
  ⟨a, List.mem_append.mpr (Or.inr (List.mem_singleton_self a)), h⟩

theorem length_pos_exists_mem {α} (l : List α) :
    0 < l.length ↔ ∃ a, a ∈ l :=
  ⟨fun h => List.exists_mem_of_ne_nil _ (List.ne_nil_of_length_pos h),
   fun ⟨_, ha⟩ => List.length_pos_of_mem ha⟩

/-- General list/option/branch automation used as a fallback by `discharge_po3`
and `chain_coder.po3_proofs`. -/
macro "discharge_po3_list" : tactic => `(tactic| (
  (try simp only [ContractForge.all_zip_self_eq_true, ContractForge.take_filter_length,
    List.take_length, List.length_map])
  (try simp (disch := (intro _ ha; simp_all; try (refine ⟨_, ha, ?_⟩; simp))) only
    [ContractForge.filter_eq_self_of_forall, List.take_length])
  (try simp (disch := (intro _ _; omega)) only [ContractForge.length_filter_add_filter])
  (try simp (disch := (intro _ _; simp_all; try omega)) only [ContractForge.length_filter_add_filter])
  (try simp only [List.length_take, List.length_append, List.length_singleton,
    Option.isNone_iff_eq_none, Option.isSome_iff_ne_none, Option.getD_some, Option.getD_none,
    ContractForge.length_pos_exists_mem])
  first
  | done
  | (simp_all; done)
  | omega
  | (and_intros <;> (try apply ContractForge.exists_mem_append_right) <;> (repeat' split) <;>
      (try simp_all [List.mem_filter, List.length_filter_le, List.filter_eq_nil_iff, List.all_eq_true]) <;>
      (try omega) <;> (try decide) <;>
      (try (intros; first
        | exact List.mem_of_mem_take ‹_›
        | (apply List.take_of_length_le; omega)
        | (refine ⟨_, ‹_ ∈ _›, ?_⟩; simp)
        | (refine ⟨_, List.mem_of_mem_take ‹_›, ?_⟩; simp)));
      done)))

/-- PO3 `C.Satisfies f` after unfolding the named contract and implementation: the goal is
`∀ x, C.pre x → C.post x (f x)`. An implementation that branches (`if … then … else`) is
split into its cases. -/
macro "discharge_po3" " [" ids:ident,* "]" : tactic => `(tactic| (
  simp only [ContractForge.Contract.Satisfies, $[$ids:ident],*]
  first
  | done
  | (intro x hpre
     first
     | done
     | (simp_all; done)
     | omega
     | grind
     | (split <;> simp_all; done)
     | (split <;> grind)
     | (cases x; simp_all; done)
     | (cases x; grind)
     | decide
     | discharge_po3_list)))

end ContractForge
