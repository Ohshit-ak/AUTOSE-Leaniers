import ContractForge
open ContractForge

-- 12.2.1: 12.2.1 It should be possible to transfer text messages between ground and mobile(s) through the EIRENE system. (O)

-- L0 spec

structure TextMessage where
  sender  : String
  receiver: String
  content : String
  deriving DecidableEq, Repr

structure Input where
  sender  : String
  receiver: String
  content : String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  sender  : String
  receiver: String
  content : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sender ≠ "" ∧ i.receiver ≠ "" ∧ i.content ≠ ""
  post := fun i o => o.success = true ∧
    (o.message = "Text message sent successfully." ∧
     i.sender = i.sender ∧
     i.receiver = i.receiver ∧
     i.content = i.content)

example : Spec.pre { sender := "ground", receiver := "mobile", content := "test message" } ∧
          Spec.post { sender := "ground", receiver := "mobile", content := "test message" }
                    { success := true, message := "Text message sent successfully.", sender := "ground", receiver := "mobile", content := "test message" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { success := true,
    message := "Text message sent successfully.",
    sender := x.sender,
    receiver := x.receiver,
    content := x.content }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
