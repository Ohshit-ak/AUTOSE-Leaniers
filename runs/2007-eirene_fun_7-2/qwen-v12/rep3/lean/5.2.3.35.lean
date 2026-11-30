import ContractForge
open ContractForge

-- 5.2.3.35: 5.2.3.35 The functional number of other on-train users who may be addressed through the Cab radio via the on-train bus shall be registered/deregistered automatically at the same time as the registration/deregistration of the drivers functional number. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  driversNumber : Nat
  otherNumbers  : List Nat
  deriving DecidableEq, Repr

structure Output where
  driversNumber : Nat
  otherNumbers  : List Nat
  deriving DecidableEq, Repr

-- IMPL: Simultaneous registration/deregistration of driver and other numbers

def Spec : Contract Input Output where
  pre  := fun i => i.driversNumber ∈ i.otherNumbers
  post := fun i o => (o.driversNumber = i.driversNumber ∧
                      o.otherNumbers = i.otherNumbers) ∨
                     (o.driversNumber = i.driversNumber + 1 ∧
                      o.otherNumbers = i.otherNumbers) ∨
                     (o.driversNumber = i.driversNumber - 1 ∧
                      o.otherNumbers = i.otherNumbers)

example : Spec.pre { driversNumber := 10, otherNumbers := [9, 10, 11] } ∧
          Spec.post { driversNumber := 10, otherNumbers := [9, 10, 11] }
                    { driversNumber := 10, otherNumbers := [9, 10, 11] } := by
  unfold Spec; decide

example : Spec.pre { driversNumber := 10, otherNumbers := [9, 10, 11] } ∧
          Spec.post { driversNumber := 10, otherNumbers := [9, 10, 11] }
                    { driversNumber := 11, otherNumbers := [9, 10, 11] } := by
  unfold Spec; decide

example : Spec.pre { driversNumber := 10, otherNumbers := [9, 10, 11] } ∧
          Spec.post { driversNumber := 10, otherNumbers := [9, 10, 11] }
                    { driversNumber := 9, otherNumbers := [9, 10, 11] } := by
  unfold Spec; decide
