import ContractForge
open ContractForge

-- 0/I2: The goals of chapter 3 will be described in more detail. The term "framework" thereby seems to be misleading and will be replaced by a more suitable expression. The general descriptions and structure of chapter 3 will be maintained. Responding to criticism from the review, strong interconnections will be added to the subsequent deliverable D2.2, which will give a more detailed description of the organisational, semantic, technical and legal specifications of the VCD concept. In D2.2., the requirements stated in D 2.1 will be reconsidered and transformed into a tabular collection of functional and non-functional requirements grouped for different components of the overall VCD concept (see subsequent contents of D 2.2)

-- L0 spec

structure Input where
  document : String
  components : List String
  detailedSpecs : List (String × String)
  deriving DecidableEq, Repr

structure Output where
  document : String
  components : List String
  detailedSpecs : List (String × String)
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.document ≠ "" ∧ i.components.Nodup
  post := fun i o => o.document = i.document ∧
                     o.components = i.components ∧
                     (o.detailedSpecs.length = i.components.length) ∧
                     (∀ c ∈ i.components, ∃ s ∈ o.detailedSpecs, s.1 = c)

example : Spec.pre { document := "VCD concept", components := ["org", "sem", "tech", "legal"],
                     detailedSpecs := [("org", "Organisational specifications"), ("sem", "Semantic specifications"),
                                       ("tech", "Technical specifications"), ("legal", "Legal specifications")] } ∧
          Spec.post { document := "VCD concept", components := ["org", "sem", "tech", "legal"],
                      detailedSpecs := [("org", "Organisational specifications"), ("sem", "Semantic specifications"),
                                        ("tech", "Technical specifications"), ("legal", "Legal specifications")] }
                    { document := "VCD concept", components := ["org", "sem", "tech", "legal"],
                      detailedSpecs := [("org", "Organisational specifications"), ("sem", "Semantic specifications"),
                                        ("tech", "Technical specifications"), ("legal", "Legal specifications")] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { document := x.document,
    components := x.components,
    detailedSpecs := x.components.map (fun c => (c, "FILL"))
  }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  first
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); (repeat' split) <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases x <;> simp_all <;> (repeat' split) <;> (first | done | (simp_all; done) | omega | grind | decide))

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
