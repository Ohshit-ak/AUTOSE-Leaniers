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
  pre  := fun i => i.station ≠ ""
  post := fun i o => (o.accessible = true ↔
    i.station = "Gemini 8m Telescopes" ∨
    i.station = "Station 1" ∨
    i.station = "Station 2" ∨
    i.station = "Station 3")

example : Spec.pre { station := "Gemini 8m Telescopes" } ∧
          Spec.post { station := "Gemini 8m Telescopes" }
                    { accessible := true, telescope := "Gemini 8m Telescopes" } := by
  unfold Spec; decide
