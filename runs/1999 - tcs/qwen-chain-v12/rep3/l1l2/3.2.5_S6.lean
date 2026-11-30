import ContractForge
open ContractForge

-- 3.2.5/S6: Where applicable, TCS data burst messages shall comply with Variable Message Formats. [SSS215] The TCS shall export and disseminate formatted NITF 2.0 files [SSS558], digital imagery (if applicable) [SSS218], RS-170A video (with as well as without overlay) [SSS219], and tactical communication messages [SSS220].

-- L0 spec

structure Input where
  files : List String
  deriving DecidableEq, Repr

structure Output where
  compliant : Bool
  niftf20   : Option String
  imagery   : Option String
  rs170a   : Option String
  comm     : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.files.length = 2
  post := fun i o => o.compliant = true ∧
    (o.niftf20 = some "NITF20" ↔ "NITF20" ∈ i.files) ∧
    (o.imagery = some "IMAGERY" ↔ "IMAGERY" ∈ i.files) ∧
    (o.rs170a = some "RS-170A" ↔ "RS-170A" ∈ i.files) ∧
    (o.comm = some "TACTICAL COMM" ↔ "TACTICAL COMM" ∈ i.files)

example : Spec.pre { files := ["NITF20", "IMAGERY"] } ∧ Spec.post { files := ["NITF20", "IMAGERY"] } { compliant := true, niftf20 := some "NITF20", imagery := some "IMAGERY", rs170a := none, comm := none } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { compliant := true,
    niftf20 := if "NITF20" ∈ x.files then some "NITF20" else none,
    imagery := if "IMAGERY" ∈ x.files then some "IMAGERY" else none,
    rs170a := if "RS-170A" ∈ x.files then some "RS-170A" else none,
    comm := if "TACTICAL COMM" ∈ x.files then some "TACTICAL COMM" else none }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
