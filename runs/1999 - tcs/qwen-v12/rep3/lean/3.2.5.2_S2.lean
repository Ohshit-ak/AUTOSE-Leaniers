import ContractForge
open ContractForge

-- 3.2.5.2/S2: Processing will include formatting, storing, routing, and display.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  data : String
  format : String
  routing : String
  deriving DecidableEq, Repr

structure Output where
  stored : String
  displayed : String
  routed : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ "" ∧ i.format ≠ "" ∧ i.routing ≠ ""
  post := fun i o => o.stored = i.data ∧
                     o.displayed = i.data ++ " (" ++ i.format ++ ")" ∧
                     o.routed = i.routing

example : Spec.pre { data := "example", format := "txt", routing := "to server" } ∧
          Spec.post { data := "example", format := "txt", routing := "to server" }
                    { stored := "example", displayed := "example (txt)", routed := "to server" } := by
  unfold Spec; decide
