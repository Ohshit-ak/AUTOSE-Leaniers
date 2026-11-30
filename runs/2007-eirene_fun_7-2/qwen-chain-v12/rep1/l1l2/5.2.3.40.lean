import ContractForge
open ContractForge

-- 5.2.3.40: 5.2.3.40 It shall be possible for the driver to find and display stored numbers and their information. (M)

-- L0 spec

structure StoredNumber where
  number : Nat
  info   : String
  deriving DecidableEq, Repr

structure Input where
  numbers : List StoredNumber
  deriving DecidableEq, Repr

structure Output where
  number : Nat
  info   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.numbers.Nodup
  post := fun i o => 
    ∃ n ∈ i.numbers, n.number = o.number ∧ n.info = o.info

example : Spec.pre { numbers := [{ number := 1, info := "Home" },
                                  { number := 2, info := "Work" }] } ∧
          Spec.post { numbers := [{ number := 1, info := "Home" },
                                  { number := 2, info := "Work" }] }
                    { number := 1, info := "Home" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { number := x.numbers.headOption.map (fun n => n.number).get_or_else 0,
    info   := x.numbers.headOption.map (fun n => n.info).get_or_else "" }
