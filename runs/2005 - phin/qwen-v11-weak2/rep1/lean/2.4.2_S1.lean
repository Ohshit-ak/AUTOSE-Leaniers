import ContractForge
open ContractForge

-- 2.4.2/S1: Systems supporting OM should have the ability to produce charts, maps, and graphs that illustrate OM data, such as epi-curves and the effect of vaccination or prophylaxis on the number of new cases (demonstrating the effectiveness in containing the health event) or maps that illustrate the number of cases by zip code.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  casesByZipCode : List (String × Nat)
  vaccinations : List (String × Nat)
  deriving DecidableEq, Repr

structure Output where
  epiCurve : List (Nat × Nat)
  mapCases : List (String × Nat)
  mapVaccinations : List (String × Nat)
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.casesByZipCode.Nodup && i.vaccinations.Nodup
  post := fun i o => 
    (∀ (day cases) ∈ o.epiCurve, cases = (casesByZipCode.filter (fun (z, c) => z = day).sum)) ∧
    (∀ (zip cases) ∈ o.mapCases, cases = (casesByZipCode.filter (fun (z, c) => z = zip).map (fun (z, c) => c)).sum) ∧
    (∀ (zip vacc) ∈ o.mapVaccinations, vacc = (vaccinations.filter (fun (z, v) => z = zip).map (fun (z, v) => v)).sum)

example : Spec.pre { casesByZipCode := [("12345", 10), ("67890", 20)],
                     vaccinations := [("12345", 5), ("67890", 10)] } ∧
          Spec.post { casesByZipCode := [("12345", 10), ("67890", 20)],
                      vaccinations := [("12345", 5), ("67890", 10)] }
                    { epiCurve := [(0, 10), (1, 20)], mapCases := [("12345", 10), ("67890", 20)], mapVaccinations := [("12345", 5), ("67890", 10)] } := by
  unfold Spec; decide
