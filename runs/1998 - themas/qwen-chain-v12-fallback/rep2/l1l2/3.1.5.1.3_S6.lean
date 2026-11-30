import ContractForge
open ContractForge

-- 3.1.5.1.3/S6: When a request to turn off a heating or cooling unit is received, this process shall check the queue of waiting heating and cooling requests.

-- L0 spec

structure Input where
  unitId : Nat
  queue  : List Nat
  deriving DecidableEq, Repr

structure Output where
  unitId : Nat
  status : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.unitId ∈ i.queue
  post := fun i o => o.unitId = i.unitId ∧
                     (o.status = "Off" ↔ i.queue.contains i.unitId)

example : Spec.pre { unitId := 3, queue := [1, 3, 5] } ∧
          Spec.post { unitId := 3, queue := [1, 3, 5] }
                    { unitId := 3, status := "Off" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { unitId := x.unitId,
    status := if x.queue.contains x.unitId then "Off" else "On" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
