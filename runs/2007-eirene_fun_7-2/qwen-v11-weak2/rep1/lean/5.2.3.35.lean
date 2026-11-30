import ContractForge
open ContractForge

-- 5.2.3.35: 5.2.3.35 The functional number of other on-train users who may be addressed through the Cab radio via the on-train bus shall be registered/deregistered automatically at the same time as the registration/deregistration of the drivers functional number. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  driversNumber : Nat
  onTrainUsers  : List Nat
  deriving DecidableEq, Repr

structure Output where
  driversNumber : Nat
  onTrainUsers  : List Nat
  deriving DecidableEq, Repr

-- IMPL: Algorithm to register/deregister on-train users' functional numbers
def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.driversNumber = i.driversNumber ∧
                     o.onTrainUsers = i.onTrainUsers ∧
                     (i.onTrainUsers.length = o.onTrainUsers.length) ∧
                     (i.onTrainUsers.all (fun n => n ∈ o.onTrainUsers) = true) ∧
                     (o.onTrainUsers.all (fun n => n ∈ i.onTrainUsers) = true)

example : Spec.pre { driversNumber := 123, onTrainUsers := [456, 789] } ∧
          Spec.post { driversNumber := 123, onTrainUsers := [456, 789] }
                    { driversNumber := 123, onTrainUsers := [456, 789] } := by
  unfold Spec; decide
