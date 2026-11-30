import ContractForge
open ContractForge

-- 1.2/S8: An Economic Operator can use means such as the TED system, existing tendering platforms or official national gazettes to search for contract notices (2) and to retrieve the relevant information about active tenders (3).

-- L0 spec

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

-- an item may be returned: it matches the query and is an active tender
def Wanted (i : Input) (it : ContractNotice) : Bool :=
  it.title.contains i.query || it.details.contains i.query && it ∈ i.activeTenders

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ "" ∧ i.sources.Nodup
  post := fun i o =>
    (∀ it ∈ o.results, it ∈ i.activeTenders ∧ Wanted i it = true) ∧
    (o.results.length < 100 → ∀ it ∈ i.activeTenders, Wanted i it = true → it ∈ o.results) ∧
    o.results.length ≤ 100 ∧
    List.Pairwise (fun a b => a.title.length ≤ b.title.length) o.results ∧
    (o.message = "No results were found." ↔ o.results = [])

example : Spec.pre { query := "construction", sources := ["TED", "platform1"], activeTenders := [] } ∧
          Spec.post { query := "construction", sources := ["TED", "platform1"], activeTenders := [] }
                    { results := [], message := "No results were found." } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  results : List ContractNotice
  deriving DecidableEq, Repr

def FilterTendersContract : Contract Input Mid where
  pre  := fun i => i.query ≠ "" ∧ i.sources.Nodup
  post := fun i m => ∀ it ∈ m.results, it ∈ i.activeTenders ∧ Wanted i it = true

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.results = m.results ∧
                     (o.message = "No results were found." ↔ o.results = [])
