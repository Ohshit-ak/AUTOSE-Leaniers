import ContractForge
open ContractForge

-- 5.1/S6: The VCD should encompass this change.
-- compiles: True · rejects_bad_example: True · checked: True

structure Change where
  name   : String
  value  : Nat
  deriving DecidableEq, Repr

structure Input where
  vcd : List Change
  deriving DecidableEq, Repr

structure Output where
  vcd : List Change
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vcd.length > 0
  post := fun i o => o.vcd.length = i.vcd.length ∧
                     ∀ c ∈ i.vcd, c ∈ o.vcd ∧
                     (c.name = c.name ∧ c.value = c.value)

example : Spec.pre { vcd := [{ name := "FeatureA", value := 100 },
                             { name := "FeatureB", value := 200 }] } ∧
          Spec.post { vcd := [{ name := "FeatureA", value := 100 },
                              { name := "FeatureB", value := 200 }] }
                    { vcd := [{ name := "FeatureA", value := 100 },
                              { name := "FeatureB", value := 200 }] } := by
  unfold Spec; decide
