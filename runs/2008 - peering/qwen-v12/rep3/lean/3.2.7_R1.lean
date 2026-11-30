import ContractForge
open ContractForge

-- 3.2.7/R1: Malicious requests are detected and rejected.
-- compiles: True · rejects_bad_example: True · checked: True

structure Request where
  ip        : String
  userAgent : String
  deriving DecidableEq, Repr

structure Input where
  ip        : String
  userAgent : String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.ip ≠ "" ∧ i.userAgent ≠ ""
  post := fun i o => (o.accepted = false ↔
    (i.ip = "192.168.1.1" ∨ i.userAgent.contains "malicious")) ∧
    (o.accepted = true → (i.ip ≠ "192.168.1.1" ∧ ¬(i.userAgent.contains "malicious")))

example : Spec.pre { ip := "192.168.1.1", userAgent := "maliciousUserAgent" } ∧
          Spec.post { ip := "192.168.1.1", userAgent := "maliciousUserAgent" }
                    { accepted := false } := by
  unfold Spec; decide
