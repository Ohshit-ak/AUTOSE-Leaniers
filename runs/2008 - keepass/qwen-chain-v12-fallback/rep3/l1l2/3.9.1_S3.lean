import ContractForge
open ContractForge

-- 3.9.1/S3: After that a menu of options to choose from appears and the user can select to search for: title, user name, password, URL, notes, group name.

-- L0 spec

structure Input where
  title       : Option String
  username    : Option String
  password    : Option String
  url         : Option String
  notes       : Option String
  groupName   : Option String
  deriving DecidableEq, Repr

structure Output where
  results    : List String
  message    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o =>
    (o.message = "No results were found." ↔ o.results = []) ∧
    (∀ r ∈ o.results, ∃ f ∈ [i.title, i.username, i.password, i.url, i.notes, i.groupName],
      f.isSome ∧ r = f.getD "")

example : Spec.pre { title := some "Meeting", username := none, password := none, url := none, notes := none, groupName := none } ∧
          Spec.post { title := some "Meeting", username := none, password := none, url := none, notes := none, groupName := none }
                    { results := ["Meeting"], message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  found : List String
  deriving DecidableEq, Repr

def ComputeFoundContract : Contract Input Mid where
  pre  := fun _ => True
  post := fun i m => ∀ r ∈ m.found, ∃ f ∈ [i.title, i.username, i.password, i.url, i.notes, i.groupName],
                      f.isSome ∧ r = f.getD ""

def ProcessResultsContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.message = "No results were found." ↔ o.results = []) ∧
                     (∀ r ∈ o.results, r ∈ m.found)

theorem po1 : Contract.Compatible ComputeFoundContract ProcessResultsContract := by
  discharge_po1 [ComputeFoundContract, ProcessResultsContract, Spec]

theorem po2 : Contract.Refines (ComputeFoundContract.seq ProcessResultsContract) Spec := by
  discharge_po2 [ComputeFoundContract, ProcessResultsContract, Spec]

-- L2 ComputeFoundContract (success=False)

def ComputeFoundContractImpl (x : Input) : Mid :=
  { found := [x.title.getD?, x.username.getD?, x.password.getD?, x.url.getD?, x.notes.getD?, x.groupName.getD?] }

-- L2 ProcessResultsContract (success=True)

def ProcessResultsContractImpl (x : Mid) : Output :=
  { results := x.found.filter (fun r => decide (r ∈ x.found)),
    message := if (x.found.filter (fun r => decide (r ∈ x.found))).isEmpty then "No results were found." else "" }

theorem ProcessResultsContractImpl_ok : ProcessResultsContract.Satisfies ProcessResultsContractImpl := by
  discharge_po3 [ProcessResultsContract, ProcessResultsContractImpl]
