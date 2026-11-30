import ContractForge
open ContractForge

-- 3.1.2.1/S6: The link chosen to transfer data should represent as small a bottleneck as possible for data acquisition.
-- compiles: False · rejects_bad_example: None · checked: False

structure Link where
  bandwidth : Nat
  latency   : Nat
  deriving DecidableEq, Repr

structure Data where
  size : Nat
  deriving DecidableEq, Repr

structure Input where
  links : List Link
  data  : Data
  deriving DecidableEq, Repr

structure Output where
  link : Link
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data.size > 0
  post := fun i o => (o.link.bandwidth ≥ i.data.size) ∧
                     (o.link.latency ≤ i.links.map (fun l => l.latency).min)

example : Spec.pre { links := [{ bandwidth := 1000, latency := 50 },
                                { bandwidth := 500, latency := 100 }],
                     data := { size := 400 } } ∧
          Spec.post { links := [{ bandwidth := 1000, latency := 50 },
                                 { bandwidth := 500, latency := 100 }],
                      data := { size := 400 } }
                    { link := { bandwidth := 1000, latency := 50 } } := by
  unfold Spec; decide
