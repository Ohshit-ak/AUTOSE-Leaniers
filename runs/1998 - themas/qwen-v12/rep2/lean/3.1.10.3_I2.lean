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
  post := fun i o => o.ratios.length = i.thermometers.length ∧
                     ∀ ⟨id, ratio⟩ ∈ o.ratios,
                       ∃ reqs ∈ i.thermometers.find? id.thermometers.requests,
                       ratio.1 = reqs.filter (fun r => r.granted).length ∧
                       ratio.2 = reqs.filter (fun r => ¬r.granted).length

example : Spec.pre { thermometers := [{ id := 1, requests := [{ unitId := 101, granted := true },
                                                              { unitId := 102, granted := false }] },
                                       { id := 2, requests := [{ unitId := 103, granted := true },
                                                              { unitId := 104, granted := true }] }] } ∧
          Spec.post { thermometers := [{ id := 1, requests := [{ unitId := 101, granted := true },
                                                              { unitId := 102, granted := false }] },
                                        { id := 2, requests := [{ unitId := 103, granted := true },
                                                              { unitId := 104, granted := true }] }] }
                    { ratios := [{ 1, 1 }, { 2, 0 }] } := by
  unfold Spec; decide
