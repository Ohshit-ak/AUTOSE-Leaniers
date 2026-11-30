import ContractForge
open ContractForge

-- 3.2.5.2/S2: Processing will include formatting, storing, routing, and display.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  data : String
  format : String
  deriving DecidableEq, Repr

structure Output where
  formatted : String
  stored : Bool
  routed : Bool
  displayed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.format ≠ ""
  post := fun i o => 
    (o.formatted = i.data) ∧
    (o.stored = true ↔ i.format = "store") ∧
    (o.routed = true ↔ i.format = "route") ∧
    (o.displayed = true ↔ i.format = "display")

example : Spec.pre { data := "example data", format := "display" } ∧
          Spec.post { data := "example data", format := "display" }
                    { formatted := "example data", stored := false, routed := false, displayed := true } := by
  unfold Spec; decide
