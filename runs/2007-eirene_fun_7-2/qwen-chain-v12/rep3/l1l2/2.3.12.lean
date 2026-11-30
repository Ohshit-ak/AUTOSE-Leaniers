import ContractForge
open ContractForge

-- 2.3.12: 2.3.12 Where fax functionality is provided, it shall be possible to interrupt the fax to make or receive a high priority voice or data call. (M) Train control applications

-- L0 spec

structure Call where
  priority : Nat
  isVoice  : Bool
  isFax    : Bool
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.length > 0
  post := fun i o => o.calls.length = i.calls.length ∧
                     (∀ c ∈ i.calls, c.isFax →
                       ∃ c' ∈ o.calls, c'.priority > c.priority ∧
                       (c'.isVoice = true ∨ c'.isVoice = false ∧ c'.isFax = false))

example : Spec.pre { calls := [{ priority := 1, isVoice := false, isFax := true },
                                { priority := 2, isVoice := true, isFax := false }] } ∧
          Spec.post { calls := [{ priority := 1, isVoice := false, isFax := true },
                                 { priority := 2, isVoice := true, isFax := false }] }
                    { calls := [{ priority := 2, isVoice := true, isFax := false },
                                { priority := 1, isVoice := false, isFax := true }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { calls := x.calls.map (fun c =>
    { priority := c.priority,
      isVoice := c.isVoice,
      isFax := c.isFax } ) }
