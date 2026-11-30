import ContractForge
open ContractForge

-- 13.4.8: 13.4.8 The performance of the confirmation procedure shall not be dependent upon the current use of the mobile and shall not overload the network. (M)

-- L0 spec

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
                     (o.networkLoadAfter = i.networkLoad + 1 ↔ i.mobileBusy = true ∧ i.networkLoad < 255) ∧
                     (o.networkLoadAfter = i.networkLoad + 1 ↔ i.networkLoad ≥ 255)

example : Spec.pre { mobileBusy := false, networkLoad := 50 } ∧ Spec.post { mobileBusy := false, networkLoad := 50 } { confirmationSent := true, networkLoadAfter := 50 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { confirmationSent := true,
    networkLoadAfter := if x.mobileBusy then
                          if x.networkLoad < 255 then
                            x.networkLoad + 1
                          else
                            x.networkLoad
                        else
                            x.networkLoad }
