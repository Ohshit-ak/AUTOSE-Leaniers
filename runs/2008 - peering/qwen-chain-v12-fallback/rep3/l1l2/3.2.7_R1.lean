import ContractForge
open ContractForge

-- 3.2.7/R1: Malicious requests are detected and rejected.

-- L0 spec

structure Request where
  ip        : String
  userAgent : String
  deriving DecidableEq, Repr

structure Input where
  ip        : String
  userAgent : String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.ip ≠ "" ∧ i.userAgent ≠ ""
  post := fun i o => (o.accepted = false ↔
    (i.ip = "192.168.1.1" ∨ i.userAgent.contains "malicious")) ∧
    (o.accepted = true → (i.ip ≠ "192.168.1.1" ∧ ¬(i.userAgent.contains "malicious")))

example : Spec.pre { ip := "192.168.1.1", userAgent := "maliciousUserAgent" } ∧
          Spec.post { ip := "192.168.1.1", userAgent := "maliciousUserAgent" }
                    { accepted := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide (¬ ((x.ip = "192.168.1.1" ∨ x.userAgent.contains "malicious"))) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
