import ContractForge
open ContractForge

-- 13.5.7/S1: Confirmation messages shall be sent to a confirmation centre using a defined short code (see table 9-10), which shall be associated with the GSM network.

-- L0 spec

structure Input where
  confirmationCode : String
  deriving DecidableEq, Repr

structure Output where
  sentToCenter : Bool
  shortCode    : String
  network      : String
  deriving DecidableEq, Repr

-- A valid confirmation code is a string of length 4 containing only digits.
def ValidConfirmationCode (code : String) : Bool :=
  code.length = 4 ∧ code.toList.all Char.isDigit = true

def Spec : Contract Input Output where
  pre  := fun i => ValidConfirmationCode i.confirmationCode
  post := fun i o => o.sentToCenter = true ∧
                     o.shortCode = "1234" ∧
                     o.network = "GSM"

example : Spec.pre { confirmationCode := "1234" } ∧
          Spec.post { confirmationCode := "1234" }
                    { sentToCenter := true, shortCode := "1234", network := "GSM" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sentToCenter := true,
    shortCode := "1234",
    network := "GSM" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
