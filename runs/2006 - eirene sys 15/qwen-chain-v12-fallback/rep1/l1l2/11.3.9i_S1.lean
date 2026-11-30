import ContractForge
open ContractForge

-- 11.3.9i/S1: In the event of a registration procedure failing owing to the functional number already being registered to another mobile, the Cab radio shall be capable of providing the user with the ability to perform automatically the forced de-registration of the previously registered mobile and the registration of this functional number to the user's mobile.

-- L0 spec

structure FunctionalNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Mobile where
  id : Nat
  functionalNumber : Option FunctionalNumber
  deriving DecidableEq, Repr

structure Input where
  cabRadioId : Nat
  functionalNumber : FunctionalNumber
  mobiles : List Mobile
  deriving DecidableEq, Repr

structure Output where
  cabRadioId : Nat
  functionalNumber : FunctionalNumber
  mobiles : List Mobile
  success : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber.number ≠ 0
  post := fun i o =>
    (o.success = true ↔
      ∃ m ∈ i.mobiles, m.functionalNumber = some i.functionalNumber ∧
      ∀ m' ∈ i.mobiles, m' ≠ m → m'.functionalNumber = none ∧
      (o.functionalNumber = i.functionalNumber ∧
       o.mobiles = i.mobiles.map (fun m => if m = m then { id := m.id, functionalNumber := none } else m)))

example : Spec.pre { cabRadioId := 1, functionalNumber := { number := 1234 }, mobiles := [{ id := 1, functionalNumber := none }, { id := 2, functionalNumber := some { number := 1234 } }] } ∧
          Spec.post { cabRadioId := 1, functionalNumber := { number := 1234 }, mobiles := [{ id := 1, functionalNumber := none }, { id := 2, functionalNumber := some { number := 1234 } }] }
                    { cabRadioId := 1, functionalNumber := { number := 1234 }, mobiles := [{ id := 1, functionalNumber := none }, { id := 2, functionalNumber := none }], success := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { cabRadioId := x.cabRadioId,
    functionalNumber := x.functionalNumber,
    mobiles := x.mobiles.map (fun m =>
      if m.functionalNumber = some x.functionalNumber ∧
         ∀ m' ∈ x.mobiles, m' ≠ m → m'.functionalNumber = none then
        { id := m.id, functionalNumber := none }
      else
        m),
    success := decide (∃ m ∈ x.mobiles, m.functionalNumber = some x.functionalNumber ∧ ∀ m' ∈ x.mobiles, m' ≠ m → m'.functionalNumber = none) }
