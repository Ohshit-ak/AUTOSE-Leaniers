import ContractForge
open ContractForge

-- 5.2.3.4: 5.2.3.4 When switched off, the radio shall retain any numbers which are stored at the time the radio is switched off. (M) Switch radio MMI on/off

-- L0 spec

structure Input where
  storedNumbers : List Nat
  deriving DecidableEq, Repr

structure Output where
  storedNumbers : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.storedNumbers.Nodup
  post := fun i o => i.storedNumbers = o.storedNumbers

example : Spec.pre { storedNumbers := [5, 10, 15] } ∧
          Spec.post { storedNumbers := [5, 10, 15] } { storedNumbers := [5, 10, 15] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { storedNumbers := x.storedNumbers }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
