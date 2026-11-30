import ContractForge
open ContractForge

-- 3.2.2.2.1/S2: Enter your name : ", an Edit Box that can contain 20 characters and a pushbutton with the label "OK".

-- L0 spec

structure Input where
  name : String
  hasStatistics : Bool
  deriving DecidableEq, Repr

structure Output where
  name : String
  statistics : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name.length ≤ 20
  post := fun i o => (o.name = i.name ∧ o.statistics = "" ↔ i.hasStatistics = false)

example : Spec.pre { name := "Alice", hasStatistics := false } ∧
          Spec.post { name := "Alice", hasStatistics := false }
                    { name := "Alice", statistics := "" } := by
  unfold Spec; decide

example : Spec.pre { name := "Alice", hasStatistics := true } ∧
          Spec.post { name := "Alice", hasStatistics := true }
                    { name := "Alice", statistics := "Total Score: 100" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { name := x.name, statistics := if x.hasStatistics then "" else "" }
