import ContractForge
open ContractForge

-- 7.2.2.9: 7.2.2.9 If the system is not able to connect the call, an audible and visual indication shall be provided to the user. (M) Send Railway emergency call

-- L0 spec

structure Input where
  systemConnected : Bool
  emergencyCallSent : Bool
  deriving DecidableEq, Repr

structure Output where
  audibleIndication : Bool
  visualIndication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.systemConnected = false
  post := fun i o => (o.audibleIndication = true ∧ o.visualIndication = true) ↔
                     (i.systemConnected = false ∧ i.emergencyCallSent = false)

example : Spec.pre { systemConnected := false, emergencyCallSent := false } ∧
          Spec.post { systemConnected := false, emergencyCallSent := false }
                    { audibleIndication := true, visualIndication := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { audibleIndication := x.systemConnected = false, visualIndication := x.emergencyCallSent = false }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
