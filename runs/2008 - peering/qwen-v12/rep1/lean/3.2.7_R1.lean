import ContractForge
open ContractForge

-- 3.2.7/R1: Malicious requests are detected and rejected.
-- compiles: True · rejects_bad_example: None · checked: True

structure Request where
  ip       : String
  user     : String
  timestamp: String
  deriving DecidableEq, Repr

structure Input where
  requests : List Request
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.requests.length > 0
  post := fun i o => (o.accepted = false ↔
    ∃ r ∈ i.requests, r.ip = "malicious.ip" ∨ r.user = "malicious.user")

example : Spec.pre { requests := [{ ip := "good.ip", user := "good.user", timestamp := "2023-10-01" },
                                   { ip := "malicious.ip", user := "malicious.user", timestamp := "2023-10-02" }] } ∧
          Spec.post { requests := [{ ip := "good.ip", user := "good.user", timestamp := "2023-10-01" },
                                    { ip := "malicious.ip", user := "malicious.user", timestamp := "2023-10-02" }] }
                    { accepted := false } := by
  unfold Spec; decide
