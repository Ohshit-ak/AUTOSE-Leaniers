import ContractForge
open ContractForge

-- 2.14.4/I3: .Gemini subsystem should be as self-contained and autonomous as possible, thereby decreasing the functional width of the interface to the rest of the Gemini system.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  data : String
  state : String
  deriving DecidableEq, Repr

structure Output where
  result : String
  state  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.state = i.state) ∧
                     (o.result = i.data) ∧
                     (o.state = i.state) -- The output state should not change unless explicitly modified

example : Spec.pre { data := "test", state := "initial" } ∧
          Spec.post { data := "test", state := "initial" }
                    { result := "test", state := "initial" } := by
  unfold Spec; decide
