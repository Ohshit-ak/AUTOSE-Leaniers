import ContractForge
open ContractForge

-- 2.3.12: 2.3.12 Where fax functionality is provided, it shall be possible to interrupt the fax to make or receive a high priority voice or data call. (M) Train control applications

-- L0 spec

structure Call where
  priority : Nat
  isVoice  : Bool
  isFax    : Bool
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.length > 0
  post := fun i o => o.calls.length = i.calls.length ∧
                     (∀ c ∈ i.calls, c.isFax →
                       ∃ c' ∈ o.calls, c'.priority > c.priority ∧
                       (c'.isVoice = true ∨ c'.isVoice = false ∧ c'.isFax = false))

example : Spec.pre { calls := [{ priority := 1, isVoice := false, isFax := true },
                                { priority := 2, isVoice := true, isFax := false }] } ∧
          Spec.post { calls := [{ priority := 1, isVoice := false, isFax := true },
                                 { priority := 2, isVoice := true, isFax := false }] }
                    { calls := [{ priority := 2, isVoice := true, isFax := false },
                                { priority := 1, isVoice := false, isFax := true }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { calls := x.calls.map (fun c =>
    if c.isFax then
      { priority := c.priority + 1, isVoice := c.isVoice, isFax := false }
    else
      c
  ) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  first
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); (repeat' split) <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases x <;> simp_all <;> (repeat' split) <;> (first | done | (simp_all; done) | omega | grind | decide))

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
