import ContractForge
open ContractForge

-- 1.1/I2: 2. In order to create the VCD, an implemented IT system will have to collect certificates and attestations from existing registries. It also enables the economic operator to add self-declarations or other documents of formal qualification.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { vcd := x.certificates.map (fun c => { name := c.name, content := c.content }) ++ x.documents }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
