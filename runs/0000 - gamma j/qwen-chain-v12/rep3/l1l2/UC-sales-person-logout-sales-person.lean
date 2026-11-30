import ContractForge
open ContractForge

-- UC-sales-person-logout-sales-person: Logout Sales Person: Logout the Sales Person account on the system.

-- L0 spec

structure Session where
  salesPerson : Bool
  deriving DecidableEq, Repr

structure Input where
  loggedIn  : Bool
  cookie    : String
  salesPerson : Bool
  deriving DecidableEq, Repr

structure Output where
  loggedOut : Bool
  cookie    : String
  salesPerson : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.loggedIn = true ∧ i.salesPerson = true
  post := fun i o => o.loggedOut = true ∧ o.salesPerson = i.salesPerson ∧ o.cookie = i.cookie

example : Spec.pre { loggedIn := true, cookie := "abc123", salesPerson := true } ∧
          Spec.post { loggedIn := true, cookie := "abc123", salesPerson := true }
                    { loggedOut := true, cookie := "abc123", salesPerson := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { loggedOut := true,
    cookie := x.cookie,
    salesPerson := x.salesPerson }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
