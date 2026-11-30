import ContractForge
open ContractForge

-- 5.2.3.38: 5.2.3.38 It shall be possible to register and deregister a stock number in one or both of the following ways: (M) automatically using information from on-board systems; automatically via a fixed interface between the locomotive/coach and the radio. Store/retrieve numbers and their details

-- L0 spec

structure StockNumber where
  number : Nat
  details : String
  deriving DecidableEq, Repr

structure Item where
  number : Nat
  details : String
  deriving DecidableEq, Repr

structure Input where
  number     : Nat
  details    : String
  registrationMethod : String
  items      : List Item
  deriving DecidableEq, Repr

structure Output where
  number     : Nat
  details    : String
  registered : Bool
  deriving DecidableEq, Repr

-- IMPL: Automatic registration using on-board systems or fixed interface

def Spec : Contract Input Output where
  pre  := fun i => i.registrationMethod ∈ ["on-board systems", "fixed interface"]
  post := fun i o => (o.registered = true ↔
    (i.registrationMethod = "on-board systems" ∧
     ∃ n ∈ i.items, n.number = i.number) ∨
    (i.registrationMethod = "fixed interface" ∧
     ∃ n ∈ i.items, n.number = i.number)) ∧
    (o.registered = true → o.number = i.number) ∧
    (o.registered = true → o.details = i.details)

example : Spec.pre { number := 5, details := "Details", registrationMethod := "on-board systems", items := [{ number := 5, details := "Details" }] } ∧
          Spec.post { number := 5, details := "Details", registrationMethod := "on-board systems", items := [{ number := 5, details := "Details" }] }
                    { number := 5, details := "Details", registered := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { number := x.number,
    details := x.details,
    registered := decide ((x.registrationMethod = "on-board systems" ∧
     ∃ n ∈ x.items, n.number = x.number) ∨
    (x.registrationMethod = "fixed interface" ∧
     ∃ n ∈ x.items, n.number = x.number)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
