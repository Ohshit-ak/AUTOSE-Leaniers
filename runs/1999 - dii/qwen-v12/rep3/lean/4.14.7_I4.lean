import ContractForge
open ContractForge

-- 4.14.7/I4: COE Chief Engineer's Role. The COE Chief Engineer will approve a single Point of Contact (POC) for a COI to manage the tags within that COI. The COE Chief Engineer will reserve ultimate authority to mediate any unresolved disputes within all COIs.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  poc : String
  deriving DecidableEq, Repr

structure Output where
  approved : Bool
  disputes : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.approved = true ↔ i.poc ≠ "" ∧
                     o.disputes = 0

example : Spec.pre { poc := "alice" } ∧
          Spec.post { poc := "alice" }
                    { approved := true, disputes := 0 } := by
  unfold Spec; decide
