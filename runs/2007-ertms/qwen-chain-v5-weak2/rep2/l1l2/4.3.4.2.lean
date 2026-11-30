import ContractForge
open ContractForge

-- 4.3.4.2: On lines fitted with RBC, the ETCS trainborne equipment shall be able to transmit the location of the entire train to the RBC.

-- L0 spec

structure Input where
  trainLocation : Nat -- location in meters
  deriving DecidableEq, Repr

structure Output where
  transmitted : Bool
  trainLocationTransmitted : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true -- no assumptions about the input
  post := fun i o => o.transmitted = true ∧
                     o.trainLocationTransmitted = i.trainLocation

example : Spec.pre { trainLocation := 12345 } ∧
          Spec.post { trainLocation := 12345 } { transmitted := true, trainLocationTransmitted := 12345 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { transmitted := true,
    trainLocationTransmitted := x.trainLocation }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
