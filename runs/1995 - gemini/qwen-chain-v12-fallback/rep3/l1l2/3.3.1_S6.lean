import ContractForge
open ContractForge

-- 3.3.1/S6: Given the requirement to be able to access the Gemini 8m Telescopes from several points, the user interface should rather be seen as a package to be callable from a large number of stations, depending on where a user is.

-- L0 spec

structure Input where
  station : String
  deriving DecidableEq, Repr

structure Output where
  accessible : Bool
  telescope : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.accessible = true ↔
    (i.station = "Station A" → o.telescope = "Telescope 1") ∧
    (i.station = "Station B" → o.telescope = "Telescope 2") ∧
    (i.station = "Station C" → o.telescope = "Telescope 3") ∧
    (i.station = "Station D" → o.telescope = "Telescope 4") ∧
    (i.station = "Station E" → o.telescope = "Telescope 5") ∧
    (i.station = "Station F" → o.telescope = "Telescope 6")

example : Spec.pre { station := "Station A" } ∧
          Spec.post { station := "Station A" }
                    { accessible := true, telescope := "Telescope 1" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accessible := true, telescope := if x.station = "Station A" then "Telescope 1"
                                     else if x.station = "Station B" then "Telescope 2"
                                     else if x.station = "Station C" then "Telescope 3"
                                     else if x.station = "Station D" then "Telescope 4"
                                     else if x.station = "Station E" then "Telescope 5"
                                     else if x.station = "Station F" then "Telescope 6"
                                     else "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
