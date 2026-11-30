import ContractForge
open ContractForge

-- 0/I6: The VCD services which will compile VCD packages in five pilot member states (after the PEPPOL enlargement procedure, three new pilots have been added to WP 2): These VCD services will implement a number of services to query and collect evidences from different issuing bodies and to pack the individual evidences into a full VCD package thereby also extracting certain metadata and context specific data which will facilitate machine-readability and quick evaluation of a VCD package.
-- compiles: True · rejects_bad_example: None · checked: False

structure IssuingBody where
  name : String
  deriving DecidableEq, Repr

structure Evidence where
  name : String
  metadata : String
  context : String
  deriving DecidableEq, Repr

structure Input where
  issuingBodies : List IssuingBody
  evidences : List Evidence
  deriving DecidableEq, Repr

structure Output where
  vcdPackage : List Evidence
  metadata : String
  context : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.issuingBodies.Nodup ∧ i.evidences.Nodup
  post := fun i o =>
    (∀ e ∈ o.vcdPackage, e ∈ i.evidences ∧
      (o.metadata = e.metadata ∧ o.context = e.context)) ∧
    o.vcdPackage.Nodup

example : Spec.pre { issuingBodies := [{ name := "Body1" }],
                     evidences := [{ name := "E1", metadata := "meta1", context := "cont1" }] } ∧
          Spec.post { issuingBodies := [{ name := "Body1" }],
                      evidences := [{ name := "E1", metadata := "meta1", context := "cont1" }] }
                    { vcdPackage := [{ name := "E1", metadata := "meta1", context := "cont1" }],
                      metadata := "meta1", context := "cont1" } := by
  unfold Spec; decide
