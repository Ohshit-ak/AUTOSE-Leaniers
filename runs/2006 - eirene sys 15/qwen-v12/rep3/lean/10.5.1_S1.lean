import ContractForge
open ContractForge

-- 10.5.1/S1: SIM cards shall contain a list of authorised networks so that networks shall be displayed (or automatically selected if automatic network selection has been enabled) in the following order of priority (see [MORANE SIM] for more details): (M)
-- compiles: True · rejects_bad_example: None · checked: False

structure Network where
  code : String
  priority : Nat
  deriving DecidableEq, Repr

structure SIM where
  networks : List Network
  deriving DecidableEq, Repr

structure Input where
  sim : SIM
  autoSelect : Bool
  deriving DecidableEq, Repr

structure Output where
  networks : List Network
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sim.networks.Nodup
  post := fun i o =>
    o.networks = i.sim.networks.filter (fun n => n.priority > 0) ∧
    List.Pairwise (fun a b => a.priority ≤ b.priority) o.networks ∧
    (o.networks.length > 0 ↔ i.autoSelect)

example : Spec.pre { sim := { networks := [{ code := "A1", priority := 1 },
                                            { code := "A2", priority := 2 },
                                            { code := "A3", priority := 0 }] },
                     autoSelect := true } ∧
          Spec.post { sim := { networks := [{ code := "A1", priority := 1 },
                                             { code := "A2", priority := 2 },
                                             { code := "A3", priority := 0 }] },
                      autoSelect := true }
                    { networks := [{ code := "A1", priority := 1 },
                                   { code := "A2", priority := 2 }] } := by
  unfold Spec; decide
