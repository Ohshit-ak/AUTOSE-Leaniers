import ContractForge
open ContractForge

-- 11.2.2.3: 11.2.2.3 If alphanumeric numbers are applied by a national railway, the railway will be responsible for the translation to unique numeric functional numbers compatible with the EIRENE specification. (I)

-- L0 spec

structure FunctionalNumber where
  alphanumeric : String
  deriving DecidableEq, Repr

structure NumericFunctionalNumber where
  numeric : Nat
  deriving DecidableEq, Repr

structure Input where
  alphanumeric : String
  deriving DecidableEq, Repr

structure Output where
  numeric : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.alphanumeric ≠ ""
  post := fun i o => o.numeric = i.alphanumeric.length + 1000

example : Spec.pre { alphanumeric := "a" } ∧ Spec.post { alphanumeric := "a" } { numeric := 1001 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { numeric := x.alphanumeric.length + 1000 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
