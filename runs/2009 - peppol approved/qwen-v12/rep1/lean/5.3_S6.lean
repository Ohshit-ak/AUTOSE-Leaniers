import ContractForge
open ContractForge

-- 5.3/S6: The spreadsheet will be used in the project in order to maintain, adapt and perform change management to the requirements over the project lifetime.
-- compiles: True · rejects_bad_example: None · checked: True

structure Requirement where
  id      : Nat
  text    : String
  status  : String
  deriving DecidableEq, Repr

structure Input where
  requirements : List Requirement
  deriving DecidableEq, Repr

structure Output where
  updatedRequirements : List Requirement
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.requirements.Nodup ∧
                 i.requirements.all (fun r => r.status = "to be updated" ∨ r.status = "updated")
  post := fun i o => o.updatedRequirements = i.requirements.filter (fun r => r.status = "updated") ∧
                     o.updatedRequirements.length = (i.requirements.filter (fun r => r.status = "updated")).length

example : Spec.pre { requirements := [{ id := 1, text := "Req1", status := "to be updated" },
                                        { id := 2, text := "Req2", status := "to be updated" },
                                        { id := 3, text := "Req3", status := "updated" }] } ∧
          Spec.post { requirements := [{ id := 1, text := "Req1", status := "to be updated" },
                                        { id := 2, text := "Req2", status := "to be updated" },
                                        { id := 3, text := "Req3", status := "updated" }] }
                    { updatedRequirements := [{ id := 3, text := "Req3", status := "updated" }] } := by
  unfold Spec; decide
