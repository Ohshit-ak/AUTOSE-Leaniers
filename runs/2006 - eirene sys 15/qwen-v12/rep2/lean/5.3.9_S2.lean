import ContractForge
open ContractForge

-- 5.3.9/S2: Each of the other cabs on the train will be contacted using its functional number (registered by the other drivers prior to the establishment of the call).
-- compiles: True · rejects_bad_example: None · checked: True

structure DriverCall where
  functionalNumber : String
  deriving DecidableEq, Repr

structure Input where
  calls : List DriverCall
  deriving DecidableEq, Repr

structure Output where
  results : List DriverCall
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.Nodup
  post := fun i o => o.results = i.calls

example : Spec.pre { calls := [{ functionalNumber := "A1" }, { functionalNumber := "A2" }] } ∧
          Spec.post { calls := [{ functionalNumber := "A1" }, { functionalNumber := "A2" }] }
                    { results := [{ functionalNumber := "A1" }, { functionalNumber := "A2" }] } := by
  unfold Spec; decide
