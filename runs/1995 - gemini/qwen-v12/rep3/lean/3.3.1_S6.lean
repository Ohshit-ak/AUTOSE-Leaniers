import ContractForge
open ContractForge

-- 3.3.1/S6: Given the requirement to be able to access the Gemini 8m Telescopes from several points, the user interface should rather be seen as a package to be callable from a large number of stations, depending on where a user is.
-- compiles: True · rejects_bad_example: True · checked: True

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
