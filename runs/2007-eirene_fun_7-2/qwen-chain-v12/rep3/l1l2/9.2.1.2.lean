import ContractForge
open ContractForge

-- 9.2.1.2: 9.2.1.2 Each mobile shall be identified by a unique telephone number. (M)

-- L0 spec

structure Input where
  phoneNumbers : List String
  deriving DecidableEq, Repr

structure Output where
  phoneNumbers : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.phoneNumbers.Nodup
  post := fun i o => o.phoneNumbers.Nodup ∧
                     (∀ pn ∈ o.phoneNumbers, pn ∈ i.phoneNumbers) ∧
                     o.phoneNumbers.length = i.phoneNumbers.length

example : Spec.pre { phoneNumbers := ["1234567890", "2345678901"] } ∧
          Spec.post { phoneNumbers := ["1234567890", "2345678901"] }
                    { phoneNumbers := ["1234567890", "2345678901"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { phoneNumbers := x.phoneNumbers.filter (fun pn => decide (pn ∈ x.phoneNumbers)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  first
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); (repeat' split) <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases x <;> simp_all <;> (repeat' split) <;> (first | done | (simp_all; done) | omega | grind | decide))

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
