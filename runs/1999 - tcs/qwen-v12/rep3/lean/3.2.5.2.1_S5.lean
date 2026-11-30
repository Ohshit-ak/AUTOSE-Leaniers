import ContractForge
open ContractForge

-- 3.2.5.2.1/S5: Review Incoming Annotated as well as Un-annotated Digital Imagery [SSS233] All digital messages received by the TCS shall be automatically checked for errors and corrected when possible. [SSS234] All erroneous messages that cannot be corrected by TCS shall be flagged to the operator. [SSS235] The TCS shall provide the capability to log all incoming and outgoing formatted tactical messages. [SSS236]
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  digitalMessages : List String
  deriving DecidableEq, Repr

structure Output where
  correctedMessages : List String
  erroneousMessages : List String
  logEntries        : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.digitalMessages.Nodup
  post := fun i o => 
    (∀ m ∈ i.digitalMessages, m ∈ o.correctedMessages ∨ m ∈ o.erroneousMessages) ∧
    (o.correctedMessages.length + o.erroneousMessages.length = i.digitalMessages.length) ∧
    (o.logEntries.length = i.digitalMessages.length) ∧
    (∀ m ∈ i.digitalMessages, 
      (m ∈ o.correctedMessages ↔ TCS.correct m) ∧
      (m ∈ o.erroneousMessages ↔ ¬TCS.correct m)) ∧
    (∀ l ∈ o.logEntries, l ∈ i.digitalMessages)

example : Spec.pre { digitalMessages := ["msg1", "msg2", "msg3"] } ∧
          Spec.post { digitalMessages := ["msg1", "msg2", "msg3"],
                      correctedMessages := ["msg1", "msg2"],
                      erroneousMessages := ["msg3"],
                      logEntries := ["msg1", "msg2", "msg3"] } := by
  unfold Spec; decide

-- IMPL: TCS corrects messages when possible and flags erroneous ones
def TCS.correct (msg : String) : Bool := 
  -- Assume TCS has some logic to correct messages
  msg.length ≤ 100
