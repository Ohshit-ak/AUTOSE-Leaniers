import ContractForge
open ContractForge

-- 3.1.6.3/S1: This process shall recognize the values for the requested heating or cooling unit and the ON or OFF status that is being requested.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  unitId : Nat
  operation : String
  deriving DecidableEq, Repr

structure Output where
  signal : String
  status : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.operation ∈ ["heating", "cooling", "on", "off"]
  post := fun i o => (o.signal = "H" ↔ i.operation = "heating") ∧
                     (o.signal = "C" ↔ i.operation = "cooling") ∧
                     (o.status = "ON" ↔ i.operation = "on") ∧
                     (o.status = "OFF" ↔ i.operation = "off")

example : Spec.pre { unitId := 1, operation := "heating" } ∧ Spec.post { unitId := 1, operation := "heating" } { signal := "H", status := "" } := by
  unfold Spec; decide
