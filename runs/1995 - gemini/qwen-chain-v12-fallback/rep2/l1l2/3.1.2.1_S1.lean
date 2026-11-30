import ContractForge
open ContractForge

-- 3.1.2.1/S1: Detector data must be acquired and stored in the most effective way technology will allow; effectiveness should be evaluated in terms of cost, space requirements, longevity, and speed.

-- L0 spec

structure DetectorData where
  data : String
  cost  : Nat
  space : Nat
  longevity : Nat
  speed : Nat
  deriving DecidableEq, Repr

structure Input where
  data : String
  cost  : Nat
  space : Nat
  longevity : Nat
  speed : Nat
  deriving DecidableEq, Repr

structure Output where
  data : String
  cost  : Nat
  space : Nat
  longevity : Nat
  speed : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.data = i.data ∧
                     (o.cost = i.cost ↔ i.cost = 0) ∧
                     (o.space = i.space ↔ i.space = 0) ∧
                     (o.longevity = i.longevity ↔ i.longevity = 0) ∧
                     (o.speed = i.speed ↔ i.speed = 0) ∧
                     (o.cost ≠ 0 → o.cost < i.cost) ∧
                     (o.space ≠ 0 → o.space < i.space) ∧
                     (o.longevity ≠ 0 → o.longevity > i.longevity) ∧
                     (o.speed ≠ 0 → o.speed > i.speed)

example : Spec.pre { data := "data123", cost := 100, space := 50, longevity := 1000, speed := 1000 } ∧
          Spec.post { data := "data123", cost := 100, space := 50, longevity := 1000, speed := 1000 }
                    { data := "data123", cost := 99, space := 49, longevity := 1001, speed := 1001 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { data := x.data,
    cost := if x.cost = 0 then x.cost else x.cost - 1,
    space := if x.space = 0 then x.space else x.space - 1,
    longevity := if x.longevity = 0 then x.longevity else x.longevity + 1,
    speed := if x.speed = 0 then x.speed else x.speed + 1 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
