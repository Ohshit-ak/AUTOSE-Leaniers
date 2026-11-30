import ContractForge
open ContractForge

-- 1.4/S3: Expandable with unique codes, the owners can purchase to expand the inventory.

-- L0 spec

structure ItemCode where
  code : String
  unique : Bool
  deriving DecidableEq, Repr

structure Input where
  inventory : List ItemCode
  purchase  : ItemCode
  deriving DecidableEq, Repr

structure Output where
  expanded : Bool
  newCode  : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.purchase.unique
  post := fun i o => (o.expanded = true ↔
    ∃ c ∈ i.inventory, c.code = i.purchase.code) ∧
    (o.expanded = false → o.newCode = none)

example : Spec.pre { inventory := [{ code := "A1", unique := true },
                                    { code := "A2", unique := false }],
                     purchase := { code := "A1", unique := true } } ∧
          Spec.post { inventory := [{ code := "A1", unique := true },
                                    { code := "A2", unique := false }],
                      purchase := { code := "A1", unique := true } }
                    { expanded := true, newCode := none } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { expanded := decide (∃ c ∈ x.inventory, c.code = x.purchase.code),
    newCode := match decide (∃ c ∈ x.inventory, c.code = x.purchase.code) with
      | true => some (x.purchase.code)
      | false => none }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
