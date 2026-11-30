import ContractForge
open ContractForge

-- 5.2.2.15: 5.2.2.15 The call shall continue until terminated by the calling driver, an authorised controller or the network. (M)

-- L0 spec

structure Call where
  duration : Nat
  terminatingDriver : Bool
  authorisedController : Bool
  networkFailure : Bool
  deriving DecidableEq, Repr

structure Input where
  duration : Nat
  terminatingDriver : Bool
  authorisedController : Bool
  networkFailure : Bool
  deriving DecidableEq, Repr

structure Output where
  terminated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.terminatingDriver ∨ i.authorisedController ∨ i.networkFailure
  post := fun i o => (o.terminated = true ↔
    (i.terminatingDriver ∨
     (i.authorisedController ∨
      i.networkFailure)))

example : Spec.pre { duration := 10, terminatingDriver := true, authorisedController := false, networkFailure := false } ∧
          Spec.post { duration := 10, terminatingDriver := true, authorisedController := false, networkFailure := false }
                    { terminated := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { terminated := decide ((x.terminatingDriver ∨
     (x.authorisedController ∨
      x.networkFailure))) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
