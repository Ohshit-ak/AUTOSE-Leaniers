import ContractForge
open ContractForge

-- 12.2.1: 12.2.1 It should be possible to transfer text messages between ground and mobile(s) through the EIRENE system. (O)

-- L0 spec

structure TextMessage where
  sender   : String
  receiver : String
  content  : String
  deriving DecidableEq, Repr

structure Input where
  sender   : String
  receiver : String
  content  : String
  deriving DecidableEq, Repr

structure Output where
  status  : String
  message : TextMessage
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sender ≠ "" ∧ i.receiver ≠ "" ∧ i.content ≠ ""
  post := fun i o => (o.status = "success" ↔
    o.message.sender = i.sender ∧ o.message.receiver = i.receiver ∧
    o.message.content = i.content)

example : Spec.pre { sender := "admin", receiver := "user", content := "hello" } ∧
          Spec.post { sender := "admin", receiver := "user", content := "hello" }
                     { status := "success", message := { sender := "admin", receiver := "user", content := "hello" } } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { status := "success", message := { sender := x.sender, receiver := x.receiver, content := x.content } }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
