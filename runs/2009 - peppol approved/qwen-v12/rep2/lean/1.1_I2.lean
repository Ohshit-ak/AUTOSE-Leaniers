import ContractForge
open ContractForge

-- 1.1/I2: 2. In order to create the VCD, an implemented IT system will have to collect certificates and attestations from existing registries. It also enables the economic operator to add self-declarations or other documents of formal qualification.
-- compiles: True · rejects_bad_example: True · checked: True

structure Certificate where
  name   : String
  content: String
  deriving DecidableEq, Repr

structure Document where
  name   : String
  content: String
  deriving DecidableEq, Repr

structure Input where
  certificates : List Certificate
  documents    : List Document
  deriving DecidableEq, Repr

structure Output where
  vcd : List Document
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.certificates.Nodup ∧ i.documents.Nodup
  post := fun i o => o.vcd.length = i.certificates.length + i.documents.length ∧
                     ∀ c ∈ i.certificates, o.vcd.contains { name := c.name, content := c.content } = true ∧
                     ∀ d ∈ i.documents, o.vcd.contains d = true

example : Spec.pre { certificates := [{ name := "Cert1", content := "Content1" }],
                     documents := [{ name := "Doc1", content := "Content2" }] } ∧
          Spec.post { certificates := [{ name := "Cert1", content := "Content1" }],
                      documents := [{ name := "Doc1", content := "Content2" }] }
                    { vcd := [{ name := "Cert1", content := "Content1" },
                              { name := "Doc1", content := "Content2" }] } := by
  unfold Spec; decide
