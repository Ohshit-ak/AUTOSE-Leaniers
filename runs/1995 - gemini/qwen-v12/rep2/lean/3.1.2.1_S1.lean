import ContractForge
open ContractForge

-- 3.1.2.1/S1: Detector data must be acquired and stored in the most effective way technology will allow; effectiveness should be evaluated in terms of cost, space requirements, longevity, and speed.
-- compiles: True · rejects_bad_example: True · checked: True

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
