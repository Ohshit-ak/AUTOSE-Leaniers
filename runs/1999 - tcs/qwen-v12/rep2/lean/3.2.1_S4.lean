import ContractForge
open ContractForge

-- 3.2.1/S4: The TCS shall be capable of storing a minimum of 500 mission plans under unique names to allow for later retrieval. [SSS058] The TCS mission planning function shall provide a graphical user interface that gives the operator the ability to define waypoints on a map based display using a pointing device with full keyset redundancy. [SSS059] The TCS shall provide the capability to compute the range and bearing between two geographic positions on the map display. [SSS561].
-- compiles: False · rejects_bad_example: None · checked: False

structure MissionPlan where
  name   : String
  range  : Nat
  bearing: Nat
  deriving DecidableEq, Repr

structure Input where
  plans : List MissionPlan
  name  : String
  range : Nat
  bearing : Nat
  deriving DecidableEq, Repr

structure Output where
  plans : List MissionPlan
  name  : String
  range : Nat
  bearing : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.plans.length ≥ 500
  post := fun i o => o.plans.length = i.plans.length ∧
                     (o.name = i.name ∧ o.range = i.range ∧ o.bearing = i.bearing →
                      ∃ p ∈ i.plans, p.name = o.name ∧ p.range = o.range ∧ p.bearing = o.bearing) ∧
                     (∀ p ∈ o.plans, ∃ p' ∈ i.plans, p = p') ∧
                     o.range ≥ 0 ∧ o.bearing ≥ 0

example : Spec.pre { plans := [MissionPlan.name "p1" range 100 bearing 20, MissionPlan.name "p2" range 200 bearing 30] ++ List.repeat (MissionPlan.name "p3" range 300 bearing 40) 498, name := "p3", range := 300, bearing := 40 } ∧
          Spec.post { plans := [MissionPlan.name "p1" range 100 bearing 20, MissionPlan.name "p2" range 200 bearing 30] ++ List.repeat (MissionPlan.name "p3" range 300 bearing 40) 498, name := "p3", range := 300, bearing := 40 } { plans := [MissionPlan.name "p3" range 300 bearing 40], name := "p3", range := 300, bearing := 40 } := by
  unfold Spec; decide
