import ContractForge
open ContractForge

-- 9.2.1.2: 9.2.1.2 Each mobile shall be identified by a unique telephone number. (M)

-- L0 spec

structure Input where
  telephoneNumber : String
  valid           : Bool
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => (o.valid = true ↔
    (10 ≤ i.telephoneNumber.length ∧ i.telephoneNumber.length ≤ 11 ∧
     i.telephoneNumber.toList.all Char.isDigit = true)) ∧
    (o.valid = false ↔ i.telephoneNumber.length < 10 ∨ i.telephoneNumber.length > 11 ∨
     i.telephoneNumber.toList.any (· ≠ '0') = true)

example : Spec.pre { telephoneNumber := "", valid := true } ∧ Spec.post { telephoneNumber := "", valid := true } { valid := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { valid := decide (10 ≤ x.telephoneNumber.length ∧ x.telephoneNumber.length ≤ 11 ∧ x.telephoneNumber.toList.all Char.isDigit = true) }
