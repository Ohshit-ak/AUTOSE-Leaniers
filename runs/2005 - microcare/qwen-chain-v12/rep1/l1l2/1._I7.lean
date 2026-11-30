import ContractForge
open ContractForge

-- 1./I7: Additionally the provision for validity date check for the period of vouchers to be used in the program is provided. This validity date can be amended or altered at the system level ONLY by the authorized user

-- L0 spec

structure Input where
  voucher : String
  validityDate : String
  authorizedUser : String
  deriving DecidableEq, Repr

structure Output where
  voucher : String
  validityDate : String
  modifiedBy : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorizedUser ≠ ""
  post := fun i o =>
    o.voucher = i.voucher ∧
    o.validityDate = i.validityDate ∧
    o.modifiedBy = i.authorizedUser

example : Spec.pre { voucher := "V123", validityDate := "2023-10-31", authorizedUser := "admin" } ∧
          Spec.post { voucher := "V123", validityDate := "2023-10-31", authorizedUser := "admin" }
                    { voucher := "V123", validityDate := "2023-10-31", modifiedBy := "admin" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { voucher := x.voucher,
    validityDate := x.validityDate,
    modifiedBy := x.authorizedUser }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
