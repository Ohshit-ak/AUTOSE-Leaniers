import ContractForge
open ContractForge

-- 4.3.1.2.2/S5: A client can communicate with an arbitrary number of servers.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  clientID : Nat
  serverIDs : List Nat
  messages : List String
  deriving DecidableEq, Repr

structure Output where
  clientID : Nat
  serverIDs : List Nat
  messages : List String
  responses : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.clientID ≠ 0 ∧ i.serverIDs.Nodup ∧ i.messages.Nodup
  post := fun i o => o.clientID = i.clientID ∧
                     o.serverIDs = i.serverIDs ∧
                     o.messages = i.messages ∧
                     o.responses.length = i.messages.length ∧
                     ∀ m ∈ i.messages, ∃ r ∈ o.responses, r ≠ ""

example : Spec.pre { clientID := 1, serverIDs := [2, 3], messages := ["hello", "world"] } ∧
          Spec.post { clientID := 1, serverIDs := [2, 3], messages := ["hello", "world"] }
                    { responses := ["response1", "response2"] } := by
  unfold Spec; decide
