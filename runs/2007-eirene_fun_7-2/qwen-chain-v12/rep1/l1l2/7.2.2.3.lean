import ContractForge
open ContractForge

-- 7.2.2.3: 7.2.2.3 For some users, particularly for shunting team leaders, up to twenty valid numbers may be stored for one controller type. In these cases, the identities of the controllers corresponding to these valid numbers shall be displayed with an audible and visual prompt for one to be selected. The number of the controller selected shall then be used to establish the call. If no selection is made by the user within 10 seconds the radio shall abandon the call attempt. (O)

-- L0 spec

structure Controller where
  id : Nat
  deriving DecidableEq, Repr

structure Input where
  controllers : List Controller
  selectedId  : Option Nat
  deriving DecidableEq, Repr

structure Output where
  selectedId : Option Nat
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.controllers.Nodup ∧ i.controllers.length ≤ 20
  post := fun i o => (o.selectedId.isSome ↔ i.controllers.length > 0) ∧
                     (o.selectedId.isNone → o.elapsedMicros ≤ 10000000) ∧
                     (o.selectedId.isSome →
                       ∃ c ∈ i.controllers, o.selectedId = some c.id)

example : Spec.pre { controllers := [{ id := 1 }, { id := 2 }, { id := 3 }], selectedId := none } ∧ Spec.post { controllers := [{ id := 1 }, { id := 2 }, { id := 3 }], selectedId := none } { selectedId := (some 1), elapsedMicros := 5000000 } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  selectedId : Option Nat
  deriving DecidableEq, Repr

def ComputeSelectedIdContract : Contract Input Mid where
  pre  := fun i => i.controllers.Nodup ∧ i.controllers.length ≤ 20
  post := fun i m => m.selectedId.isSome ↔ i.controllers.length > 0 ∧
                     (m.selectedId.isNone → ∃ c ∈ i.controllers, m.selectedId = some c.id)

def ComputeElapsedMicrosContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.selectedId = m.selectedId ∧ o.elapsedMicros ≤ 10000000
