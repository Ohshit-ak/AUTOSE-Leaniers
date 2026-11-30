import ContractForge
open ContractForge

-- 13.4.6: 13.4.6 For Railway emergency calls received by a mobile, the automatic confirmation message of the receiving mobile shall contain: (M) the time at which the call was first received; the time at which the call was lost (or terminated); the group identity of the sender; the functional number of the recipient; the train number and engine number of the recipient, if a train.
-- compiles: True · rejects_bad_example: True · checked: True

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
