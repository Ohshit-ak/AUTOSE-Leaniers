import ContractForge
open ContractForge

-- 5.2.2.7: 5.2.2.7 If the functional identity of the connected party contains an alphanumeric description, this shall also be displayed. (M)

-- L0 spec

structure Input where
  description : String
  deriving DecidableEq, Repr

structure Output where
  displayed : String
  deriving DecidableEq, Repr

def isAlphanumeric (s : String) : Bool :=
  s.toList.all (·.isAlphanum)

def Spec : Contract Input Output where
  pre  := fun i => i.description ≠ ""
  post := fun i o => (o.displayed = i.description ↔ isAlphanumeric i.description) ∧
                     (¬ isAlphanumeric i.description → o.displayed = "Unknown")

example : Spec.pre { description := "Cab Radio" } ∧ Spec.post { description := "Cab Radio" } { displayed := "Unknown" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { displayed := if isAlphanumeric x.description then x.description else "Unknown" }
