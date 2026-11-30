import ContractForge
open ContractForge

-- REQ-1: Torrent search will share the same search bar with the streaming search.

-- L0 spec

structure Input where
  query          : String
  includeStreams : Bool
  deriving DecidableEq, Repr

structure Output where
  torrents       : List String
  streams        : List String
  message        : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ "" ∧ i.includeStreams
  post := fun i o =>
    (o.message = "No results were found." ↔ o.torrents = [] ∧ o.streams = []) ∧
    if i.includeStreams then
      o.streams ≠ [] ∨ o.torrents ≠ []
    else
      o.torrents ≠ []

example : Spec.pre { query := "best movie", includeStreams := true } ∧ Spec.post { query := "best movie", includeStreams := true } { torrents := [], streams := ["best movie stream"], message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  torrents       : List String
  streams        : List String
  deriving DecidableEq, Repr

def FindTorrentsContract : Contract Input Mid where
  pre  := fun i => i.query ≠ "" ∧ i.includeStreams
  post := fun i m => m.torrents ≠ [] ∨ (i.includeStreams → m.streams ≠ [])

def ProcessResultsContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o =>
    (o.message = "No results were found." ↔ o.torrents = [] ∧ o.streams = []) ∧
    o.torrents = m.torrents ∧
    o.streams = m.streams

theorem po1 : Contract.Compatible FindTorrentsContract ProcessResultsContract := by
  discharge_po1 [FindTorrentsContract, ProcessResultsContract, Spec]

theorem po2 : Contract.Refines (FindTorrentsContract.seq ProcessResultsContract) Spec := by
  discharge_po2 [FindTorrentsContract, ProcessResultsContract, Spec]

-- L2 FindTorrentsContract (success=True)

def FindTorrentsContractImpl (x : Input) : Mid :=
  { torrents := if x.includeStreams then [] else [x.query], streams := if x.includeStreams then [x.query] else [] }

theorem FindTorrentsContractImpl_ok : FindTorrentsContract.Satisfies FindTorrentsContractImpl := by
  discharge_po3 [FindTorrentsContract, FindTorrentsContractImpl]

-- L2 ProcessResultsContract (success=True)

def ProcessResultsContractImpl (x : Mid) : Output :=
  { torrents := x.torrents,
    streams := x.streams,
    message := if x.torrents = [] ∧ x.streams = [] then "No results were found." else "" }

theorem ProcessResultsContractImpl_ok : ProcessResultsContract.Satisfies ProcessResultsContractImpl := by
  discharge_po3 [ProcessResultsContract, ProcessResultsContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (ProcessResultsContractImpl ∘ FindTorrentsContractImpl) :=
  Contract.system_sound po1 po2 FindTorrentsContractImpl_ok ProcessResultsContractImpl_ok
