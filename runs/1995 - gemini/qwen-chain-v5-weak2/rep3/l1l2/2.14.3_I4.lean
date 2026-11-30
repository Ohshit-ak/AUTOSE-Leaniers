import ContractForge
open ContractForge

-- 2.14.3/I4: Gemini software developers should maintain accurate change logs showing software modifications as they are applied to the system software.

-- L0 spec

structure ChangeLogEntry where
  timestamp : Nat
  author    : String
  description : String
  deriving DecidableEq, Repr

structure Input where
  modifications : List String
  deriving DecidableEq, Repr

structure Output where
  entries : List ChangeLogEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.modifications.Nodup
  post := fun i o => o.entries.length = i.modifications.length ∧
                     ∀ m ∈ i.modifications, ∃ e ∈ o.entries, e.description = m

example : Spec.pre { modifications := ["fix bug", "add feature"] } ∧
          Spec.post { modifications := ["fix bug", "add feature"] }
                     { entries := [{ timestamp := 1, author := "Alice", description := "fix bug" },
                                   { timestamp := 2, author := "Bob", description := "add feature" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { entries := x.modifications.map (fun m => { timestamp := 0, author := "Unknown", description := m }) }
