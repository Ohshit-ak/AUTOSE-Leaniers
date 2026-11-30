import ContractForge
open ContractForge

-- 3.1.10.3/I2: For each thermometer, the ratio of the number of requests for a heating and cooling unit that was granted to the number of requests for a heating or cooling unit that was denied.
-- compiles: False · rejects_bad_example: None · checked: False

structure Request where
  unitId : Nat
  granted : Bool
  deriving DecidableEq, Repr

structure Thermometer where
  id : Nat
  requests : List Request
  deriving DecidableEq, Repr

structure Input where
  thermometers : List Thermometer
  deriving DecidableEq, Repr

structure Output where
  ratios : List (Nat × Nat)
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.thermometers.Nodup
  post := fun i o => 
    (∀ t ∈ i.thermometers, 
      ∃ r ∈ t.requests, 
      (∃ g ∈ t.requests, g.granted = true) ∧
      (∃ d ∈ t.requests, d.granted = false) →
      o.ratios.contains (t.id, (t.requests.filter (fun r => r.granted = true).length, 
                                 t.requests.filter (fun r => r.granted = false).length)))

example : Spec.pre { thermometers := [{ id := 1, requests := [{ unitId := 100, granted := true },
                                                              { unitId := 101, granted := false }] },
                                       { id := 2, requests := [{ unitId := 102, granted := true },
                                                              { unitId := 103, granted := true },
                                                              { unitId := 104, granted := false }] }] } ∧
          Spec.post { thermometers := [{ id := 1, requests := [{ unitId := 100, granted := true },
                                                                { unitId := 101, granted := false }] },
                                        { id := 2, requests := [{ unitId := 102, granted := true },
                                                                { unitId := 103, granted := true },
                                                                { unitId := 104, granted := false }] }] }
                    { ratios := [{ 1, (1, 1) }, { 2, (2, 1) }] } := by
  unfold Spec; decide
