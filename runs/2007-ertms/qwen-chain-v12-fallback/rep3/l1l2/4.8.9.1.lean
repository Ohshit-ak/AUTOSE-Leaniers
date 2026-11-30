import ContractForge
open ContractForge

-- 4.8.9.1: It shall be possible to send fixed text messages from track to train

-- L0 spec

structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => o.sent = true ∧
                     (o.message = i.message)

example : Spec.pre { message := "Track to train: Please proceed with caution." } ∧
          Spec.post { message := "Track to train: Please proceed with caution." }
                    { sent := true, message := "Track to train: Please proceed with caution." } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sent := true,
    message := x.message }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
