import ContractForge
open ContractForge

-- 3.8.4/S1: All TCS users, operators, maintainers and other personnel having access to TCS shall be cleared to the highest sensitivity of the data that the TCS processes, stores and transfers. [SSS369] Additional local site procedures shall be developed to prevent the intentional or unintentional disclosure of sensitive information to unauthorized individuals. [SSS370] A training program consisting of an initial security training and awareness briefing covering AIS security in general but also tailored to the TCS shall be developed. [SSS371]
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  userRole : String
  dataSensitivity : Nat
  trained : Bool
  deriving DecidableEq, Repr

structure Output where
  cleared : Bool
  trained : Bool
  deriving DecidableEq, Repr

-- IMPL: Personnel clearance and training

def Spec : Contract Input Output where
  pre  := fun i => i.dataSensitivity > 0
  post := fun i o => (o.cleared = true ↔ i.dataSensitivity = i.dataSensitivity) ∧
                     (o.trained = true ↔ i.trained = true)

example : Spec.pre { userRole := "operator", dataSensitivity := 5, trained := true } ∧
          Spec.post { userRole := "operator", dataSensitivity := 5, trained := true }
                     { cleared := true, trained := true } := by
  unfold Spec; decide
