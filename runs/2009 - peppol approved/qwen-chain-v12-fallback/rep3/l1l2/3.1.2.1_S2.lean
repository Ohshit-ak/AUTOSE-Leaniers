import ContractForge
open ContractForge

-- 3.1.2.1/S2: Requirement A list of recognized public authorities that are able to issue certain attestations in a particular Member State MUST be established.

-- L0 spec

structure RecognizedAuthority where
  name       : String
  jurisdiction: String
  attestationType: String
  deriving DecidableEq, Repr

structure Input where
  authorities : List RecognizedAuthority
  jurisdiction: String
  attestationType : String
  deriving DecidableEq, Repr

structure Output where
  authorities : List RecognizedAuthority
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorities.Nodup ∧
                 (i.authorities.all (fun a => a.jurisdiction = i.jurisdiction)) ∧
                 (i.authorities.all (fun a => a.attestationType = i.attestationType))
  post := fun i o => o.authorities = i.authorities

example : Spec.pre { authorities := [{ name := "Body A", jurisdiction := "MS1", attestationType := "Type X" },
                                      { name := "Body B", jurisdiction := "MS1", attestationType := "Type X" }],
                     jurisdiction := "MS1", attestationType := "Type X" } ∧
          Spec.post { authorities := [{ name := "Body A", jurisdiction := "MS1", attestationType := "Type X" },
                                       { name := "Body B", jurisdiction := "MS1", attestationType := "Type X" }],
                      jurisdiction := "MS1", attestationType := "Type X" }
                    { authorities := [{ name := "Body A", jurisdiction := "MS1", attestationType := "Type X" },
                                      { name := "Body B", jurisdiction := "MS1", attestationType := "Type X" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { authorities := x.authorities }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
