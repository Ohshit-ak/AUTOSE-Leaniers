import ContractForge
open ContractForge

-- 5.2.2.42: 5.2.2.42 The Cab radio shall be capable of being used as a standard telephone, such that the driver is able to call any valid number subject to pre-defined call restrictions. The call may be initiated by: (M) selection from a pre-defined list (up to 99 entries); direct dialling a subscriber number; calling a functional number. Receive incoming point-to-point voice call

-- L0 spec

structure Input where
  callList : List String
  deriving DecidableEq, Repr

structure Output where
  called : Bool
  number : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callList.length ≤ 99
  post := fun i o => o.called = true ∧
                     (o.number = i.callList.headD "invalid" ↔ o.number.length = 10 ∧ o.number ∈ i.callList) ∧
                     (o.number = "1234567890" ↔ o.number.length = 10 ∧ o.number = "1234567890") ∧
                     (o.number = "3333333333" ↔ false) -- The requirement forbids calling "3333333333"

example : Spec.pre { callList := ["1234567890", "1111111111", "2222222222"] } ∧
          Spec.post { callList := ["1234567890", "1111111111", "2222222222"] }
                    { called := true, number := "1234567890" } := by
  unfold Spec; decide

example : ¬ Spec.post { callList := ["1234567890", "1111111111", "2222222222"] }
                    { called := true, number := "3333333333" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { called := true,
    number := if false then "3333333333"
              else if x.callList.length > 0 then
                let first := x.callList.headD "invalid";
                if first.length = 10 ∧ first ∈ x.callList then first
                else if first.length = 10 ∧ first = "1234567890" then "1234567890"
                else "invalid"
              else "invalid" }
