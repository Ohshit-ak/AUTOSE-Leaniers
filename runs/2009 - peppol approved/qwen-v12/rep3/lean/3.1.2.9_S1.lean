import ContractForge
open ContractForge

-- 3.1.2.9/S1: Description If an economic operator decides to participate in a particular Call for Tender he can directly retrieve information about relevant evidences and related criteria by using the information published in the Call for Tender.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  evidences : List String
  criteria  : List String
  deriving DecidableEq, Repr

structure Output where
  evidences : List String
  criteria  : List String
  deriving DecidableEq, Repr

-- An evidence or criterion is relevant if it is included in the input list
def Relevant (e : String) (es : List String) : Bool :=
  es.contains e

def Spec : Contract Input Output where
  pre  := fun i => i.evidences.Nodup ∧ i.criteria.Nodup
  post := fun i o => (o.evidences = i.evidences.filter (fun e => Relevant e i.evidences) ∧
                      o.criteria = i.criteria.filter (fun c => Relevant c i.criteria))

example : Spec.pre { evidences := ["e1", "e2"], criteria := ["c1", "c2"] } ∧
          Spec.post { evidences := ["e1", "e2"], criteria := ["c1", "c2"] }
                    { evidences := ["e1", "e2"], criteria := ["c1", "c2"] } := by
  unfold Spec; decide
