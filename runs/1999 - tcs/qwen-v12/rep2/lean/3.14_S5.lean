import ContractForge
open ContractForge

-- 3.14/S5: The TCS system shall provide, for the operator and maintainer, an embedded or add-on interactive training courseware with self-paced instruction, duplicating UAV flight performance characteristics, capabilities, and limitations. [SSS492] The OUTRIDER TCS system shall be compatible with the U.S.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  operator : Bool
  maintainer : Bool
  deriving DecidableEq, Repr

structure Output where
  courseware : String
  self_paced : Bool
  capabilities : String
  limitations : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.operator ∨ i.maintainer
  post := fun i o =>
    o.self_paced = true ∧
    o.capabilities = "UAV flight performance characteristics" ∧
    o.limitations = "UAV flight performance limitations" ∧
    o.courseware ≠ ""

example : Spec.pre { operator := true, maintainer := false } ∧
          Spec.post { operator := true, maintainer := false }
                    { courseware := "Interactive Training Module", self_paced := true, capabilities := "UAV flight performance characteristics", limitations := "UAV flight performance limitations" } := by
  unfold Spec; decide
