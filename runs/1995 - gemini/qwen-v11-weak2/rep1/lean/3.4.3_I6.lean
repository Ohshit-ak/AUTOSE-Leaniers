import ContractForge
open ContractForge

-- 3.4.3/I6: The number of main packages of software must be kept to a minimum to facilitate maintenance, but compatibly with the need to have the right degree of modularity.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  mainPackages : List String
  deriving DecidableEq, Repr

structure Output where
  mainPackages : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.mainPackages.length ≤ i.mainPackages.length ∧
                     (o.mainPackages.length < i.mainPackages.length →
                      o.mainPackages.Nodup ∧
                      i.mainPackages.all (fun pkg => o.mainPackages.contains pkg))

example : Spec.pre { mainPackages := ["pkg1", "pkg2"] } ∧
          Spec.post { mainPackages := ["pkg1", "pkg2"] }
                    { mainPackages := ["pkg1", "pkg2"] } := by
  unfold Spec; decide
