import ContractForge
open ContractForge

-- 3.2.1/S4: The TCS shall be capable of storing a minimum of 500 mission plans under unique names to allow for later retrieval. [SSS058] The TCS mission planning function shall provide a graphical user interface that gives the operator the ability to define waypoints on a map based display using a pointing device with full keyset redundancy. [SSS059] The TCS shall provide the capability to compute the range and bearing between two geographic positions on the map display. [SSS561].

-- L0 spec

structure MissionPlan where
  name   : String
  content : String
  deriving DecidableEq, Repr

structure Input where
  plans : List MissionPlan
  deriving DecidableEq, Repr

structure Output where
  plans : List MissionPlan
  deriving DecidableEq, Repr

-- A mission plan is unique if its name is not empty and not already in the list
def IsUnique (i : Input) (mp : MissionPlan) : Bool :=
  mp.name ≠ "" ∧ ¬ i.plans.any (fun p => p.name = mp.name)

-- A mission plan is valid if its name is not empty and its content is non-empty
def IsValid (mp : MissionPlan) : Bool :=
  mp.name ≠ "" ∧ mp.content ≠ ""

def Spec : Contract Input Output where
  pre  := fun i => i.plans.length < 500
  post := fun i o => o.plans.length = i.plans.length + 1 ∧
                     o.plans.all (fun mp => IsUnique i mp) ∧
                     o.plans.all (fun mp => IsValid mp)

example : Spec.pre { plans := [] } ∧
          Spec.post { plans := [] } { plans := [{ name := "Plan1", content := "Content1" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { plans := x.plans.filter (fun mp => IsUnique x mp) ++ [{ name := "Plan1", content := "Content1" }] }
