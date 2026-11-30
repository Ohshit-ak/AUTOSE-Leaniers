import ContractForge
open ContractForge

-- 3.1.6.3/S5: In order to provide an operational history and statistical reports, this process shall generate an event each time a change is made to the status of a heating or cooling unit.

-- L0 spec

structure StatusChange where
  unitId : Nat
  status : String
  timestamp : Nat
  deriving DecidableEq, Repr

structure Input where
  units : List StatusChange
  deriving DecidableEq, Repr

structure Output where
  events : List StatusChange
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.units.length > 0
  post := fun i o => o.events.length = i.units.length ∧
                     (∀ j ∈ i.units, ∃ e ∈ o.events, e.unitId = j.unitId ∧ e.status = j.status ∧ e.timestamp = j.timestamp) ∧
                     (∀ e ∈ o.events, ∃ j ∈ i.units, e.unitId = j.unitId ∧ e.status = j.status ∧ e.timestamp = j.timestamp)

example : Spec.pre { units := [{ unitId := 1, status := "on", timestamp := 100 },
                                { unitId := 2, status := "off", timestamp := 200 }] } ∧
          Spec.post { units := [{ unitId := 1, status := "on", timestamp := 100 },
                                 { unitId := 2, status := "off", timestamp := 200 }] }
                    { events := [{ unitId := 1, status := "on", timestamp := 100 },
                                 { unitId := 2, status := "off", timestamp := 200 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { events := x.units.filter (fun e => decide (∃ j ∈ x.units, e.unitId = j.unitId ∧ e.status = j.status ∧ e.timestamp = j.timestamp)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  first
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); (repeat' split) <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases x <;> simp_all <;> (repeat' split) <;> (first | done | (simp_all; done) | omega | grind | decide))

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
