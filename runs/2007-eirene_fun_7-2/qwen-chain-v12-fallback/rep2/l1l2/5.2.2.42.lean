import ContractForge
open ContractForge

-- 5.2.2.42: 5.2.2.42 The Cab radio shall be capable of being used as a standard telephone, such that the driver is able to call any valid number subject to pre-defined call restrictions. The call may be initiated by: (M) selection from a pre-defined list (up to 99 entries); direct dialling a subscriber number; calling a functional number. Receive incoming point-to-point voice call

-- L0 spec

structure Input where
  callType : String
  number   : String
  entries  : List String
  deriving DecidableEq, Repr

structure Output where
  callInitiated : Bool
  deriving DecidableEq, Repr

def ValidEntry (i : Input) (entry : String) : Bool :=
  entry ≠ "" ∧ entry.length ≤ 99

def Spec : Contract Input Output where
  pre  := fun i => i.callType ∈ ["entry", "dial", "functional"] ∧ i.number ≠ "" ∧
                  (i.entries.length ≤ 99 ∧ ∀ entry ∈ i.entries, ValidEntry i entry)
  post := fun i o => (o.callInitiated = true ↔
    (i.callType = "entry" → ∃ entry ∈ i.entries, entry = i.number) ∨
    (i.callType = "dial" → i.number.toList.all Char.isDigit = true) ∨
    (i.callType = "functional" → i.number = "functionalNumber")) ∧
                 (o.callInitiated = false ↔
                  (i.callType = "entry" ∧ ¬ ∃ entry ∈ i.entries, entry = i.number))

example : Spec.pre { callType := "entry", number := "entry1", entries := ["entry1", "entry2"] } ∧ Spec.post { callType := "entry", number := "entry1", entries := ["entry1", "entry2"] } { callInitiated := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { callInitiated := decide (x.callType = "entry" → ∃ entry ∈ x.entries, entry = x.number) ∨
                    (x.callType = "dial" → x.number.toList.all Char.isDigit = true) ∨
                    (x.callType = "functional" → x.number = "functionalNumber") }
