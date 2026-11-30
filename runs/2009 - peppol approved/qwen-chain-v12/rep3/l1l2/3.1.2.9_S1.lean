import ContractForge
open ContractForge

-- 3.1.2.9/S1: Description If an economic operator decides to participate in a particular Call for Tender he can directly retrieve information about relevant evidences and related criteria by using the information published in the Call for Tender.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { evidences := x.evidences.filter (fun e => Relevant e x.evidences),
    criteria := x.criteria.filter (fun c => Relevant c x.criteria) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
