import ContractForge
open ContractForge

-- 1.4/S3: Expandable with unique codes, the owners can purchase to expand the inventory.

-- L0 spec

structure Code where
  value : Nat
  unique : Bool
  deriving DecidableEq, Repr

structure Input where
  inventory : List Code
  newCodes  : List Code
  deriving DecidableEq, Repr

structure Output where
  updatedInventory : List Code
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.newCodes.all (fun c => c.unique)
  post := fun i o => o.updatedInventory = i.inventory ++ i.newCodes

example : Spec.pre { inventory := [{ value := 1, unique := true },
                                    { value := 2, unique := true }],
                     newCodes := [{ value := 3, unique := true },
                                  { value := 4, unique := true }] } ∧
          Spec.post { inventory := [{ value := 1, unique := true },
                                    { value := 2, unique := true }],
                      newCodes := [{ value := 3, unique := true },
                                   { value := 4, unique := true }] }
                    { updatedInventory := [{ value := 1, unique := true },
                                           { value := 2, unique := true },
                                           { value := 3, unique := true },
                                           { value := 4, unique := true }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { updatedInventory := x.inventory ++ x.newCodes }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
