import ContractForge
open ContractForge

-- 3.2.5.2/S1: The TCS will have the functionality to process received C4I messages and to prepare C4I messages for transmission.

-- L0 spec

structure Input where
  receivedMessages : List String
  deriving DecidableEq, Repr

structure Output where
  processedMessages : List String
  preparedMessages  : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.receivedMessages.Nodup
  post := fun i o => o.processedMessages = i.receivedMessages ∧
                     o.preparedMessages = i.receivedMessages

example : Spec.pre { receivedMessages := ["msg1", "msg2"] } ∧
          Spec.post { receivedMessages := ["msg1", "msg2"] }
                    { processedMessages := ["msg1", "msg2"], preparedMessages := ["msg1", "msg2"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { processedMessages := x.receivedMessages,
    preparedMessages := x.receivedMessages }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
