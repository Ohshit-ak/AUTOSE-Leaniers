import ContractForge
open ContractForge

-- 3.4.3/S4: Changing system constants, such as arcseconds/bit for an encoder, shall not require recompiling but will be updated as part of system startup, and, for some constants, will be modifiable during operation.
-- compiles: True · rejects_bad_example: None · checked: True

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
  pre  := fun i => i.constants.all (fun c => c.name ≠ "")
  post := fun i o => o.constants = i.constants ∧
                     (∀ c ∈ o.constants, c.value = c.value) ∧
                     (∀ c ∈ o.constants, c.modifiable = c.modifiable)

example : Spec.pre { constants := [{ name := "arcseconds", value := 100, modifiable := false },
                                    { name := "bit", value := 8, modifiable := true }] } ∧
          Spec.post { constants := [{ name := "arcseconds", value := 100, modifiable := false },
                                    { name := "bit", value := 8, modifiable := true }] }
                    { constants := [{ name := "arcseconds", value := 100, modifiable := false },
                                    { name := "bit", value := 8, modifiable := true }] } := by
  unfold Spec; decide
