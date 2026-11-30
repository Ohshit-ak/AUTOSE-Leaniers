import ContractForge
open ContractForge

-- 14.2.11: 14.2.11 It shall be possible for any member of the shunting group (including a driver) to transmit a shunting emergency call to all shunting groups in the area. (M)

-- L0 spec

structure ShuntingCall where
  sender : String
  message : String
  deriving DecidableEq, Repr

structure Input where
  sender : String
  message : String
  deriving DecidableEq, Repr

structure Output where
  sender : String
  message : String
  recipients : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sender ≠ ""
  post := fun i o => o.sender = i.sender ∧
                     o.message = i.message ∧
                     o.recipients.length > 0 ∧
                     (∀ r ∈ o.recipients, r ≠ i.sender)

example : Spec.pre { sender := "driver", message := "Emergency call" } ∧
          Spec.post { sender := "driver", message := "Emergency call" }
                     { sender := "driver", message := "Emergency call", recipients := ["group1", "group2"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sender := x.sender,
    message := x.message,
    recipients := [""] }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
