import ContractForge
open ContractForge

-- Design Contraints/S3: The system will automatically create Staff Code with Suffix as VSP Code + SC + 3 digit.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  vspCode : String
  deriving DecidableEq, Repr

structure Output where
  staffCode : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vspCode ≠ ""
  post := fun i o => o.staffCode = i.vspCode ++ "SC" ++ "003"

example : Spec.pre { vspCode := "12345" } ∧
          Spec.post { vspCode := "12345" }
                    { staffCode := "12345SC003" } := by
  unfold Spec; decide
