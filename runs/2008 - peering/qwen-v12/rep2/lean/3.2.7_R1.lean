import ContractForge
open ContractForge

-- 3.2.7/R1: Malicious requests are detected and rejected.
-- compiles: True · rejects_bad_example: True · checked: True

structure Request where
  ip        : String
  userAgent : String
  deriving DecidableEq, Repr

structure Input where
  requests : List Request
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => (o.accepted = false ↔
    ∃ r ∈ i.requests, r.ip = "192.168.1.1" ∨ r.userAgent = "malicious/1.0")

example : Spec.pre { requests := [{ ip := "192.168.1.1", userAgent := "good/1.0" },
                                   { ip := "10.0.0.1", userAgent := "malicious/1.0" }] } ∧
          Spec.post { requests := [{ ip := "192.168.1.1", userAgent := "good/1.0" },
                                    { ip := "10.0.0.1", userAgent := "malicious/1.0" }] }
                    { accepted := false } := by
  unfold Spec; decide
