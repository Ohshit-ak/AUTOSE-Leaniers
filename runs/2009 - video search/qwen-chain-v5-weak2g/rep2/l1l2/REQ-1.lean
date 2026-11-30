import ContractForge
open ContractForge

-- REQ-1: Torrent search will share the same search bar with the streaming search.

-- L0 spec

structure Input where
  query          : String
  streaming      : Bool
  deriving DecidableEq, Repr

structure Output where
  results        : List String
  message        : String
  streaming      : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ r ∈ o.results, r = i.query) ∧
    (o.message = "No results were found." ↔ o.results = []) ∧
    (o.streaming = i.streaming)

example : Spec.pre { query := "cats", streaming := true } ∧
          Spec.post { query := "cats", streaming := true }
                    { results := ["cats"], message := "", streaming := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { results := if x.query = "" then [] else [x.query],
    message := if x.query = "" then "No results were found." else "",
    streaming := x.streaming }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
