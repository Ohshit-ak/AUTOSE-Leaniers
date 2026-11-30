import ContractForge
open ContractForge

-- 2.5/S1: SYSTEM INTEGRATION AND DATA EXCHANGE Systems integration requirements specific to systems supporting OM are included in the section below and describe the types of data that OM should be able to send and receive.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  outbreakId : Nat
  affectedLocations : List String
  status : String
  deriving DecidableEq, Repr

structure Output where
  receivedOutbreakId : Nat
  receivedStatus : String
  newAffectedLocations : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.outbreakId ≠ 0 ∧ i.affectedLocations.Nodup ∧
                  i.status ∈ ["active", "resolved", "unknown"]
  post := fun i o => o.receivedOutbreakId = i.outbreakId ∧
                     o.receivedStatus = i.status ∧
                     (i.affectedLocations = o.newAffectedLocations ∨
                      (i.status = "resolved" ∧ o.newAffectedLocations.length = 0)) ∧
                     o.newAffectedLocations.Nodup

example : Spec.pre { outbreakId := 1, affectedLocations := ["Tokyo", "Osaka"], status := "active" } ∧
          Spec.post { outbreakId := 1, affectedLocations := ["Tokyo", "Osaka"], status := "active" }
                     { receivedOutbreakId := 1, receivedStatus := "active", newAffectedLocations := ["Tokyo", "Osaka"] } := by
  unfold Spec; decide
