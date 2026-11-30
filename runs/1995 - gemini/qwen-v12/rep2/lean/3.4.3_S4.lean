import ContractForge
open ContractForge

-- 3.4.3/S4: Changing system constants, such as arcseconds/bit for an encoder, shall not require recompiling but will be updated as part of system startup, and, for some constants, will be modifiable during operation.
-- compiles: True · rejects_bad_example: None · checked: False

structure SystemConstant where
  name   : String
  value  : Nat
  modifiable : Bool
  deriving DecidableEq, Repr

structure Input where
  constants : List SystemConstant
  deriving DecidableEq, Repr

structure Output where
  constants : List SystemConstant
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.constants.Nodup ∧
                     (∀ c ∈ o.constants, c.name = c.name ∧
                      (c.value = c.value ∨
                       (∃ c' ∈ i.constants, c'.name = c.name ∧ c'.modifiable = true ∧ c'.value ≠ c.value)) ∧
                      c.modifiable = c.modifiable) ∧
                     (o.constants.length = i.constants.length)

example : Spec.pre { constants := [{ name := "arcseconds", value := 100, modifiable := true },
                                    { name := "bit", value := 8, modifiable := false }] } ∧
          Spec.post { constants := [{ name := "arcseconds", value := 150, modifiable := true },
                                    { name := "bit", value := 8, modifiable := false }] }
                    { constants := [{ name := "arcseconds", value := 150, modifiable := true },
                                    { name := "bit", value := 8, modifiable := false }] } := by
  unfold Spec; decide
