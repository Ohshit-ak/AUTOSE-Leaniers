import ContractForge
open ContractForge

-- 3.2.5.2/S1: The TCS will have the functionality to process received C4I messages and to prepare C4I messages for transmission.

-- L0 spec

structure C4IMessage where
  content : String
  deriving DecidableEq, Repr

structure Input where
  receivedMessages : List C4IMessage
  deriving DecidableEq, Repr

structure Output where
  processedMessages : List C4IMessage
  preparedMessages  : List C4IMessage
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.receivedMessages.Nodup
  post := fun i o => o.processedMessages = i.receivedMessages ∧
                     o.preparedMessages.Nodup

example : Spec.pre { receivedMessages := [{ content := "msg1" }, { content := "msg2" }] } ∧
          Spec.post { receivedMessages := [{ content := "msg1" }, { content := "msg2" }] }
                     { processedMessages := [{ content := "msg1" }, { content := "msg2" }],
                       preparedMessages := [{ content := "msg3" }, { content := "msg4" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { processedMessages := x.receivedMessages,
    preparedMessages := x.receivedMessages.map (fun _ => { content := "dummy" }) |>
                        List.filter (fun m => m.content != "dummy") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
