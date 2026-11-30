import ContractForge
open ContractForge

-- 3.11.4/I3: TPM denotes Total Preventative Maintenance

-- L0 spec

structure Input where
  TPM : Nat
  failures : Nat
  deriving DecidableEq, Repr

structure Output where
  TPM : Nat
  failures : Nat
  uptime : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.TPM
  post := fun i o => o.TPM = i.TPM ∧
                     o.failures = i.failures ∧
                     o.uptime = i.TPM - i.failures

example : Spec.pre { TPM := 100, failures := 20 } ∧
          Spec.post { TPM := 100, failures := 20 }
                    { TPM := 100, failures := 20, uptime := 80 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { TPM := x.TPM,
    failures := x.failures,
    uptime := x.TPM - x.failures }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
