import ContractForge
open ContractForge

-- 5.2.2.15: 5.2.2.15 The call shall continue until terminated by the calling driver, an authorised controller or the network. (M)
-- compiles: True · rejects_bad_example: None · checked: True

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
