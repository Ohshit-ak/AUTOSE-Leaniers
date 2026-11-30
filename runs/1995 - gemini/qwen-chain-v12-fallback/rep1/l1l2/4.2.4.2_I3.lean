import ContractForge
open ContractForge

-- 4.2.4.2/I3: Recovery In addition to start-up procedures, there must be well-defined recovery procedures for any subsystem that has become inoperative. Command retries must be included in the system for most common timeouts or noresponse conditions. These retries should occur automatically in the command handling to avoid unnecessary error conditions.

-- L0 spec

structure Input where
  retries : Nat
  timeout : Nat
  deriving DecidableEq, Repr

structure Output where
  retries : Nat
  timeout : Nat
  succeeded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.retries ∧ 0 < i.timeout
  post := fun i o => (o.succeeded = true ↔
    (i.retries = 0 → false) ∨
    (i.retries > 0 ∧
      (i.retries = 1 → true) ∨
      (i.retries > 1 →
        o.succeeded = false ∧
        o.retries = i.retries - 1 ∧
        o.timeout = i.timeout)))

example : Spec.pre { retries := 3, timeout := 5 } ∧
          Spec.post { retries := 3, timeout := 5 }
                    { succeeded := true, retries := 1, timeout := 5 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { retries := x.retries,
    timeout := x.timeout,
    succeeded := 
      if x.retries = 0 then false
      else 
        if x.retries = 1 then true
        else 
          false ∧ 
          x.retries - 1 = x.retries - 1 ∧ 
          x.timeout = x.timeout }
