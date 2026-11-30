import ContractForge
open ContractForge

-- 13.4.6: 13.4.6 For Railway emergency calls received by a mobile, the automatic confirmation message of the receiving mobile shall contain: (M) the time at which the call was first received; the time at which the call was lost (or terminated); the group identity of the sender; the functional number of the recipient; the train number and engine number of the recipient, if a train.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  callTimeReceived : Nat  -- time at which the call was first received
  callTimeLost     : Nat  -- time at which the call was lost (or terminated)
  senderGroupID    : String
  recipientFuncNum : String
  recipientTrainNum : Option String
  recipientEngineNum : Option String
  deriving DecidableEq, Repr

structure Output where
  confirmationMessage : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => 
    o.confirmationMessage = 
      s!"Time received: {i.callTimeReceived}\nTime lost: {i.callTimeLost}\nSender group ID: {i.senderGroupID}\nRecipient functional number: {i.recipientFuncNum}\nRecipient train number: {i.recipientTrainNum.getD ""}\nRecipient engine number: {i.recipientEngineNum.getD ""}"

example : Spec.pre { callTimeReceived := 1584567890, callTimeLost := 1584567900, 
                     senderGroupID := "GRP123", recipientFuncNum := "FN456", 
                     recipientTrainNum := some "TN789", recipientEngineNum := some "EN101" } ∧
          Spec.post { callTimeReceived := 1584567890, callTimeLost := 1584567900, 
                      senderGroupID := "GRP123", recipientFuncNum := "FN456", 
                      recipientTrainNum := some "TN789", recipientEngineNum := some "EN101" }
                    { confirmationMessage := "Time received: 1584567890\nTime lost: 1584567900\nSender group ID: GRP123\nRecipient functional number: FN456\nRecipient train number: TN789\nRecipient engine number: EN101" } := by
  set_option maxRecDepth 1000 in
  unfold Spec; decide
