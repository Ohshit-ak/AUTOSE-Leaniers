import ContractForge
open ContractForge

-- 4.14.7/I4: COE Chief Engineer's Role. The COE Chief Engineer will approve a single Point of Contact (POC) for a COI to manage the tags within that COI. The COE Chief Engineer will reserve ultimate authority to mediate any unresolved disputes within all COIs.
-- compiles: True · rejects_bad_example: None · checked: False

structure COI where
  id : Nat
  deriving DecidableEq, Repr

structure POC where
  name : String
  email : String
  deriving DecidableEq, Repr

structure Input where
  coiId : Nat
  poc : POC
  disputes : List String
  deriving DecidableEq, Repr

structure Output where
  approved : Bool
  poc : POC
  disputes : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.disputes.Nodup
  post := fun i o => o.approved ↔
    (o.poc = i.poc ∧
     o.disputes = i.disputes ∧
     (o.approved = true ↔
      i.disputes.length = 0 ∨
      (∃ d ∈ i.disputes, d = "COE Chief Engineer" ∧
       i.disputes.count d = 1)))

example : Spec.pre { coiId := 1, poc := { name := "Alice", email := "alice@example.com" }, disputes := [] } ∧ Spec.post { coiId := 1, poc := { name := "Alice", email := "alice@example.com" }, disputes := [] } { approved := false, poc := { name := "Alice", email := "alice@example.com" }, disputes := ["Other", "Other"] } := by
  unfold Spec; decide
