import ContractForge
open ContractForge

-- 3.1.5.1.3/S6: When a request to turn off a heating or cooling unit is received, this process shall check the queue of waiting heating and cooling requests.

-- L0 spec

structure Input where
  unitId : Nat
  heatingQueue : List Nat
  coolingQueue : List Nat
  deriving DecidableEq, Repr

structure Output where
  status : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.unitId < i.heatingQueue.length + i.coolingQueue.length
  post := fun i o => o.status = "Heating or cooling unit turned off" ↔
    (∃ id ∈ i.heatingQueue, id = i.unitId) ∨
    (∃ id ∈ i.coolingQueue, id = i.unitId)

example : Spec.pre { unitId := 3, heatingQueue := [1, 3, 5], coolingQueue := [2, 4] } ∧
          Spec.post { unitId := 3, heatingQueue := [1, 3, 5], coolingQueue := [2, 4] }
                    { status := "Heating or cooling unit turned off" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { status := if (∃ id ∈ x.heatingQueue, id = x.unitId) ∨
    (∃ id ∈ x.coolingQueue, id = x.unitId) then "Heating or cooling unit turned off" else "Not applicable" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
