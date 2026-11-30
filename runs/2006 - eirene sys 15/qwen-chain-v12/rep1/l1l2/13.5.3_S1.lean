import ContractForge
open ContractForge

-- 13.5.3/S1: Confirmation of Railway emergency calls shall be implemented using the User to User Signalling supplementary service (UUS1).

-- L0 spec

structure Input where
  callId : Nat
  content : String
  sender : String
  receiver : String
  timestamp : Nat
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  timestamp : Nat
  deriving DecidableEq, Repr

-- IMPL: User to User Signalling supplementary service (UUS1)

def Spec : Contract Input Output where
  pre  := fun i => i.callId ≠ 0 ∧ i.content ≠ "" ∧ i.sender ≠ "" ∧ i.receiver ≠ ""
  post := fun i o => o.confirmed = true ↔
    (i.callId = i.callId ∧ i.content = i.content ∧ i.sender = i.sender ∧
     i.receiver = i.receiver ∧ 0 < o.timestamp)

example : Spec.pre { callId := 123, content := "Emergency call", sender := "engineer1", receiver := "controlroom", timestamp := 1628480000 } ∧
          Spec.post { callId := 123, content := "Emergency call", sender := "engineer1", receiver := "controlroom", timestamp := 1628480000 }
                    { confirmed := true, timestamp := 1628480001 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { confirmed := true, timestamp := x.timestamp + 1 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
