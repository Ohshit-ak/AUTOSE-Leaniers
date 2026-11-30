import ContractForge
open ContractForge

-- 5.2.3.34: 5.2.3.34 The drivers functional number shall be automatically registered/deregistered when the train number is registered/deregistered. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Train where
  number : Nat
  deriving DecidableEq, Repr

structure Driver where
  number : Nat
  registered : Bool
  deriving DecidableEq, Repr

structure Input where
  trains : List Train
  drivers : List Driver
  deriving DecidableEq, Repr

structure Output where
  trains : List Train
  drivers : List Driver
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o =>
    (∀ t ∈ o.trains, ∃ d ∈ o.drivers, d.number = t.number ∧ d.registered = true) ∧
    (∀ d ∈ o.drivers, d.registered = true ↔
      ∃ t ∈ o.trains, t.number = d.number)

example : Spec.pre { trains := [{ number := 1 }, { number := 2 }],
                     drivers := [{ number := 1, registered := true },
                                 { number := 2, registered := true }] } ∧
          Spec.post { trains := [{ number := 1 }, { number := 2 }],
                      drivers := [{ number := 1, registered := true },
                                  { number := 2, registered := true }] }
                    { trains := [{ number := 1 }, { number := 2 }],
                      drivers := [{ number := 1, registered := true },
                                  { number := 2, registered := true }] } := by
  unfold Spec; decide
