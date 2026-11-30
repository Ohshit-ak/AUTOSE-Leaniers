import ContractForge
open ContractForge

-- 5.3/S6: The spreadsheet will be used in the project in order to maintain, adapt and perform change management to the requirements over the project lifetime.
-- compiles: True · rejects_bad_example: True · checked: True

structure Requirement where
  id       : Nat
  description : String
  status   : String
  deriving DecidableEq, Repr

structure Input where
  requirements : List Requirement
  deriving DecidableEq, Repr

structure Output where
  updatedRequirements : List Requirement
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.requirements.Nodup
  post := fun i o => o.updatedRequirements = i.requirements.filter (fun r => r.status = "maintained" ∨ r.status = "adapted" ∨ r.status = "changed")

example : Spec.pre { requirements := [{ id := 1, description := "Requirement 1", status := "maintained" },
                                        { id := 2, description := "Requirement 2", status := "adapted" },
                                        { id := 3, description := "Requirement 3", status := "changed" }] } ∧
          Spec.post { requirements := [{ id := 1, description := "Requirement 1", status := "maintained" },
                                        { id := 2, description := "Requirement 2", status := "adapted" },
                                        { id := 3, description := "Requirement 3", status := "changed" }] }
                    { updatedRequirements := [{ id := 1, description := "Requirement 1", status := "maintained" },
                                              { id := 2, description := "Requirement 2", status := "adapted" },
                                              { id := 3, description := "Requirement 3", status := "changed" }] } := by
  unfold Spec; decide
