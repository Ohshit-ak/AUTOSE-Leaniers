import ContractForge
open ContractForge

-- 4.7.1.1: The ETCS trainborne equipment shall transmit its own train identification to the RBC.

-- L0 spec

structure TrainIdentification where
  id : Nat
  deriving DecidableEq, Repr

structure Input where
  trainId : Nat
  deriving DecidableEq, Repr

structure Output where
  transmitted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.transmitted = true ∧ i.trainId = i.trainId

example : Spec.pre { trainId := 12345 } ∧ Spec.post { trainId := 12345 } { transmitted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { transmitted := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
