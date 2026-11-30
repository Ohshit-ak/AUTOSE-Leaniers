import ContractForge
open ContractForge

-- 2.14.3/I7: All Gemini subsystem packages should include as part of the software both a simulator module for inclusion in the virtual telescope (see Design constraints, below), and user interface modules for the user interface environments that the subsystem will be operating in. The interfaces required of these user interface modules are described in Section 3.3 on page 3-6.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  simulator : Bool
  userInterfaces : List String
  deriving DecidableEq, Repr

structure Output where
  simulator : Bool
  userInterfaces : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.simulator = true
  post := fun i o => o.simulator = i.simulator ∧
                     (o.userInterfaces = i.userInterfaces)

example : Spec.pre { simulator := true, userInterfaces := ["GUI", "CLI"] } ∧
          Spec.post { simulator := true, userInterfaces := ["GUI", "CLI"] }
                    { simulator := true, userInterfaces := ["GUI", "CLI"] } := by
  unfold Spec; decide
