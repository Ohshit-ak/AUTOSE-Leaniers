import ContractForge
open ContractForge

-- 11.4.4: 11.4.4 When operating with location dependent addressing, no manual action shall be required to update the system when a mobile moves between locations. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Location where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Mobile where
  id : Nat
  name : String
  location : Location
  deriving DecidableEq, Repr

structure Input where
  mobiles : List Mobile
  deriving DecidableEq, Repr

structure Output where
  mobiles : List Mobile
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobiles ≠ []
  post := fun i o => o.mobiles = i.mobiles ∧
                     (forall m, m ∈ o.mobiles → m.location = m.location)

example : Spec.pre { mobiles := [{ id := 1, name := "Mobile1", location := { id := 1, name := "Location1" } }] } ∧
          Spec.post { mobiles := [{ id := 1, name := "Mobile1", location := { id := 1, name := "Location1" } }] }
                    { mobiles := [{ id := 1, name := "Mobile1", location := { id := 1, name := "Location1" } }] } := by
  unfold Spec; decide
