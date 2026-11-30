import ContractForge
open ContractForge

-- 5.4.2i: 5.4.2i The design of the equipment shall make it possible to install it within a cab complying with the requirements of UIC fiche 651 concerning the layout of cab equipment . (M)
-- compiles: True · rejects_bad_example: None · checked: False

structure Cab where
  layout : String
  deriving DecidableEq, Repr

structure Input where
  cabLayout  : String
  cabUic     : String
  cabComply  : Bool
  deriving DecidableEq, Repr

structure Output where
  cabComply : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabUic = "UIC fiche 651" ∧ i.cabComply
  post := fun i o => o.cabComply = true

example : Spec.pre { cabLayout := "valid layout", cabUic := "UIC fiche 651", cabComply := true } ∧
          Spec.post { cabLayout := "valid layout", cabUic := "UIC fiche 651", cabComply := true }
                     { cabComply := true } := by
  unfold Spec; decide
