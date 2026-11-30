import ContractForge
open ContractForge

-- Design Contraints/S3: The system will automatically create Staff Code with Suffix as VSP Code + SC + 3 digit.
-- compiles: False · rejects_bad_example: None · checked: False

structure StaffCode where
  vspCode : String
  suffix  : String
  fullCode : String
  deriving DecidableEq, Repr

structure Input where
  vspCode : String
  deriving DecidableEq, Repr

structure Output where
  fullCode : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vspCode ≠ ""
  post := fun i o => o.fullCode = i.vspCode ++ "SC" ++ (i.vspCode.length + 2).toString.take 3

example : Spec.pre { vspCode := "12345" } ∧
          Spec.post { vspCode := "12345" }
                    { fullCode := "12345SC001" } := by
  unfold Spec; decide
