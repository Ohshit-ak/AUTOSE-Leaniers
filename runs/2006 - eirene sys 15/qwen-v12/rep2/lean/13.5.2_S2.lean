import ContractForge
open ContractForge

-- 13.5.2/S2: The application must be able to deduce that a confirmation is necessary from the call priority, as all calls of 'Railway emergency' priority must be confirmed.
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  priority : Nat
  type     : String
  deriving DecidableEq, Repr

structure Input where
  call : Call
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.call.type = "Railway emergency"
  post := fun i o => o.confirmed = true

example : Spec.pre { call := { priority := 1, type := "Railway emergency" } } ∧
          Spec.post { call := { priority := 1, type := "Railway emergency" } }
                    { confirmed := true } := by
  unfold Spec; decide
