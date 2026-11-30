import ContractForge
open ContractForge

-- 2.4.2/S1: Systems supporting OM should have the ability to produce charts, maps, and graphs that illustrate OM data, such as epi-curves and the effect of vaccination or prophylaxis on the number of new cases (demonstrating the effectiveness in containing the health event) or maps that illustrate the number of cases by zip code.
-- compiles: False · rejects_bad_example: None · checked: False

structure Location where
  zipCode : String
  cases   : Nat
  deriving DecidableEq, Repr

structure Input where
  epiCurves : List Nat
  vaccinations : List Nat
  prophylaxis : List Nat
  locations : List Location
  deriving DecidableEq, Repr

structure Output where
  charts   : List Nat
  maps     : List Location
  graphs   : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.epiCurves.Nodup ∧ i.vaccinations.Nodup ∧ i.prophylaxis.Nodup
  post := fun i o => 
    (o.charts.length = i.epiCurves.length ∧
     ∀ c ∈ o.charts, c = i.epiCurves.filter (fun x => x ≠ 0).sum) ∧
    (o.maps.length = i.locations.length ∧
     ∀ l ∈ o.maps, l.zipCode = l.zipCode ∧ l.cases = l.cases) ∧
    (o.graphs.length = i.vaccinations.length + i.prophylaxis.length ∧
     ∀ g ∈ o.graphs, g = if g < i.vaccinations.length then i.vaccinations.[g] else i.prophylaxis.[g - i.vaccinations.length])

example : Spec.pre { epiCurves := [10, 20, 30], vaccinations := [5, 10], prophylaxis := [3, 7], locations := [{ zipCode := "12345", cases := 10 }] } ∧
          Spec.post { epiCurves := [10, 20, 30], vaccinations := [5, 10], prophylaxis := [3, 7], locations := [{ zipCode := "12345", cases := 10 }] }
                    { charts := [60, 30, 10], maps := [{ zipCode := "12345", cases := 10 }], graphs := [5, 10, 3, 7] } := by
  unfold Spec; decide
