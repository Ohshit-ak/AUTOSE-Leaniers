import ContractForge
open ContractForge

-- 10.5.1/S1: SIM cards shall contain a list of authorised networks so that networks shall be displayed (or automatically selected if automatic network selection has been enabled) in the following order of priority (see [MORANE SIM] for more details): (M)
-- compiles: False · rejects_bad_example: None · checked: False

structure Network where
  code : String
  priority : Nat
  deriving DecidableEq, Repr

structure Input where
  sim : String
  networks : List Network
  autoSelect : Bool
  deriving DecidableEq, Repr

structure Output where
  selected : Option Network
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sim ≠ "" ∧ i.networks.Nodup ∧
                i.networks.all (fun n => n.code ≠ "" ∧ 0 ≤ n.priority)
  post := fun i o => 
    (o.selected = some n ↔
      (i.autoSelect = true →
        ∃ n ∈ i.networks, n.priority = i.networks.min (fun n' => n'.priority) ∧
        i.networks.all (fun n' => n'.priority > n.priority → n'.code < n.code) ∧
        i.networks.all (fun n' => n'.priority = n.priority → n'.code ≤ n.code)
      ) ∨
      ∃ n ∈ i.networks, n.priority = i.networks.max (fun n' => n'.priority) ∧
      i.networks.all (fun n' => n'.priority < n.priority → n'.code < n.code) ∧
      i.networks.all (fun n' => n'.priority = n.priority → n'.code ≤ n.code)
    )

example : Spec.pre { sim := "1234567890", networks := [{ code := "A1", priority := 1 },
                                                      { code := "B2", priority := 2 }],
                     autoSelect := true } ∧
          Spec.post { sim := "1234567890", networks := [{ code := "A1", priority := 1 },
                                                        { code := "B2", priority := 2 }],
                      autoSelect := true }
                    { selected := some { code := "A1", priority := 1 } } := by
  unfold Spec; decide
