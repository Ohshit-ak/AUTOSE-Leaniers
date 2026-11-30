import ContractForge
open ContractForge

-- 13.4.6: 13.4.6 For Railway emergency calls received by a mobile, the automatic confirmation message of the receiving mobile shall contain: (M) the time at which the call was first received; the time at which the call was lost (or terminated); the group identity of the sender; the functional number of the recipient; the train number and engine number of the recipient, if a train.

-- L0 spec

structure Input where
  callTimeReceived : Nat
  callTimeLost     : Nat
  senderGroup      : String
  recipientFuncNum : String
  recipientTrain   : Option String
  recipientEngine  : Option String
  deriving DecidableEq, Repr

structure Output where
  confirmationMessage : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callTimeReceived < i.callTimeLost
  post := fun i o => o.confirmationMessage = 
    s!"Time received: {i.callTimeReceived}\nTime lost: {i.callTimeLost}\nSender group: {i.senderGroup}\nRecipient functional number: {i.recipientFuncNum}\nRecipient train: {i.recipientTrain.getD ""}\nRecipient engine: {i.recipientEngine.getD ""}"

example : Spec.pre { callTimeReceived := 1452, callTimeLost := 1455, senderGroup := "GRP123", recipientFuncNum := "FN456", recipientTrain := some "T789", recipientEngine := some "E012" } ∧
          Spec.post { callTimeReceived := 1452, callTimeLost := 1455, senderGroup := "GRP123", recipientFuncNum := "FN456", recipientTrain := some "T789", recipientEngine := some "E012" }
                    { confirmationMessage := "Time received: 1452\nTime lost: 1455\nSender group: GRP123\nRecipient functional number: FN456\nRecipient train: T789\nRecipient engine: E012" } := by
  set_option maxRecDepth 1000 in
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { confirmationMessage := s!"Time received: {x.callTimeReceived}\nTime lost: {x.callTimeLost}\nSender group: {x.senderGroup}\nRecipient functional number: {x.recipientFuncNum}\nRecipient train: {x.recipientTrain.getD ""}\nRecipient engine: {x.recipientEngine.getD ""}" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
