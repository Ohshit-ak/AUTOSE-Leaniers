import ContractForge
open ContractForge

-- 4.1/I6: End User Mode: Portion of XS services shall be used by various classes of users: data consumers, data and database managers, network information infrastructure resource managers. Some of these uses of the data management services will entail unique requirements that shall be fulfilled within the capability of XS services.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  userClass : String
  deriving DecidableEq, Repr

structure Output where
  serviceUsed : Bool
  uniqueRequirements : Bool
  userClass : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userClass ∈ ["data consumer", "data and database manager", "network information infrastructure resource manager"]
  post := fun i o => (o.serviceUsed = true) ∧
                     (o.uniqueRequirements = true ↔
                      (i.userClass = "data consumer" → o.userClass = "data consumer") ∧
                      (i.userClass = "data and database manager" → o.userClass = "data and database manager") ∧
                      (i.userClass = "network information infrastructure resource manager" → o.userClass = "network information infrastructure resource manager"))

example : Spec.pre { userClass := "data consumer" } ∧
          Spec.post { userClass := "data consumer" } { serviceUsed := true, uniqueRequirements := true, userClass := "data consumer" } := by
  unfold Spec; decide
