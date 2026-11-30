import ContractForge
open ContractForge

-- 5.3.12/S1: The Cab radio shall be able to receive, display and store incoming short (SMS) text messages (see section 12).

-- L0 spec

structure Message where
  text : String
  sender : String
  deriving DecidableEq, Repr

structure Input where
  messages : List Message
  deriving DecidableEq, Repr

structure Output where
  messages : List Message
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.messages.length < 100 ∧
                   ∀ m ∈ i.messages, Message.sender m ≠ "" ∧ Message.text m ≠ ""
  post := fun i o => o.messages.length = i.messages.length ∧
                     ∀ m ∈ o.messages, Message.sender m ≠ "" ∧ Message.text m ≠ ""

example : Spec.pre { messages := [{ text := "hello", sender := "123" },
                                   { text := "world", sender := "456" }] } ∧
          Spec.post { messages := [{ text := "hello", sender := "123" },
                                    { text := "world", sender := "456" }] }
                    { messages := [{ text := "hello", sender := "123" },
                                   { text := "world", sender := "456" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { messages := x.messages.filter (fun m => decide (Message.sender m ≠ "" ∧ Message.text m ≠ "")) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
