import ContractForge
open ContractForge

-- 1.2/S8: An Economic Operator can use means such as the TED system, existing tendering platforms or official national gazettes to search for contract notices (2) and to retrieve the relevant information about active tenders (3).
-- compiles: False · rejects_bad_example: None · checked: False

structure ContractNotice where
  title   : String
  details : String
  deriving DecidableEq, Repr

structure Input where
  query          : String
  sources        : List String
  activeTenders  : List ContractNotice
  deriving DecidableEq, Repr

structure Output where
  results        : List ContractNotice
  message        : String
  deriving DecidableEq, Repr

-- an item may be returned: it matches the query and its source is included in the search
def Wanted (i : Input) (it : ContractNotice) : Bool :=
  it.title.contains i.query || it.details.contains i.query && i.sources.contains it.source

def Spec : Contract (Input) (Output) where
  pre  := fun i => i.query ≠ "" ∧ i.sources.Nodup
  post := fun i o =>
    (∀ it ∈ o.results, it ∈ i.activeTenders ∧ Wanted i it = true) ∧
    (o.results.length < 100 → ∀ it ∈ i.activeTenders, Wanted i it = true → it ∈ o.results) ∧
    o.results.length ≤ 100 ∧
    List.Pairwise (fun a b => a.title ≤ b.title) o.results ∧
    (o.message = "No results were found." ↔ o.results = [])

example : Spec.pre { query := "construction", sources := ["TED", "platform1"], activeTenders := [{ title := "Construction project", details := "Details about construction", source := "TED" },
                                                                                                    { title := "IT project", details := "Details about IT", source := "platform1" }] } ∧
          Spec.post { query := "construction", sources := ["TED", "platform1"], activeTenders := [{ title := "Construction project", details := "Details about construction", source := "TED" },
                                                                                                    { title := "IT project", details := "Details about IT", source := "platform1" }] }
                    { results := [{ title := "Construction project", details := "Details about construction", source := "TED" }], message := "" } := by
  unfold Spec; decide
