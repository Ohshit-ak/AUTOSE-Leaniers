import ContractForge
open ContractForge

-- Design Constraints/S9#3: The authorized user can alter / amend the Claim if required.

-- L0 spec

structure Claim where
  id       : Nat
  amount   : Nat
  description : String
  status   : String
  amended  : Bool
  deriving DecidableEq, Repr

structure Input where
  id         : Nat
  amount     : Nat
  description : String
  status     : String
  amended    : Bool
  authorized : Bool
  deriving DecidableEq, Repr

structure Output where
  id         : Nat
  amount     : Nat
  description : String
  status     : String
  amended    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorized
  post := fun i o => o.id = i.id ∧
                     (o.amended = true ↔ i.amended = false ∨ i.amount ≠ o.amount ∨ i.description ≠ o.description ∨ i.status ≠ o.status)

example : Spec.pre { id := 1, amount := 100, description := "Test claim", status := "Pending", amended := false, authorized := true } ∧ Spec.post { id := 1, amount := 100, description := "Test claim", status := "Pending", amended := false, authorized := true } { id := 1, amount := 100, description := "Test claim", status := "Pending", amended := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { id := x.id,
    amount := x.amount,
    description := x.description,
    status := x.status,
    amended := decide (x.amended = false ∨ x.amount ≠ x.amount ∨ x.description ≠ x.description ∨ x.status ≠ x.status) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
