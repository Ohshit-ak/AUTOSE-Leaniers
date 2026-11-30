import ContractForge
open ContractForge

-- UC-administrator-logout-administrator: Logout Administrator: Logout the Administrator account on the system.

-- L0 spec

structure Session where
  cookie : String
  deriving DecidableEq, Repr

structure Input where
  logged_in : Bool
  cookie    : String
  deriving DecidableEq, Repr

structure Output where
  logged_in : Bool
  cookie    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.logged_in = true
  post := fun i o => o.logged_in = false ∧
                     (o.cookie = i.cookie → false) ∧
                     o.cookie ≠ i.cookie

example : Spec.pre { logged_in := true, cookie := "abc123" } ∧
          Spec.post { logged_in := true, cookie := "abc123" }
                    { logged_in := false, cookie := "def456" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { logged_in := false,
    cookie := if x.cookie = "" then "other" else "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
