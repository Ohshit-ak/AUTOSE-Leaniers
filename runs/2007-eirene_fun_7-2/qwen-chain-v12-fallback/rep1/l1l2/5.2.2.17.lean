import ContractForge
open ContractForge

-- 5.2.2.17: 5.2.2.17 If the system is not able to connect the call, an audible and visual indication shall be provided to the driver. (M) Send Railway emergency call

-- L0 spec

structure CallRequest where
  radioId : Nat
  emergency : Bool
  deriving DecidableEq, Repr

structure Input where
  connected : Bool
  indications : List (Bool × Bool) -- (audible, visual)
  deriving DecidableEq, Repr

structure Output where
  connected : Bool
  indications : List (Bool × Bool)
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.connected = false
  post := fun i o => (o.connected = false ↔ i.connected = false) ∧
                     (o.indications.length = i.indications.length ∧
                      ∀ j ∈ o.indications, j.1 = true ∨ j.2 = true)

example : Spec.pre { connected := false, indications := [(true, false), (false, true)] } ∧
          Spec.post { connected := false, indications := [(true, false), (false, true)] }
                    { connected := false, indications := [(true, true), (true, true)] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { connected := decide (¬ (x.connected = false)),
    indications := x.indications.filter (fun j => decide (j.1 = true ∨ j.2 = true)) }
