import ContractForge
open ContractForge

-- 3.3.1/S6: Given the requirement to be able to access the Gemini 8m Telescopes from several points, the user interface should rather be seen as a package to be callable from a large number of stations, depending on where a user is.

-- L0 spec

structure Input where
  station : String
  telescope : String
  deriving DecidableEq, Repr

structure Output where
  accessible : Bool
  telescope : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.station ≠ "" ∧ i.telescope ≠ ""
  post := fun i o => (o.accessible = true ↔
    (i.station = "Gemini 8m Telescopes" ∧ i.telescope ∈ ["Telescope A", "Telescope B", "Telescope C"]) ∨
    (i.station = "Station A" ∧ i.telescope ∈ ["Telescope A", "Telescope B", "Telescope C"]) ∨
    (i.station = "Station B" ∧ i.telescope ∈ ["Telescope A", "Telescope B", "Telescope C"]) ∨
    (i.station = "Station C" ∧ i.telescope ∈ ["Telescope A", "Telescope B", "Telescope C"])) ∧
    (o.accessible = false ↔
    (i.station = "Station A" ∧ i.telescope = "Telescope D"))

example : Spec.pre { station := "Station A", telescope := "Telescope A" } ∧
          Spec.post { station := "Station A", telescope := "Telescope A" }
                    { accessible := true, telescope := "Telescope A" } := by
  unfold Spec; decide

example : Spec.pre { station := "Station A", telescope := "Telescope D" } ∧
          Spec.post { station := "Station A", telescope := "Telescope D" }
                    { accessible := false, telescope := "Telescope D" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { accessible := decide (x.station = "Station A" ∧ x.telescope = "Telescope D"),
    telescope := x.telescope }
