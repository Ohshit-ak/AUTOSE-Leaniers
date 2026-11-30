import ContractForge
open ContractForge

-- 0/I6: The VCD services which will compile VCD packages in five pilot member states (after the PEPPOL enlargement procedure, three new pilots have been added to WP 2): These VCD services will implement a number of services to query and collect evidences from different issuing bodies and to pack the individual evidences into a full VCD package thereby also extracting certain metadata and context specific data which will facilitate machine-readability and quick evaluation of a VCD package.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  vcdPilots : List String
  evidences : List String
  metadata  : List String
  context   : List String
  deriving DecidableEq, Repr

structure Output where
  vcdPackage : List String
  metadata   : List String
  context    : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vcdPilots.Nodup ∧ i.evidences.Nodup ∧ i.metadata.Nodup ∧ i.context.Nodup
  post := fun i o => o.vcdPackage = i.evidences.map (fun e => e) ∧
                     o.metadata = i.metadata ∧
                     o.context = i.context ∧
                     o.vcdPackage.length ≤ i.evidences.length

example : Spec.pre { vcdPilots := ["state1", "state2", "state3", "state4", "state5"],
                     evidences := ["e1", "e2", "e3"],
                     metadata := ["m1", "m2"],
                     context := ["c1", "c2"] } ∧
          Spec.post { vcdPilots := ["state1", "state2", "state3", "state4", "state5"],
                      evidences := ["e1", "e2", "e3"],
                      metadata := ["m1", "m2"],
                      context := ["c1", "c2"] }
                    { vcdPackage := ["e1", "e2", "e3"], metadata := ["m1", "m2"], context := ["c1", "c2"] } := by
  unfold Spec; decide
