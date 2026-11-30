import ContractForge
open ContractForge

-- 5.2.3.34: 5.2.3.34 The drivers functional number shall be automatically registered/deregistered when the train number is registered/deregistered. (M)
-- compiles: True · rejects_bad_example: None · checked: False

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
    (∀ t ∈ o.trains, ∃ t' ∈ i.trains, t.number = t'.number) ∧
    (∀ d ∈ o.drivers, ∃ d' ∈ i.drivers, d.number = d'.number ∧
      (d.registered = d'.registered ↔ ∃ t ∈ i.trains, t.number = d'.number))

example : Spec.pre { trains := [{ number := 1 }, { number := 2 }],
                     drivers := [{ number := 1, registered := true },
                                 { number := 2, registered := false }] } ∧
          Spec.post { trains := [{ number := 1 }, { number := 2 }],
                      drivers := [{ number := 1, registered := true },
                                  { number := 2, registered := false }] }
                    { trains := [{ number := 1 }, { number := 2 }],
                      drivers := [{ number := 1, registered := true },
                                  { number := 2, registered := false }] } := by
  unfold Spec; decide
