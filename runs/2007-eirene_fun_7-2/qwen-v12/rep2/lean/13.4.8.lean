import ContractForge
open ContractForge

-- 13.4.8: 13.4.8 The performance of the confirmation procedure shall not be dependent upon the current use of the mobile and shall not overload the network. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  mobileBusy : Bool
  networkLoad : Nat
  deriving DecidableEq, Repr

structure Output where
  confirmationSent : Bool
  networkLoadAfter : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.confirmationSent = true ∧
                     (o.networkLoadAfter = i.networkLoad → i.mobileBusy = false) ∧
                     (o.networkLoadAfter = i.networkLoad + 1 → i.mobileBusy = true)

example : Spec.pre { mobileBusy := false, networkLoad := 50 } ∧
          Spec.post { mobileBusy := false, networkLoad := 50 }
                    { confirmationSent := true, networkLoadAfter := 50 } := by
  unfold Spec; decide

example : Spec.pre { mobileBusy := true, networkLoad := 50 } ∧
          Spec.post { mobileBusy := true, networkLoad := 50 }
                    { confirmationSent := true, networkLoadAfter := 51 } := by
  unfold Spec; decide
