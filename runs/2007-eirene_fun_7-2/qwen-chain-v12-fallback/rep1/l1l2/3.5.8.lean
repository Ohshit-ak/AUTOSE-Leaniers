import ContractForge
open ContractForge

-- 3.5.8: 3.5.8 Requirement 3.5.7 needs further technical specification changes before field implementation can be achieved. (I)

-- L0 spec

structure Area where
  name : String
  type : String
  capacity : Nat
  deriving DecidableEq, Repr

structure Input where
  areas : List Area
  areaName : String
  areaType : String
  areaCapacity : Nat
  deriving DecidableEq, Repr

structure Output where
  isValid : Bool
  area : Area
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.areaName ≠ "" ∧ i.areaType ≠ "" ∧ 0 < i.areaCapacity
  post := fun i o =>
    o.isValid = true ↔
    ∃ a ∈ i.areas, a.name = i.areaName ∧ a.type = i.areaType ∧ a.capacity = i.areaCapacity

example : Spec.pre { areas := [{ name := "A1", type := "broadcast", capacity := 100 },
                                { name := "A2", type := "group", capacity := 50 }],
                     areaName := "A1", areaType := "broadcast", areaCapacity := 100 } ∧
          Spec.post { areas := [{ name := "A1", type := "broadcast", capacity := 100 },
                                { name := "A2", type := "group", capacity := 50 }],
                      areaName := "A1", areaType := "broadcast", areaCapacity := 100 }
                    { isValid := true, area := { name := "A1", type := "broadcast", capacity := 100 } } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { isValid := decide (∃ a ∈ x.areas, a.name = x.areaName ∧ a.type = x.areaType ∧ a.capacity = x.areaCapacity),
    area := FILL }
    with
  { area := match decide (∃ a ∈ x.areas, a.name = x.areaName ∧ a.type = x.areaType ∧ a.capacity = x.areaCapacity) with
           | true => let a := classical.some (classical.ex_of (classical.dec_trivial _)) in a
           | false => { name := "", type := "", capacity := 0 } }
