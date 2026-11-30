import ContractForge
open ContractForge

-- 7.2.3.10: 7.2.3.10 It shall be possible to register and deregister a functional number in the following way: Initiated by the user and transmitted to the ground: user enters functional number which is transmitted to the network. (M)

-- L0 spec

structure FunctionalNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  userAction : Bool
  functionalNumber : Option FunctionalNumber
  networkStatus : Bool
  deregister : Bool
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  functionalNumber : Option FunctionalNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userAction = true ∧ i.networkStatus = true
  post := fun i o =>
    (o.registered = true ↔ i.functionalNumber.isSome ∧ ¬i.deregister) ∧
    (o.registered = false ↔ i.functionalNumber.isNone ∨ i.deregister) ∧
    o.functionalNumber = i.functionalNumber

example : Spec.pre { userAction := true, functionalNumber := some { number := 1234 }, networkStatus := true, deregister := false } ∧
          Spec.post { userAction := true, functionalNumber := some { number := 1234 }, networkStatus := true, deregister := false }
                    { registered := true, functionalNumber := some { number := 1234 } } := by
  unfold Spec; decide

example : Spec.pre { userAction := true, functionalNumber := none, networkStatus := true, deregister := true } ∧
          Spec.post { userAction := true, functionalNumber := none, networkStatus := true, deregister := true }
                    { registered := false, functionalNumber := none } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { registered := decide (x.functionalNumber.isSome ∧ ¬x.deregister),
    functionalNumber := x.functionalNumber }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  first
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); (repeat' split) <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases hb : x.userAction <;> simp_all <;> (repeat' split) <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases hb : x.networkStatus <;> simp_all <;> (repeat' split) <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases hb : x.deregister <;> simp_all <;> (repeat' split) <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases hb0 : x.userAction <;> cases hb1 : x.networkStatus <;> cases hb2 : x.deregister <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases x <;> simp_all <;> (repeat' split) <;> (first | done | (simp_all; done) | omega | grind | decide))

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
