import ContractForge
open ContractForge

-- 2.1.1.2.1.10/S1: The system shall perform a search in the Active Directory to verify the status of the user - Active/Inactive within the company-when the user attempts to create/add a new user in the [system name] system.

-- L0 spec

structure Input where
  username : String
  deriving DecidableEq, Repr

structure Output where
  status : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ ""
  post := fun i o => o.status = "Active" ∨ o.status = "Inactive"

example : Spec.pre { username := "john" } ∧ Spec.post { username := "john" } { status := "Active" } := by
  unfold Spec; decide

example : Spec.pre { username := "john" } ∧ Spec.post { username := "john" } { status := "Inactive" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { status := if x.username = "" then "Inactive" else "Active" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
