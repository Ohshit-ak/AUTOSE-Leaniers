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
  post := fun i o => o.updatedRequirements.length = i.requirements.length ∧
                     (∀ r ∈ o.updatedRequirements, r.status = "maintained" ∨ r.status = "adapted" ∨ r.status = "changed") ∧
                     (∀ r ∈ i.requirements, ∃ r' ∈ o.updatedRequirements, r.id = r'.id ∧ r.status = r'.status)

example : Spec.pre { requirements := [{ id := 1, description := "Feature A", status := "maintained" },
                                        { id := 2, description := "Feature B", status := "adapted" },
                                        { id := 3, description := "Feature C", status := "changed" }] } ∧
          Spec.post { requirements := [{ id := 1, description := "Feature A", status := "maintained" },
                                        { id := 2, description := "Feature B", status := "adapted" },
                                        { id := 3, description := "Feature C", status := "changed" }] }
                    { updatedRequirements := [{ id := 1, description := "Feature A", status := "maintained" },
                                               { id := 2, description := "Feature B", status := "adapted" },
                                               { id := 3, description := "Feature C", status := "changed" }] } := by
  unfold Spec; decide
