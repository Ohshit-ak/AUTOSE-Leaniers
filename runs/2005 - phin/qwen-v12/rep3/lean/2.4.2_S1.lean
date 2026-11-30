import ContractForge
open ContractForge

-- 2.4.2/S1: Systems supporting OM should have the ability to produce charts, maps, and graphs that illustrate OM data, such as epi-curves and the effect of vaccination or prophylaxis on the number of new cases (demonstrating the effectiveness in containing the health event) or maps that illustrate the number of cases by zip code.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  dataPoints : List (String × Nat)
  zipCodes   : List String
  deriving DecidableEq, Repr

structure Output where
  charts     : List (String × List Nat)
  maps       : List (String × Nat)
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dataPoints.Nodup && i.zipCodes.Nodup
  post := fun i o => 
    (∀ (title, data) ∈ o.charts, 
     ∃ (title', data') ∈ i.dataPoints, 
     title = title' ∧ data = data') ∧
    (∀ (zip, cases) ∈ o.maps, 
     ∃ zip' ∈ i.zipCodes, 
     zip = zip' ∧ cases = (List.count (fun (s, _) => s = zip') i.dataPoints).get 1 0) ∧
    o.charts.length ≤ 5 ∧
    o.maps.length ≤ 10

example : Spec.pre { dataPoints := [("epi-curve", 10), ("vaccination", 5)], zipCodes := ["12345", "67890"] } ∧
          Spec.post { dataPoints := [("epi-curve", 10), ("vaccination", 5)], zipCodes := ["12345", "67890"] }
                    { charts := [("epi-curve", [10]), ("vaccination", [5])], maps := [("12345", 2), ("67890", 3)] } := by
  unfold Spec; decide
