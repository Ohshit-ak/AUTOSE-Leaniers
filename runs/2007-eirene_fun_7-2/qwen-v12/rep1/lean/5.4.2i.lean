import ContractForge
open ContractForge

-- 5.4.2i: 5.4.2i The design of the equipment shall make it possible to install it within a cab complying with the requirements of UIC fiche 651 concerning the layout of cab equipment . (M)
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  cabLayout : String
  deriving DecidableEq, Repr

structure Output where
  installable : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabLayout ≠ ""
  post := fun i o => o.installable = true ↔
    i.cabLayout.splitOn " " = ["UIC", "fiche", "651", "concerning", "the", "layout", "of", "cab", "equipment"]

example : Spec.pre { cabLayout := "UIC fiche 651 concerning the layout of cab equipment" } ∧
          Spec.post { cabLayout := "UIC fiche 651 concerning the layout of cab equipment" }
                    { installable := true } := by
  unfold Spec; decide
