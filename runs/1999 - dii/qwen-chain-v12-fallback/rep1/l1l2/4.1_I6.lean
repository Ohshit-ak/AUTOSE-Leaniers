import ContractForge
open ContractForge

-- 4.1/I6: End User Mode: Portion of XS services shall be used by various classes of users: data consumers, data and database managers, network information infrastructure resource managers. Some of these uses of the data management services will entail unique requirements that shall be fulfilled within the capability of XS services.

-- L0 spec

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

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { serviceUsed := true,
    uniqueRequirements := decide (x.userClass = "data consumer" → "data consumer" = "data consumer") ∧
                         decide (x.userClass = "data and database manager" → "data and database manager" = "data and database manager") ∧
                         decide (x.userClass = "network information infrastructure resource manager" → "network information infrastructure resource manager" = "network information infrastructure resource manager"),
    userClass := x.userClass }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
