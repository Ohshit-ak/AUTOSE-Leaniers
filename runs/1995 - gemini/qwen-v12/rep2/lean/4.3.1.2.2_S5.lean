import ContractForge
open ContractForge

-- 4.3.1.2.2/S5: A client can communicate with an arbitrary number of servers.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  clientID : Nat
  servers  : List Nat
  deriving DecidableEq, Repr

structure Output where
  clientID : Nat
  servers  : List Nat
  messages : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.clientID = i.clientID ∧
                     o.servers = i.servers ∧
                     o.messages.length = i.servers.length

example : Spec.pre { clientID := 1, servers := [2, 3, 4] } ∧
          Spec.post { clientID := 1, servers := [2, 3, 4] }
                    { clientID := 1, servers := [2, 3, 4], messages := ["Server 2 responded", "Server 3 responded", "Server 4 responded"] } := by
  unfold Spec; decide
