import ContractForge
open ContractForge

-- 3.1.2.1/S1: Detector data must be acquired and stored in the most effective way technology will allow; effectiveness should be evaluated in terms of cost, space requirements, longevity, and speed.

-- L0 spec

structure DetectorData where
  data : List String
  deriving DecidableEq, Repr

structure Input where
  cost     : Nat
  space    : Nat
  longevity : Nat
  speed    : Nat
  data     : List String
  deriving DecidableEq, Repr

structure Output where
  storedData : List String
  cost       : Nat
  space      : Nat
  longevity  : Nat
  speed      : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.storedData = i.data.filter (fun d => i.cost ≠ 0 ∧ i.space ≠ 0 ∧ i.longevity ≠ 0 ∧ i.speed ≠ 0) ∧
                     o.cost = i.cost ∧
                     o.space = i.space ∧
                     o.longevity = i.longevity ∧
                     o.speed = i.speed

example : Spec.pre { cost := 0, space := 50, longevity := 10, speed := 100000, data := ["data1", "data2"] } ∧ Spec.post { cost := 0, space := 50, longevity := 10, speed := 100000, data := ["data1", "data2"] } { storedData := [], cost := 0, space := 50, longevity := 10, speed := 100000 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { storedData := x.data.filter (fun d => x.cost ≠ 0 ∧ x.space ≠ 0 ∧ x.longevity ≠ 0 ∧ x.speed ≠ 0),
    cost := x.cost,
    space := x.space,
    longevity := x.longevity,
    speed := x.speed }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
