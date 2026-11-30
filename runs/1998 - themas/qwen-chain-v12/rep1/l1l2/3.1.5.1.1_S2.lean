import ContractForge
open ContractForge

-- 3.1.5.1.1/S2: The THEMAS system shall limit the number of heating or cooling units t hat may be running simultaneously.

-- L0 spec

structure Input where
  runningUnits : List Nat
  maxUnits     : Nat
  deriving DecidableEq, Repr

structure Output where
  runningUnits : List Nat
  deriving DecidableEq, Repr

-- An item is wanted if it is not already running and the running units do not exceed the max units
def Wanted (i : Input) (unit : Nat) : Bool :=
  i.runningUnits.contains unit →
  i.runningUnits.length + 1 ≤ i.maxUnits

def Spec : Contract Input Output where
  pre  := fun i => i.runningUnits.Nodup ∧ 0 < i.maxUnits
  post := fun i o => (o.runningUnits.length ≤ i.maxUnits ∧
                      ∀ unit ∈ o.runningUnits, Wanted i unit) ∧
                     (o.runningUnits.length < i.runningUnits.length →
                      o.runningUnits = i.runningUnits.filter (Wanted i))

example : Spec.pre { runningUnits := [1, 2, 3], maxUnits := 5 } ∧
          Spec.post { runningUnits := [1, 2, 3], maxUnits := 5 }
                    { runningUnits := [1, 2, 3] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { runningUnits := (x.runningUnits.filter (fun unit => Wanted x unit)).take x.maxUnits }
