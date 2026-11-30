import ContractForge
open ContractForge

-- Design Constraints/S2: All the level of details will have a master table in order to update as per the program requirements.

-- L0 spec

structure Distributor where
  id       : Nat
  name     : String
  commissionRate : Nat
  active   : Bool
  deriving DecidableEq, Repr

structure Input where
  distributors : List Distributor
  deriving DecidableEq, Repr

structure Output where
  updatedDistributors : List Distributor
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.distributors.Nodup
  post := fun i o => o.updatedDistributors = i.distributors ∧
                     o.updatedDistributors.length = i.distributors.length

example : Spec.pre { distributors := [{ id := 1, name := "D1", commissionRate := 5, active := true },
                                        { id := 2, name := "D2", commissionRate := 10, active := false }] } ∧
          Spec.post { distributors := [{ id := 1, name := "D1", commissionRate := 5, active := true },
                                        { id := 2, name := "D2", commissionRate := 10, active := false }] }
                    { updatedDistributors := [{ id := 1, name := "D1", commissionRate := 5, active := true },
                                              { id := 2, name := "D2", commissionRate := 10, active := false }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { updatedDistributors := x.distributors }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
