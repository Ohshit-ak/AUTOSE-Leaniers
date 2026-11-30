import ContractForge
open ContractForge

-- 4.3.1.2.2/S5: A client can communicate with an arbitrary number of servers.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  servers : List String
  deriving DecidableEq, Repr

structure Output where
  responses : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.servers.Nodup
  post := fun i o => o.responses.length = i.servers.length ∧
                     (∀ j ∈ i.servers, o.responses.contains j)

example : Spec.pre { servers := ["server1", "server2"] } ∧
          Spec.post { servers := ["server1", "server2"] }
                    { responses := ["server1", "server2"] } := by
  unfold Spec; decide
