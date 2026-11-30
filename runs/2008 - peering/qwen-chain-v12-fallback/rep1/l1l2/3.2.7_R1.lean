import ContractForge
open ContractForge

-- 3.2.7/R1: Malicious requests are detected and rejected.

-- L0 spec

structure Request where
  ip       : String
  user     : String
  timestamp: String
  deriving DecidableEq, Repr

structure Input where
  requests : List Request
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.requests.length > 0
  post := fun i o => (o.accepted = false ↔
    ∃ r ∈ i.requests, r.ip = "malicious.ip" ∨ r.user = "malicious.user")

example : Spec.pre { requests := [{ ip := "good.ip", user := "good.user", timestamp := "2023-10-01" },
                                   { ip := "malicious.ip", user := "malicious.user", timestamp := "2023-10-02" }] } ∧
          Spec.post { requests := [{ ip := "good.ip", user := "good.user", timestamp := "2023-10-01" },
                                    { ip := "malicious.ip", user := "malicious.user", timestamp := "2023-10-02" }] }
                    { accepted := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide (¬ (∃ r ∈ x.requests, r.ip = "malicious.ip" ∨ r.user = "malicious.user")) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
