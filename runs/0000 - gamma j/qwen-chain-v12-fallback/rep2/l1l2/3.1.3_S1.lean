import ContractForge
open ContractForge

-- 3.1.3/S1: Customers will be able to create accounts to store their customer profiles, configure contact information, view their purchase history, and confirm orders.

-- L0 spec

structure Account where
  username : String
  email    : String
  history  : List String
  confirmed : Bool
  deriving DecidableEq, Repr

structure Input where
  username  : String
  email     : String
  history   : List String
  confirmed : Bool
  deriving DecidableEq, Repr

structure Output where
  username  : String
  email     : String
  history   : List String
  confirmed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.email ≠ "" ∧ i.history.Nodup
  post := fun i o => (o.username = i.username) ∧
                     (o.email = i.email) ∧
                     (o.history = i.history) ∧
                     (o.confirmed = i.confirmed)

example : Spec.pre { username := "john", email := "john@example.com", history := ["order1"], confirmed := false } ∧
          Spec.post { username := "john", email := "john@example.com", history := ["order1"], confirmed := false }
                    { username := "john", email := "john@example.com", history := ["order1"], confirmed := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { username := x.username,
    email := x.email,
    history := x.history,
    confirmed := x.confirmed }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
