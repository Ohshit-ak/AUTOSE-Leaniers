import ContractForge
open ContractForge

-- 4.1.1.5: Track to train transmission shall provide the capability to send different speed profiles for specific train categories.
-- compiles: True · rejects_bad_example: True · checked: True

structure SpeedProfile where
  category : String
  speeds   : List Nat
  deriving DecidableEq, Repr

structure Input where
  category : String
  speeds   : List Nat
  deriving DecidableEq, Repr

structure Output where
  category : String
  speeds   : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.category ≠ "" ∧ i.speeds.Nodup
  post := fun i o => o.category = i.category ∧
                     (o.speeds = i.speeds ↔ i.category = "Default") ∧
                     (o.speeds ≠ i.speeds ↔ i.category ≠ "Default")

example : Spec.pre { category := "Express", speeds := [100, 120, 150] } ∧ Spec.post { category := "Express", speeds := [100, 120, 150] } { category := "Express", speeds := [] } := by
  unfold Spec; decide
