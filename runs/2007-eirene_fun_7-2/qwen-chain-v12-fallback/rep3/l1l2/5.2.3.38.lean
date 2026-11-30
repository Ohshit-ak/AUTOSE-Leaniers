import ContractForge
open ContractForge

-- 5.2.3.38: 5.2.3.38 It shall be possible to register and deregister a stock number in one or both of the following ways: (M) automatically using information from on-board systems; automatically via a fixed interface between the locomotive/coach and the radio. Store/retrieve numbers and their details

-- L0 spec

structure StockNumber where
  number : Nat
  details : String
  deriving DecidableEq, Repr

structure Input where
  numbers : List Nat
  details  : String
  deriving DecidableEq, Repr

structure Output where
  registered : List StockNumber
  deriving DecidableEq, Repr

-- IMPL: The system uses information from on-board systems and a fixed interface
-- to register and deregister stock numbers.

def Spec : Contract Input Output where
  pre  := fun i => i.details ≠ ""
  post := fun i o => (∀ n ∈ i.numbers, ∃ s ∈ o.registered, s.number = n) ∧
                     (o.registered.length = i.numbers.length)

example : Spec.pre { numbers := [1234, 5678], details := "Details" } ∧
          Spec.post { numbers := [1234, 5678], details := "Details" }
                    { registered := [{ number := 1234, details := "Details" },
                                     { number := 5678, details := "Details" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { registered := x.numbers.map (fun n => { number := n, details := x.details }) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  first
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); (repeat' split) <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases x <;> simp_all <;> (repeat' split) <;> (first | done | (simp_all; done) | omega | grind | decide))

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
