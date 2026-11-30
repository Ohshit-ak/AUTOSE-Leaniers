import ContractForge
open ContractForge

-- 4.1/I6: End User Mode: Portion of XS services shall be used by various classes of users: data consumers, data and database managers, network information infrastructure resource managers. Some of these uses of the data management services will entail unique requirements that shall be fulfilled within the capability of XS services.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  userClass : String
  deriving DecidableEq, Repr

structure Output where
  serviceUsed : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userClass ∈ ["data consumer", "data and database manager", "network information infrastructure resource manager"]
  post := fun i o => 
    o.serviceUsed = 
      if i.userClass = "data consumer" then "data retrieval and analysis services"
      else if i.userClass = "data and database manager" then "data and database management services"
      else "network information infrastructure management services"

example : Spec.pre { userClass := "data and database manager" } ∧
          Spec.post { userClass := "data and database manager" }
                    { serviceUsed := "data and database management services" } := by
  unfold Spec; decide
