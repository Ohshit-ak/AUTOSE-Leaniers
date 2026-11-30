import ContractForge
open ContractForge

-- 11.4.4: 11.4.4 When operating with location dependent addressing, no manual action shall be required to update the system when a mobile moves between locations. (M)

-- L0 spec

structure Input where
  location : String
  mobile   : String
  deriving DecidableEq, Repr

structure Output where
  location : String
  mobile   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.location ≠ ""
  post := fun i o => o.location = i.location ∧ o.mobile = i.mobile

example : Spec.pre { location := "locationA", mobile := "mobile1" } ∧
          Spec.post { location := "locationA", mobile := "mobile1" }
                    { location := "locationA", mobile := "mobile1" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { location := x.location,
    mobile := x.mobile }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
