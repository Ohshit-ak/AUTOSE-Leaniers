import ContractForge
open ContractForge

-- 4.2/S4: Messages can then be sent bi-directionally between the server and network elements.
-- compiles: True · rejects_bad_example: None · checked: True

structure Message where
  content : String
  deriving DecidableEq, Repr

structure Input where
  serverMessages : List Message
  networkElements : List String
  deriving DecidableEq, Repr

structure Output where
  serverMessages : List Message
  networkElementMessages : List Message
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.serverMessages.Nodup ∧ i.networkElements.Nodup
  post := fun i o => o.serverMessages = i.serverMessages ∧
                     (o.networkElementMessages.length = i.serverMessages.length) ∧
                     (∀ m ∈ o.networkElementMessages, ∃ n ∈ i.networkElements, m.content = n)

example : Spec.pre { serverMessages := [{ content := "msg1" }], networkElements := ["ne1"] } ∧
          Spec.post { serverMessages := [{ content := "msg1" }], networkElements := ["ne1"] }
                     { serverMessages := [{ content := "msg1" }], networkElementMessages := [{ content := "ne1" }] } := by
  unfold Spec; decide
