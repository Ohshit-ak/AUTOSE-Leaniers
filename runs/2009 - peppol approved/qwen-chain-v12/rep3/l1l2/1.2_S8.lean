import ContractForge
open ContractForge

-- 1.2/S8: An Economic Operator can use means such as the TED system, existing tendering platforms or official national gazettes to search for contract notices (2) and to retrieve the relevant information about active tenders (3).

-- L0 spec

structure ContractNotice where
  title : String
  description : String
  deadline : Nat
  active : Bool
  source : String
  deriving DecidableEq, Repr

structure Input where
  query : String
  sources : List String
  deriving DecidableEq, Repr

structure Output where
  notices : List ContractNotice
  message : String
  deriving DecidableEq, Repr

-- an item may be returned: it matches the query, its source is included in the sources list,
-- and it is active
def Wanted (i : Input) (cn : ContractNotice) : Bool :=
  cn.title == i.query || cn.description == i.query && (i.sources.contains cn.source) && cn.active

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ "" ∧ i.sources.Nodup
  post := fun i o =>
    (∀ cn ∈ o.notices, Wanted i cn = true) ∧
    (o.message = "No results were found." ↔ o.notices = []) ∧
    o.notices.length ≤ 100 ∧
    List.Pairwise (fun a b => a.deadline ≥ b.deadline) o.notices

example : Spec.pre { query := "construction", sources := ["TED", "platform"] } ∧
          Spec.post { query := "construction", sources := ["TED", "platform"] }
                    { notices := [{ title := "construction", description := "roadworks", deadline := 30, active := true, source := "TED" }], message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { notices := x.sources.filter fun cn => Wanted x cn,
    message := if x.sources.filter fun cn => Wanted x cn = [] then "No results were found." else "" }
