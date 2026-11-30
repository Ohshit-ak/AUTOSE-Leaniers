import ContractForge
open ContractForge

-- 3.8.4/S1: The network shall send the SET-PARAMETER message with the attribute "D-ATT = F"3 [EN 301 515, Index [6]] to the mobile of the talking subscriber only if it has received the 3-digit sequence "#**" transmitted via DTMF from all the talking controllers4.

-- L0 spec

structure Input where
  dAtt : String
  sequenceReceived : Bool
  deriving DecidableEq, Repr

structure Output where
  sentSetParameter : Bool
  deriving DecidableEq, Repr

-- IMPL: DTMF sequence validation and muting/unmuting for VGCS calls

def Spec : Contract Input Output where
  pre  := fun i => i.sequenceReceived = true
  post := fun i o => (o.sentSetParameter = true ↔
    i.sequenceReceived = true ∧ i.dAtt = "#**")

example : Spec.pre { dAtt := "#**", sequenceReceived := true } ∧
          Spec.post { dAtt := "#**", sequenceReceived := true }
                    { sentSetParameter := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sentSetParameter := decide (x.sequenceReceived = true ∧ x.dAtt = "#**") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
