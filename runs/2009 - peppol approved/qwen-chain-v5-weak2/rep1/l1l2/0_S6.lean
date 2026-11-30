import ContractForge
open ContractForge

-- 0/S6: First of all, D2.1 will be updated and improved in the following respects:

-- L0 spec

structure Input where
  items : List String
  limit : Nat
  deriving DecidableEq, Repr

structure Output where
  modifiedItems : List String
  count : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.items.Nodup ∧ 0 < i.limit
  post := fun i o => o.count = i.items.length ∧
                     o.modifiedItems.length = min i.items.length i.limit ∧
                     ∀ it ∈ o.modifiedItems, it ∈ i.items

example : Spec.pre { items := ["a", "b", "c"], limit := 3 } ∧
          Spec.post { items := ["a", "b", "c"], limit := 3 }
                    { modifiedItems := ["a", "b", "c"], count := 3 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { modifiedItems := x.items.take (min x.items.length x.limit),
    count := x.items.length }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
