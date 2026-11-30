import ContractForge
open ContractForge

-- L1 architecture of ResultSys (generated; statements by the harness)

-- locked context sha 24e984ba8edc; chain: Site → Torrent → Result

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_req_1
-- REQ-1
structure Input where
  query          : String
  streaming      : Bool
  torrent        : Bool
  deriving DecidableEq, Repr

structure Output where
  results       : List String
  message       : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (o.message = "No results were found." ↔ o.results = []) ∧
    (∀ r ∈ o.results, r = i.query) ∧
    (i.streaming ∨ i.torrent) →
    (o.results.length ≤ 100) ∧
    (o.results.length > 0 ↔ o.message = "")
end L0_req_1

namespace L0_req_1_2
-- REQ-1#2
structure Input where
  query          : String
  torrentResults : List String
  deriving DecidableEq, Repr

structure Output where
  videoResults  : List String
  message       : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (o.message = "No video results were found." ↔ o.videoResults = []) ∧
    (∀ v ∈ o.videoResults, v ∈ i.torrentResults ∧ v.contains i.query)
end L0_req_1_2

namespace L0_req_2
-- REQ-2
structure Input where
  sites : List String
  deriving DecidableEq, Repr

structure Output where
  sites : List String
  deriving DecidableEq, Repr

-- IMPL: The torrent sites database is updated via the internet.

def Spec : Contract Input Output where
  pre  := fun i => i.sites.length > 0
  post := fun i o => o.sites.length = i.sites.length ∧
                     (∀ s ∈ i.sites, s ∈ o.sites) ∧
                     (∀ s ∈ o.sites, s ∈ i.sites)
end L0_req_2

namespace L0_req_2_2
-- REQ-2#2
structure Input where
  sites : List String
  deriving DecidableEq, Repr

structure Output where
  updated : Bool
  deriving DecidableEq, Repr

-- IMPL: Database update via the internet

def Spec : Contract Input Output where
  pre  := fun _ => true
  post := fun i o => o.updated = true
end L0_req_2_2

namespace L0_req_3
-- REQ-3
structure Input where
  includeTorrent : Bool
  query          : String
  items          : List String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (o.results.length = 0 ↔ i.includeTorrent = false) ∧
    (o.results.length > 0 ↔ i.includeTorrent = true)
end L0_req_3

namespace L0_req_3_2
-- REQ-3#2
structure Input where
  includeHost : Bool
  query       : String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o => 
    (o.results.length = 0 ↔ i.includeHost = false) ∧
    (o.results.length > 0 → i.includeHost = true)
end L0_req_3_2

namespace L0_req_4
-- REQ-4
structure Torrent where
  seed  : Nat
  peer  : Nat
  size  : Nat
  date  : String
  link  : String
  deriving DecidableEq, Repr

structure Input where
  query          : String
  torrents       : List Torrent
  deriving DecidableEq, Repr

structure Output where
  torrents       : List Torrent
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o => 
    (∀ it ∈ o.torrents, it ∈ i.torrents ∧ it.seed ≠ 0 ∧ it.peer ≠ 0 ∧ it.size ≠ 0 ∧
     it.date ≠ "" ∧ it.link ≠ "") ∧
    o.torrents.length ≤ 100 ∧
    (o.torrents = [] ↔ i.query = "")
end L0_req_4

namespace L0_req_4_2
-- REQ-4#2
structure Input where
  includeVideoLinks : Bool
  query             : String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o => 
    (o.results.length = 0 ↔ i.includeVideoLinks = false) ∧
    (o.results.length > 0 → i.includeVideoLinks = true)
end L0_req_4_2

namespace L0_req_4_3
-- REQ-4#3
structure Torrent where
  name   : String
  seeds  : Nat
  rating : Nat
  deriving DecidableEq, Repr

structure Input where
  torrents : List Torrent
  deriving DecidableEq, Repr

structure Output where
  results : List Torrent
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => ∀ it ∈ o.results, it ∈ i.torrents ∧ it.seeds ≠ 0
end L0_req_4_3

namespace L0_req_5
-- REQ-5
structure Input where
  query : String
  items : List String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (o.message = "No results were found for this search." ↔ o.results = []) ∧
    (∀ it ∈ o.results, it ∈ i.items ∧ it.contains i.query)
end L0_req_5

namespace L0_req_5_2
-- REQ-5#2
structure Video where
  name      : String
  length    : Nat
  datePosted: String
  link      : String
  deriving DecidableEq, Repr

structure Input where
  query          : String
  sites          : List String
  deriving DecidableEq, Repr

structure Output where
  results : List Video
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ it ∈ o.results, it.name ≠ "" ∧ 0 < it.length ∧ it.datePosted ≠ "" ∧ it.link ≠ "") ∧
    (∀ it ∈ o.results, it.name = i.query) ∧
    o.results.length ≤ 100 ∧
    (∀ it ∈ o.results, ∃ site ∈ i.sites, it.link.contains site)
end L0_req_5_2

namespace L0_req_6_2
-- REQ-6#2
structure VideoLinkSite where
  showName   : String
  episodeName: String
  link       : String
  deriving DecidableEq, Repr

structure Input where
  query          : String
  sites          : List VideoLinkSite
  deriving DecidableEq, Repr

structure Output where
  results : List VideoLinkSite
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ it ∈ o.results, it ∈ i.sites ∧ it.showName ≠ "" ∧ it.episodeName ≠ "" ∧ it.link ≠ "") ∧
    (o.results.length ≤ 100 → ∀ it ∈ i.sites, it.showName ≠ "" ∧ it.episodeName ≠ "" ∧ it.link ≠ "" → it ∈ o.results)
end L0_req_6_2

namespace L0_req_6_3
-- REQ-6#3
structure Input where
  results : List String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.results.length = 100
end L0_req_6_3

namespace L0_req_7_2
-- REQ-7#2
structure Input where
  query : String
  videos : List String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (o.message = "No results were found for this search." ↔ o.results = []) ∧
    (∀ r ∈ o.results, r ∈ i.videos ∧ r.contains i.query) ∧
    o.results.length ≤ 100
end L0_req_7_2

namespace L0_req_7_3
-- REQ-7#3
structure Item where
  name   : String
  source : String
  rating : Nat
  deriving DecidableEq, Repr

structure Input where
  query          : String
  items          : List Item
  includeArchive : Bool
  deriving DecidableEq, Repr

structure Output where
  results : List Item
  message : String
  deriving DecidableEq, Repr

-- an item may be returned: it matches the query, its source is switched on,
-- and its rating is at least 1
def Wanted (i : Input) (it : Item) : Bool :=
  it.name == i.query && (i.includeArchive || it.source != "archive") && 1 ≤ it.rating

def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ it ∈ o.results, it ∈ i.items ∧ Wanted i it = true) ∧
    (o.message = "No results were found." ↔ o.results = [])
end L0_req_7_3

/-- Messages of ResultSys: a request to and a response from each operation. -/
inductive ResultSysMsg where
  | req_req_1 (i : L0_req_1.Input)
  | res_req_1 (o : L0_req_1.Output)
  | req_req_1_2 (i : L0_req_1_2.Input)
  | res_req_1_2 (o : L0_req_1_2.Output)
  | req_req_2 (i : L0_req_2.Input)
  | res_req_2 (o : L0_req_2.Output)
  | req_req_2_2 (i : L0_req_2_2.Input)
  | res_req_2_2 (o : L0_req_2_2.Output)
  | req_req_3 (i : L0_req_3.Input)
  | res_req_3 (o : L0_req_3.Output)
  | req_req_3_2 (i : L0_req_3_2.Input)
  | res_req_3_2 (o : L0_req_3_2.Output)
  | req_req_4 (i : L0_req_4.Input)
  | res_req_4 (o : L0_req_4.Output)
  | req_req_4_2 (i : L0_req_4_2.Input)
  | res_req_4_2 (o : L0_req_4_2.Output)
  | req_req_4_3 (i : L0_req_4_3.Input)
  | res_req_4_3 (o : L0_req_4_3.Output)
  | req_req_5 (i : L0_req_5.Input)
  | res_req_5 (o : L0_req_5.Output)
  | req_req_5_2 (i : L0_req_5_2.Input)
  | res_req_5_2 (o : L0_req_5_2.Output)
  | req_req_6_2 (i : L0_req_6_2.Input)
  | res_req_6_2 (o : L0_req_6_2.Output)
  | req_req_6_3 (i : L0_req_6_3.Input)
  | res_req_6_3 (o : L0_req_6_3.Output)
  | req_req_7_2 (i : L0_req_7_2.Input)
  | res_req_7_2 (o : L0_req_7_2.Output)
  | req_req_7_3 (i : L0_req_7_3.Input)
  | res_req_7_3 (o : L0_req_7_3.Output)

/-- The system spec of ResultSys: every L0 spec of the group, one case per operation. -/
def ResultSysSystemSpec : Contract ResultSysMsg ResultSysMsg where
  pre := fun m => match m with
    | .req_req_1 i => L0_req_1.Spec.pre i
    | .req_req_1_2 i => L0_req_1_2.Spec.pre i
    | .req_req_2 i => L0_req_2.Spec.pre i
    | .req_req_2_2 i => L0_req_2_2.Spec.pre i
    | .req_req_3 i => L0_req_3.Spec.pre i
    | .req_req_3_2 i => L0_req_3_2.Spec.pre i
    | .req_req_4 i => L0_req_4.Spec.pre i
    | .req_req_4_2 i => L0_req_4_2.Spec.pre i
    | .req_req_4_3 i => L0_req_4_3.Spec.pre i
    | .req_req_5 i => L0_req_5.Spec.pre i
    | .req_req_5_2 i => L0_req_5_2.Spec.pre i
    | .req_req_6_2 i => L0_req_6_2.Spec.pre i
    | .req_req_6_3 i => L0_req_6_3.Spec.pre i
    | .req_req_7_2 i => L0_req_7_2.Spec.pre i
    | .req_req_7_3 i => L0_req_7_3.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_req_1 i => ∃ o, m' = .res_req_1 o ∧ L0_req_1.Spec.post i o
    | .req_req_1_2 i => ∃ o, m' = .res_req_1_2 o ∧ L0_req_1_2.Spec.post i o
    | .req_req_2 i => ∃ o, m' = .res_req_2 o ∧ L0_req_2.Spec.post i o
    | .req_req_2_2 i => ∃ o, m' = .res_req_2_2 o ∧ L0_req_2_2.Spec.post i o
    | .req_req_3 i => ∃ o, m' = .res_req_3 o ∧ L0_req_3.Spec.post i o
    | .req_req_3_2 i => ∃ o, m' = .res_req_3_2 o ∧ L0_req_3_2.Spec.post i o
    | .req_req_4 i => ∃ o, m' = .res_req_4 o ∧ L0_req_4.Spec.post i o
    | .req_req_4_2 i => ∃ o, m' = .res_req_4_2 o ∧ L0_req_4_2.Spec.post i o
    | .req_req_4_3 i => ∃ o, m' = .res_req_4_3 o ∧ L0_req_4_3.Spec.post i o
    | .req_req_5 i => ∃ o, m' = .res_req_5 o ∧ L0_req_5.Spec.post i o
    | .req_req_5_2 i => ∃ o, m' = .res_req_5_2 o ∧ L0_req_5_2.Spec.post i o
    | .req_req_6_2 i => ∃ o, m' = .res_req_6_2 o ∧ L0_req_6_2.Spec.post i o
    | .req_req_6_3 i => ∃ o, m' = .res_req_6_3 o ∧ L0_req_6_3.Spec.post i o
    | .req_req_7_2 i => ∃ o, m' = .res_req_7_2 o ∧ L0_req_7_2.Spec.post i o
    | .req_req_7_3 i => ∃ o, m' = .res_req_7_3 o ∧ L0_req_7_3.Spec.post i o
    | _ => False

-- ===== component Site =====

def Site_pre_req_2 (i : L0_req_2.Input) : Prop := i.sites.length > 0
def Site_post_req_2 (i : L0_req_2.Input) (o : L0_req_2.Output) : Prop := 
  o.sites.length = i.sites.length ∧
  (∀ s, s ∈ i.sites → s ∈ o.sites) ∧
  (∀ s, s ∈ o.sites → s ∈ i.sites)

def Site_pre_req_2_2 (i : L0_req_2_2.Input) : Prop := true
def Site_post_req_2_2 (i : L0_req_2_2.Input) (o : L0_req_2_2.Output) : Prop := o.updated = true

def Site_pre_req_5_2 (i : L0_req_5_2.Input) : Prop := i.query ≠ ""
def Site_post_req_5_2 (i : L0_req_5_2.Input) (o : L0_req_5_2.Output) : Prop := 
  (∀ it ∈ o.results, it.name ≠ "" ∧ 0 < it.length ∧ it.datePosted ≠ "" ∧ it.link ≠ "") ∧
  (∀ it ∈ o.results, it.name = i.query) ∧
  o.results.length ≤ 100 ∧
  (∀ it ∈ o.results, ∃ site ∈ i.sites, it.link.contains site)

def Site_pre_req_6_2 (i : L0_req_6_2.Input) : Prop := i.query ≠ ""
def Site_post_req_6_2 (i : L0_req_6_2.Input) (o : L0_req_6_2.Output) : Prop := 
  (∀ it ∈ o.results, it ∈ i.sites ∧ it.showName ≠ "" ∧ it.episodeName ≠ "" ∧ it.link ≠ "") ∧
  (o.results.length ≤ 100 → ∀ it ∈ i.sites, it.showName ≠ "" ∧ it.episodeName ≠ "" ∧ it.link ≠ "" → it ∈ o.results)

/-- Component Site: owns REQ-2, REQ-2#2, REQ-5#2, REQ-6#2. -/
def SiteContract : Contract ResultSysMsg ResultSysMsg where
  pre := fun m => match m with
    | .req_req_1 i => L0_req_1.Spec.pre i
    | .req_req_1_2 i => L0_req_1_2.Spec.pre i
    | .req_req_2 i => Site_pre_req_2 i
    | .req_req_2_2 i => Site_pre_req_2_2 i
    | .req_req_3 i => L0_req_3.Spec.pre i
    | .req_req_3_2 i => L0_req_3_2.Spec.pre i
    | .req_req_4 i => L0_req_4.Spec.pre i
    | .req_req_4_2 i => L0_req_4_2.Spec.pre i
    | .req_req_4_3 i => L0_req_4_3.Spec.pre i
    | .req_req_5 i => L0_req_5.Spec.pre i
    | .req_req_5_2 i => Site_pre_req_5_2 i
    | .req_req_6_2 i => Site_pre_req_6_2 i
    | .req_req_6_3 i => L0_req_6_3.Spec.pre i
    | .req_req_7_2 i => L0_req_7_2.Spec.pre i
    | .req_req_7_3 i => L0_req_7_3.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_req_2 i => ∃ o, m' = .res_req_2 o ∧ Site_post_req_2 i o
    | .req_req_2_2 i => ∃ o, m' = .res_req_2_2 o ∧ Site_post_req_2_2 i o
    | .req_req_5_2 i => ∃ o, m' = .res_req_5_2 o ∧ Site_post_req_5_2 i o
    | .req_req_6_2 i => ∃ o, m' = .res_req_6_2 o ∧ Site_post_req_6_2 i o
    | _ => m' = m

theorem trace_pre_Site_req_2 : ∀ i : L0_req_2.Input, L0_req_2.Spec.pre i → Site_pre_req_2 i := by
  intros
  first
  | (simp_all [Site_pre_req_2, Site_post_req_2, L0_req_2.Spec, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; done)
  | (simp_all [Site_pre_req_2, Site_post_req_2, L0_req_2.Spec, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; omega)
  | (simp_all [Site_pre_req_2, Site_post_req_2, L0_req_2.Spec, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; decide)
  | (simp_all [Site_pre_req_2, Site_post_req_2, L0_req_2.Spec, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; grind)
  | (unfold Site_pre_req_2 Site_post_req_2 at *; simp_all; done)
  | (simp_all [Site_pre_req_2, Site_post_req_2, L0_req_2.Spec, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2])

theorem trace_post_Site_req_2 : ∀ (i : L0_req_2.Input) (o : L0_req_2.Output), L0_req_2.Spec.pre i → Site_post_req_2 i o → L0_req_2.Spec.post i o := by
  intros
  first
  | (simp_all [Site_pre_req_2, Site_post_req_2, L0_req_2.Spec, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; done)
  | (simp_all [Site_pre_req_2, Site_post_req_2, L0_req_2.Spec, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; omega)
  | (simp_all [Site_pre_req_2, Site_post_req_2, L0_req_2.Spec, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; decide)
  | (simp_all [Site_pre_req_2, Site_post_req_2, L0_req_2.Spec, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; grind)
  | (unfold Site_pre_req_2 Site_post_req_2 at *; simp_all; done)
  | (simp_all [Site_pre_req_2, Site_post_req_2, L0_req_2.Spec, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2])

theorem trace_pre_Site_req_2_2 : ∀ i : L0_req_2_2.Input, L0_req_2_2.Spec.pre i → Site_pre_req_2_2 i := by
  intros
  first
  | (simp_all [Site_pre_req_2_2, Site_post_req_2_2, L0_req_2_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; done)
  | (simp_all [Site_pre_req_2_2, Site_post_req_2_2, L0_req_2_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; omega)
  | (simp_all [Site_pre_req_2_2, Site_post_req_2_2, L0_req_2_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; decide)
  | (simp_all [Site_pre_req_2_2, Site_post_req_2_2, L0_req_2_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; grind)
  | (unfold Site_pre_req_2_2 Site_post_req_2_2 at *; simp_all; done)
  | (simp_all [Site_pre_req_2_2, Site_post_req_2_2, L0_req_2_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2])

theorem trace_post_Site_req_2_2 : ∀ (i : L0_req_2_2.Input) (o : L0_req_2_2.Output), L0_req_2_2.Spec.pre i → Site_post_req_2_2 i o → L0_req_2_2.Spec.post i o := by
  intros
  first
  | (simp_all [Site_pre_req_2_2, Site_post_req_2_2, L0_req_2_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; done)
  | (simp_all [Site_pre_req_2_2, Site_post_req_2_2, L0_req_2_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; omega)
  | (simp_all [Site_pre_req_2_2, Site_post_req_2_2, L0_req_2_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; decide)
  | (simp_all [Site_pre_req_2_2, Site_post_req_2_2, L0_req_2_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2]; grind)
  | (unfold Site_pre_req_2_2 Site_post_req_2_2 at *; simp_all; done)
  | (simp_all [Site_pre_req_2_2, Site_post_req_2_2, L0_req_2_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_5_2, Site_post_req_5_2, Site_pre_req_6_2, Site_post_req_6_2])

theorem trace_pre_Site_req_5_2 : ∀ i : L0_req_5_2.Input, L0_req_5_2.Spec.pre i → Site_pre_req_5_2 i := by
  intros
  first
  | (simp_all [Site_pre_req_5_2, Site_post_req_5_2, L0_req_5_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_6_2, Site_post_req_6_2]; done)
  | (simp_all [Site_pre_req_5_2, Site_post_req_5_2, L0_req_5_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_6_2, Site_post_req_6_2]; omega)
  | (simp_all [Site_pre_req_5_2, Site_post_req_5_2, L0_req_5_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_6_2, Site_post_req_6_2]; decide)
  | (simp_all [Site_pre_req_5_2, Site_post_req_5_2, L0_req_5_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_6_2, Site_post_req_6_2]; grind)
  | (unfold Site_pre_req_5_2 Site_post_req_5_2 at *; simp_all; done)
  | (simp_all [Site_pre_req_5_2, Site_post_req_5_2, L0_req_5_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_6_2, Site_post_req_6_2])

theorem trace_post_Site_req_5_2 : ∀ (i : L0_req_5_2.Input) (o : L0_req_5_2.Output), L0_req_5_2.Spec.pre i → Site_post_req_5_2 i o → L0_req_5_2.Spec.post i o := by
  intros
  first
  | (simp_all [Site_pre_req_5_2, Site_post_req_5_2, L0_req_5_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_6_2, Site_post_req_6_2]; done)
  | (simp_all [Site_pre_req_5_2, Site_post_req_5_2, L0_req_5_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_6_2, Site_post_req_6_2]; omega)
  | (simp_all [Site_pre_req_5_2, Site_post_req_5_2, L0_req_5_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_6_2, Site_post_req_6_2]; decide)
  | (simp_all [Site_pre_req_5_2, Site_post_req_5_2, L0_req_5_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_6_2, Site_post_req_6_2]; grind)
  | (unfold Site_pre_req_5_2 Site_post_req_5_2 at *; simp_all; done)
  | (simp_all [Site_pre_req_5_2, Site_post_req_5_2, L0_req_5_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_6_2, Site_post_req_6_2])

theorem trace_pre_Site_req_6_2 : ∀ i : L0_req_6_2.Input, L0_req_6_2.Spec.pre i → Site_pre_req_6_2 i := by
  intros
  first
  | (simp_all [Site_pre_req_6_2, Site_post_req_6_2, L0_req_6_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2]; done)
  | (simp_all [Site_pre_req_6_2, Site_post_req_6_2, L0_req_6_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2]; omega)
  | (simp_all [Site_pre_req_6_2, Site_post_req_6_2, L0_req_6_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2]; decide)
  | (simp_all [Site_pre_req_6_2, Site_post_req_6_2, L0_req_6_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2]; grind)
  | (unfold Site_pre_req_6_2 Site_post_req_6_2 at *; simp_all; done)
  | (simp_all [Site_pre_req_6_2, Site_post_req_6_2, L0_req_6_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2])

theorem trace_post_Site_req_6_2 : ∀ (i : L0_req_6_2.Input) (o : L0_req_6_2.Output), L0_req_6_2.Spec.pre i → Site_post_req_6_2 i o → L0_req_6_2.Spec.post i o := by
  intros
  first
  | (simp_all [Site_pre_req_6_2, Site_post_req_6_2, L0_req_6_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2]; done)
  | (simp_all [Site_pre_req_6_2, Site_post_req_6_2, L0_req_6_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2]; omega)
  | (simp_all [Site_pre_req_6_2, Site_post_req_6_2, L0_req_6_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2]; decide)
  | (simp_all [Site_pre_req_6_2, Site_post_req_6_2, L0_req_6_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2]; grind)
  | (unfold Site_pre_req_6_2 Site_post_req_6_2 at *; simp_all; done)
  | (simp_all [Site_pre_req_6_2, Site_post_req_6_2, L0_req_6_2.Spec, Site_pre_req_2, Site_post_req_2, Site_pre_req_2_2, Site_post_req_2_2, Site_pre_req_5_2, Site_post_req_5_2])

-- ===== component Torrent =====

def Torrent_pre_req_1 (i : L0_req_1.Input) : Prop := i.query ≠ ""
def Torrent_post_req_1 (i : L0_req_1.Input) (o : L0_req_1.Output) : Prop := 
  (o.message = "No results were found." ↔ o.results = []) ∧
  (∀ r ∈ o.results, r = i.query) ∧
  (i.streaming ∨ i.torrent) →
  (o.results.length ≤ 100) ∧
  (o.results.length > 0 ↔ o.message = "")

def Torrent_pre_req_3 (i : L0_req_3.Input) : Prop := i.query ≠ ""
def Torrent_post_req_3 (i : L0_req_3.Input) (o : L0_req_3.Output) : Prop := 
  (o.results.length = 0 ↔ i.includeTorrent = false) ∧
  (o.results.length > 0 ↔ i.includeTorrent = true)

def Torrent_pre_req_4 (i : L0_req_4.Input) : Prop := i.query ≠ ""
def Torrent_post_req_4 (i : L0_req_4.Input) (o : L0_req_4.Output) : Prop := 
  (∀ it ∈ o.torrents, it ∈ i.torrents ∧ it.seed ≠ 0 ∧ it.peer ≠ 0 ∧ it.size ≠ 0 ∧
   it.date ≠ "" ∧ it.link ≠ "") ∧
  o.torrents.length ≤ 100 ∧
  (o.torrents = [] ↔ i.query = "")

def Torrent_pre_req_4_3 (i : L0_req_4_3.Input) : Prop := true
def Torrent_post_req_4_3 (i : L0_req_4_3.Input) (o : L0_req_4_3.Output) : Prop := 
  ∀ it ∈ o.results, it ∈ i.torrents ∧ it.seeds ≠ 0

/-- Component Torrent: owns REQ-1, REQ-3, REQ-4, REQ-4#3. -/
def TorrentContract : Contract ResultSysMsg ResultSysMsg where
  pre := fun m => match m with
    | .req_req_1 i => Torrent_pre_req_1 i
    | .req_req_1_2 i => L0_req_1_2.Spec.pre i
    | .req_req_2 i => L0_req_2.Spec.pre i
    | .req_req_2_2 i => L0_req_2_2.Spec.pre i
    | .req_req_3 i => Torrent_pre_req_3 i
    | .req_req_3_2 i => L0_req_3_2.Spec.pre i
    | .req_req_4 i => Torrent_pre_req_4 i
    | .req_req_4_2 i => L0_req_4_2.Spec.pre i
    | .req_req_4_3 i => Torrent_pre_req_4_3 i
    | .req_req_5 i => L0_req_5.Spec.pre i
    | .req_req_5_2 i => L0_req_5_2.Spec.pre i
    | .req_req_6_2 i => L0_req_6_2.Spec.pre i
    | .req_req_6_3 i => L0_req_6_3.Spec.pre i
    | .req_req_7_2 i => L0_req_7_2.Spec.pre i
    | .req_req_7_3 i => L0_req_7_3.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_req_1 i => ∃ o, m' = .res_req_1 o ∧ Torrent_post_req_1 i o
    | .req_req_3 i => ∃ o, m' = .res_req_3 o ∧ Torrent_post_req_3 i o
    | .req_req_4 i => ∃ o, m' = .res_req_4 o ∧ Torrent_post_req_4 i o
    | .req_req_4_3 i => ∃ o, m' = .res_req_4_3 o ∧ Torrent_post_req_4_3 i o
    | _ => m' = m

theorem trace_pre_Torrent_req_1 : ∀ i : L0_req_1.Input, L0_req_1.Spec.pre i → Torrent_pre_req_1 i := by
  intros
  first
  | (simp_all [Torrent_pre_req_1, Torrent_post_req_1, L0_req_1.Spec, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; done)
  | (simp_all [Torrent_pre_req_1, Torrent_post_req_1, L0_req_1.Spec, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; omega)
  | (simp_all [Torrent_pre_req_1, Torrent_post_req_1, L0_req_1.Spec, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; decide)
  | (simp_all [Torrent_pre_req_1, Torrent_post_req_1, L0_req_1.Spec, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; grind)
  | (unfold Torrent_pre_req_1 Torrent_post_req_1 at *; simp_all; done)
  | (simp_all [Torrent_pre_req_1, Torrent_post_req_1, L0_req_1.Spec, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3])

theorem trace_post_Torrent_req_1 : ∀ (i : L0_req_1.Input) (o : L0_req_1.Output), L0_req_1.Spec.pre i → Torrent_post_req_1 i o → L0_req_1.Spec.post i o := by
  intros
  first
  | (simp_all [Torrent_pre_req_1, Torrent_post_req_1, L0_req_1.Spec, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; done)
  | (simp_all [Torrent_pre_req_1, Torrent_post_req_1, L0_req_1.Spec, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; omega)
  | (simp_all [Torrent_pre_req_1, Torrent_post_req_1, L0_req_1.Spec, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; decide)
  | (simp_all [Torrent_pre_req_1, Torrent_post_req_1, L0_req_1.Spec, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; grind)
  | (unfold Torrent_pre_req_1 Torrent_post_req_1 at *; simp_all; done)
  | (simp_all [Torrent_pre_req_1, Torrent_post_req_1, L0_req_1.Spec, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3])

theorem trace_pre_Torrent_req_3 : ∀ i : L0_req_3.Input, L0_req_3.Spec.pre i → Torrent_pre_req_3 i := by
  intros
  first
  | (simp_all [Torrent_pre_req_3, Torrent_post_req_3, L0_req_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; done)
  | (simp_all [Torrent_pre_req_3, Torrent_post_req_3, L0_req_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; omega)
  | (simp_all [Torrent_pre_req_3, Torrent_post_req_3, L0_req_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; decide)
  | (simp_all [Torrent_pre_req_3, Torrent_post_req_3, L0_req_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; grind)
  | (unfold Torrent_pre_req_3 Torrent_post_req_3 at *; simp_all; done)
  | (simp_all [Torrent_pre_req_3, Torrent_post_req_3, L0_req_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3])

theorem trace_post_Torrent_req_3 : ∀ (i : L0_req_3.Input) (o : L0_req_3.Output), L0_req_3.Spec.pre i → Torrent_post_req_3 i o → L0_req_3.Spec.post i o := by
  intros
  first
  | (simp_all [Torrent_pre_req_3, Torrent_post_req_3, L0_req_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; done)
  | (simp_all [Torrent_pre_req_3, Torrent_post_req_3, L0_req_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; omega)
  | (simp_all [Torrent_pre_req_3, Torrent_post_req_3, L0_req_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; decide)
  | (simp_all [Torrent_pre_req_3, Torrent_post_req_3, L0_req_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3]; grind)
  | (unfold Torrent_pre_req_3 Torrent_post_req_3 at *; simp_all; done)
  | (simp_all [Torrent_pre_req_3, Torrent_post_req_3, L0_req_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_4, Torrent_post_req_4, Torrent_pre_req_4_3, Torrent_post_req_4_3])

theorem trace_pre_Torrent_req_4 : ∀ i : L0_req_4.Input, L0_req_4.Spec.pre i → Torrent_pre_req_4 i := by
  intros
  first
  | (simp_all [Torrent_pre_req_4, Torrent_post_req_4, L0_req_4.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4_3, Torrent_post_req_4_3]; done)
  | (simp_all [Torrent_pre_req_4, Torrent_post_req_4, L0_req_4.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4_3, Torrent_post_req_4_3]; omega)
  | (simp_all [Torrent_pre_req_4, Torrent_post_req_4, L0_req_4.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4_3, Torrent_post_req_4_3]; decide)
  | (simp_all [Torrent_pre_req_4, Torrent_post_req_4, L0_req_4.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4_3, Torrent_post_req_4_3]; grind)
  | (unfold Torrent_pre_req_4 Torrent_post_req_4 at *; simp_all; done)
  | (simp_all [Torrent_pre_req_4, Torrent_post_req_4, L0_req_4.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4_3, Torrent_post_req_4_3])

theorem trace_post_Torrent_req_4 : ∀ (i : L0_req_4.Input) (o : L0_req_4.Output), L0_req_4.Spec.pre i → Torrent_post_req_4 i o → L0_req_4.Spec.post i o := by
  intros
  first
  | (simp_all [Torrent_pre_req_4, Torrent_post_req_4, L0_req_4.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4_3, Torrent_post_req_4_3]; done)
  | (simp_all [Torrent_pre_req_4, Torrent_post_req_4, L0_req_4.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4_3, Torrent_post_req_4_3]; omega)
  | (simp_all [Torrent_pre_req_4, Torrent_post_req_4, L0_req_4.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4_3, Torrent_post_req_4_3]; decide)
  | (simp_all [Torrent_pre_req_4, Torrent_post_req_4, L0_req_4.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4_3, Torrent_post_req_4_3]; grind)
  | (unfold Torrent_pre_req_4 Torrent_post_req_4 at *; simp_all; done)
  | (simp_all [Torrent_pre_req_4, Torrent_post_req_4, L0_req_4.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4_3, Torrent_post_req_4_3])

theorem trace_pre_Torrent_req_4_3 : ∀ i : L0_req_4_3.Input, L0_req_4_3.Spec.pre i → Torrent_pre_req_4_3 i := by
  intros
  first
  | (simp_all [Torrent_pre_req_4_3, Torrent_post_req_4_3, L0_req_4_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4]; done)
  | (simp_all [Torrent_pre_req_4_3, Torrent_post_req_4_3, L0_req_4_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4]; omega)
  | (simp_all [Torrent_pre_req_4_3, Torrent_post_req_4_3, L0_req_4_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4]; decide)
  | (simp_all [Torrent_pre_req_4_3, Torrent_post_req_4_3, L0_req_4_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4]; grind)
  | (unfold Torrent_pre_req_4_3 Torrent_post_req_4_3 at *; simp_all; done)
  | (simp_all [Torrent_pre_req_4_3, Torrent_post_req_4_3, L0_req_4_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4])

theorem trace_post_Torrent_req_4_3 : ∀ (i : L0_req_4_3.Input) (o : L0_req_4_3.Output), L0_req_4_3.Spec.pre i → Torrent_post_req_4_3 i o → L0_req_4_3.Spec.post i o := by
  intros
  first
  | (simp_all [Torrent_pre_req_4_3, Torrent_post_req_4_3, L0_req_4_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4]; done)
  | (simp_all [Torrent_pre_req_4_3, Torrent_post_req_4_3, L0_req_4_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4]; omega)
  | (simp_all [Torrent_pre_req_4_3, Torrent_post_req_4_3, L0_req_4_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4]; decide)
  | (simp_all [Torrent_pre_req_4_3, Torrent_post_req_4_3, L0_req_4_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4]; grind)
  | (unfold Torrent_pre_req_4_3 Torrent_post_req_4_3 at *; simp_all; done)
  | (simp_all [Torrent_pre_req_4_3, Torrent_post_req_4_3, L0_req_4_3.Spec, Torrent_pre_req_1, Torrent_post_req_1, Torrent_pre_req_3, Torrent_post_req_3, Torrent_pre_req_4, Torrent_post_req_4])

-- ===== component Result =====

def Result_pre_req_1_2 (i : L0_req_1_2.Input) : Prop := i.query ≠ ""
def Result_post_req_1_2 (i : L0_req_1_2.Input) (o : L0_req_1_2.Output) : Prop := 
  (o.message = "No video results were found." ↔ o.videoResults = []) ∧
  (∀ v ∈ o.videoResults, v ∈ i.torrentResults ∧ v.contains i.query)

def Result_pre_req_3_2 (i : L0_req_3_2.Input) : Prop := i.query ≠ ""
def Result_post_req_3_2 (i : L0_req_3_2.Input) (o : L0_req_3_2.Output) : Prop := 
  (o.results.length = 0 ↔ i.includeHost = false) ∧
  (o.results.length > 0 → i.includeHost = true)

def Result_pre_req_4_2 (i : L0_req_4_2.Input) : Prop := i.query ≠ ""
def Result_post_req_4_2 (i : L0_req_4_2.Input) (o : L0_req_4_2.Output) : Prop := 
  (o.results.length = 0 ↔ i.includeVideoLinks = false) ∧
  (o.results.length > 0 → i.includeVideoLinks = true)

def Result_pre_req_5 (i : L0_req_5.Input) : Prop := i.query ≠ ""
def Result_post_req_5 (i : L0_req_5.Input) (o : L0_req_5.Output) : Prop := 
  (o.message = "No results were found for this search." ↔ o.results = []) ∧
  (∀ it ∈ o.results, it ∈ i.items ∧ it.contains i.query)

def Result_pre_req_6_3 (i : L0_req_6_3.Input) : Prop := true
def Result_post_req_6_3 (i : L0_req_6_3.Input) (o : L0_req_6_3.Output) : Prop := 
  o.results.length = 100

def Result_pre_req_7_2 (i : L0_req_7_2.Input) : Prop := i.query ≠ ""
def Result_post_req_7_2 (i : L0_req_7_2.Input) (o : L0_req_7_2.Output) : Prop := 
  (o.message = "No results were found for this search." ↔ o.results = []) ∧
  (∀ r ∈ o.results, r ∈ i.videos ∧ r.contains i.query) ∧
  o.results.length ≤ 100

def Result_pre_req_7_3 (i : L0_req_7_3.Input) : Prop := i.query ≠ ""
def Result_post_req_7_3 (i : L0_req_7_3.Input) (o : L0_req_7_3.Output) : Prop := 
  (∀ it ∈ o.results, it ∈ i.items ∧ 1 ≤ it.rating) ∧
  (o.message = "No results were found." ↔ o.results = []) ∧
  (∀ it ∈ o.results, it.name = i.query ∧ (i.includeArchive = true ∨ ¬it.source = "archive"))

/-- Component Result: owns REQ-1#2, REQ-3#2, REQ-4#2, REQ-5, REQ-6#3, REQ-7#2, REQ-7#3. -/
def ResultContract : Contract ResultSysMsg ResultSysMsg where
  pre := fun m => match m with
    | .req_req_1 i => L0_req_1.Spec.pre i
    | .req_req_1_2 i => Result_pre_req_1_2 i
    | .req_req_2 i => L0_req_2.Spec.pre i
    | .req_req_2_2 i => L0_req_2_2.Spec.pre i
    | .req_req_3 i => L0_req_3.Spec.pre i
    | .req_req_3_2 i => Result_pre_req_3_2 i
    | .req_req_4 i => L0_req_4.Spec.pre i
    | .req_req_4_2 i => Result_pre_req_4_2 i
    | .req_req_4_3 i => L0_req_4_3.Spec.pre i
    | .req_req_5 i => Result_pre_req_5 i
    | .req_req_5_2 i => L0_req_5_2.Spec.pre i
    | .req_req_6_2 i => L0_req_6_2.Spec.pre i
    | .req_req_6_3 i => Result_pre_req_6_3 i
    | .req_req_7_2 i => Result_pre_req_7_2 i
    | .req_req_7_3 i => Result_pre_req_7_3 i
    | _ => True
  post := fun m m' => match m with
    | .req_req_1_2 i => ∃ o, m' = .res_req_1_2 o ∧ Result_post_req_1_2 i o
    | .req_req_3_2 i => ∃ o, m' = .res_req_3_2 o ∧ Result_post_req_3_2 i o
    | .req_req_4_2 i => ∃ o, m' = .res_req_4_2 o ∧ Result_post_req_4_2 i o
    | .req_req_5 i => ∃ o, m' = .res_req_5 o ∧ Result_post_req_5 i o
    | .req_req_6_3 i => ∃ o, m' = .res_req_6_3 o ∧ Result_post_req_6_3 i o
    | .req_req_7_2 i => ∃ o, m' = .res_req_7_2 o ∧ Result_post_req_7_2 i o
    | .req_req_7_3 i => ∃ o, m' = .res_req_7_3 o ∧ Result_post_req_7_3 i o
    | _ => m' = m

theorem trace_pre_Result_req_1_2 : ∀ i : L0_req_1_2.Input, L0_req_1_2.Spec.pre i → Result_pre_req_1_2 i := by
  intros
  first
  | (simp_all [Result_pre_req_1_2, Result_post_req_1_2, L0_req_1_2.Spec, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; done)
  | (simp_all [Result_pre_req_1_2, Result_post_req_1_2, L0_req_1_2.Spec, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; omega)
  | (simp_all [Result_pre_req_1_2, Result_post_req_1_2, L0_req_1_2.Spec, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; decide)
  | (simp_all [Result_pre_req_1_2, Result_post_req_1_2, L0_req_1_2.Spec, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; grind)
  | (unfold Result_pre_req_1_2 Result_post_req_1_2 at *; simp_all; done)
  | (simp_all [Result_pre_req_1_2, Result_post_req_1_2, L0_req_1_2.Spec, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3])

theorem trace_post_Result_req_1_2 : ∀ (i : L0_req_1_2.Input) (o : L0_req_1_2.Output), L0_req_1_2.Spec.pre i → Result_post_req_1_2 i o → L0_req_1_2.Spec.post i o := by
  intros
  first
  | (simp_all [Result_pre_req_1_2, Result_post_req_1_2, L0_req_1_2.Spec, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; done)
  | (simp_all [Result_pre_req_1_2, Result_post_req_1_2, L0_req_1_2.Spec, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; omega)
  | (simp_all [Result_pre_req_1_2, Result_post_req_1_2, L0_req_1_2.Spec, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; decide)
  | (simp_all [Result_pre_req_1_2, Result_post_req_1_2, L0_req_1_2.Spec, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; grind)
  | (unfold Result_pre_req_1_2 Result_post_req_1_2 at *; simp_all; done)
  | (simp_all [Result_pre_req_1_2, Result_post_req_1_2, L0_req_1_2.Spec, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3])

theorem trace_pre_Result_req_3_2 : ∀ i : L0_req_3_2.Input, L0_req_3_2.Spec.pre i → Result_pre_req_3_2 i := by
  intros
  first
  | (simp_all [Result_pre_req_3_2, Result_post_req_3_2, L0_req_3_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; done)
  | (simp_all [Result_pre_req_3_2, Result_post_req_3_2, L0_req_3_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; omega)
  | (simp_all [Result_pre_req_3_2, Result_post_req_3_2, L0_req_3_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; decide)
  | (simp_all [Result_pre_req_3_2, Result_post_req_3_2, L0_req_3_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; grind)
  | (unfold Result_pre_req_3_2 Result_post_req_3_2 at *; simp_all; done)
  | (simp_all [Result_pre_req_3_2, Result_post_req_3_2, L0_req_3_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3])

theorem trace_post_Result_req_3_2 : ∀ (i : L0_req_3_2.Input) (o : L0_req_3_2.Output), L0_req_3_2.Spec.pre i → Result_post_req_3_2 i o → L0_req_3_2.Spec.post i o := by
  intros
  first
  | (simp_all [Result_pre_req_3_2, Result_post_req_3_2, L0_req_3_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; done)
  | (simp_all [Result_pre_req_3_2, Result_post_req_3_2, L0_req_3_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; omega)
  | (simp_all [Result_pre_req_3_2, Result_post_req_3_2, L0_req_3_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; decide)
  | (simp_all [Result_pre_req_3_2, Result_post_req_3_2, L0_req_3_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; grind)
  | (unfold Result_pre_req_3_2 Result_post_req_3_2 at *; simp_all; done)
  | (simp_all [Result_pre_req_3_2, Result_post_req_3_2, L0_req_3_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3])

theorem trace_pre_Result_req_4_2 : ∀ i : L0_req_4_2.Input, L0_req_4_2.Spec.pre i → Result_pre_req_4_2 i := by
  intros
  first
  | (simp_all [Result_pre_req_4_2, Result_post_req_4_2, L0_req_4_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; done)
  | (simp_all [Result_pre_req_4_2, Result_post_req_4_2, L0_req_4_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; omega)
  | (simp_all [Result_pre_req_4_2, Result_post_req_4_2, L0_req_4_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; decide)
  | (simp_all [Result_pre_req_4_2, Result_post_req_4_2, L0_req_4_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; grind)
  | (unfold Result_pre_req_4_2 Result_post_req_4_2 at *; simp_all; done)
  | (simp_all [Result_pre_req_4_2, Result_post_req_4_2, L0_req_4_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3])

theorem trace_post_Result_req_4_2 : ∀ (i : L0_req_4_2.Input) (o : L0_req_4_2.Output), L0_req_4_2.Spec.pre i → Result_post_req_4_2 i o → L0_req_4_2.Spec.post i o := by
  intros
  first
  | (simp_all [Result_pre_req_4_2, Result_post_req_4_2, L0_req_4_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; done)
  | (simp_all [Result_pre_req_4_2, Result_post_req_4_2, L0_req_4_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; omega)
  | (simp_all [Result_pre_req_4_2, Result_post_req_4_2, L0_req_4_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; decide)
  | (simp_all [Result_pre_req_4_2, Result_post_req_4_2, L0_req_4_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; grind)
  | (unfold Result_pre_req_4_2 Result_post_req_4_2 at *; simp_all; done)
  | (simp_all [Result_pre_req_4_2, Result_post_req_4_2, L0_req_4_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3])

theorem trace_pre_Result_req_5 : ∀ i : L0_req_5.Input, L0_req_5.Spec.pre i → Result_pre_req_5 i := by
  intros
  first
  | (simp_all [Result_pre_req_5, Result_post_req_5, L0_req_5.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; done)
  | (simp_all [Result_pre_req_5, Result_post_req_5, L0_req_5.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; omega)
  | (simp_all [Result_pre_req_5, Result_post_req_5, L0_req_5.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; decide)
  | (simp_all [Result_pre_req_5, Result_post_req_5, L0_req_5.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; grind)
  | (unfold Result_pre_req_5 Result_post_req_5 at *; simp_all; done)
  | (simp_all [Result_pre_req_5, Result_post_req_5, L0_req_5.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3])

theorem trace_post_Result_req_5 : ∀ (i : L0_req_5.Input) (o : L0_req_5.Output), L0_req_5.Spec.pre i → Result_post_req_5 i o → L0_req_5.Spec.post i o := by
  intros
  first
  | (simp_all [Result_pre_req_5, Result_post_req_5, L0_req_5.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; done)
  | (simp_all [Result_pre_req_5, Result_post_req_5, L0_req_5.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; omega)
  | (simp_all [Result_pre_req_5, Result_post_req_5, L0_req_5.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; decide)
  | (simp_all [Result_pre_req_5, Result_post_req_5, L0_req_5.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; grind)
  | (unfold Result_pre_req_5 Result_post_req_5 at *; simp_all; done)
  | (simp_all [Result_pre_req_5, Result_post_req_5, L0_req_5.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3])

theorem trace_pre_Result_req_6_3 : ∀ i : L0_req_6_3.Input, L0_req_6_3.Spec.pre i → Result_pre_req_6_3 i := by
  intros
  first
  | (simp_all [Result_pre_req_6_3, Result_post_req_6_3, L0_req_6_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; done)
  | (simp_all [Result_pre_req_6_3, Result_post_req_6_3, L0_req_6_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; omega)
  | (simp_all [Result_pre_req_6_3, Result_post_req_6_3, L0_req_6_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; decide)
  | (simp_all [Result_pre_req_6_3, Result_post_req_6_3, L0_req_6_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; grind)
  | (unfold Result_pre_req_6_3 Result_post_req_6_3 at *; simp_all; done)
  | (simp_all [Result_pre_req_6_3, Result_post_req_6_3, L0_req_6_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3])

theorem trace_post_Result_req_6_3 : ∀ (i : L0_req_6_3.Input) (o : L0_req_6_3.Output), L0_req_6_3.Spec.pre i → Result_post_req_6_3 i o → L0_req_6_3.Spec.post i o := by
  intros
  first
  | (simp_all [Result_pre_req_6_3, Result_post_req_6_3, L0_req_6_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; done)
  | (simp_all [Result_pre_req_6_3, Result_post_req_6_3, L0_req_6_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; omega)
  | (simp_all [Result_pre_req_6_3, Result_post_req_6_3, L0_req_6_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; decide)
  | (simp_all [Result_pre_req_6_3, Result_post_req_6_3, L0_req_6_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3]; grind)
  | (unfold Result_pre_req_6_3 Result_post_req_6_3 at *; simp_all; done)
  | (simp_all [Result_pre_req_6_3, Result_post_req_6_3, L0_req_6_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_7_2, Result_post_req_7_2, Result_pre_req_7_3, Result_post_req_7_3])

theorem trace_pre_Result_req_7_2 : ∀ i : L0_req_7_2.Input, L0_req_7_2.Spec.pre i → Result_pre_req_7_2 i := by
  intros
  first
  | (simp_all [Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_3, Result_post_req_7_3]; done)
  | (simp_all [Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_3, Result_post_req_7_3]; omega)
  | (simp_all [Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_3, Result_post_req_7_3]; decide)
  | (simp_all [Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_3, Result_post_req_7_3]; grind)
  | (unfold Result_pre_req_7_2 Result_post_req_7_2 at *; simp_all; done)
  | (simp_all [Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_3, Result_post_req_7_3])

theorem trace_post_Result_req_7_2 : ∀ (i : L0_req_7_2.Input) (o : L0_req_7_2.Output), L0_req_7_2.Spec.pre i → Result_post_req_7_2 i o → L0_req_7_2.Spec.post i o := by
  intros
  first
  | (simp_all [Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_3, Result_post_req_7_3]; done)
  | (simp_all [Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_3, Result_post_req_7_3]; omega)
  | (simp_all [Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_3, Result_post_req_7_3]; decide)
  | (simp_all [Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_3, Result_post_req_7_3]; grind)
  | (unfold Result_pre_req_7_2 Result_post_req_7_2 at *; simp_all; done)
  | (simp_all [Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_2.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_3, Result_post_req_7_3])

theorem trace_pre_Result_req_7_3 : ∀ i : L0_req_7_3.Input, L0_req_7_3.Spec.pre i → Result_pre_req_7_3 i := by
  intros
  first
  | (simp_all [Result_pre_req_7_3, Result_post_req_7_3, L0_req_7_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_3.Wanted]; done)
  | (simp_all [Result_pre_req_7_3, Result_post_req_7_3, L0_req_7_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_3.Wanted]; omega)
  | (simp_all [Result_pre_req_7_3, Result_post_req_7_3, L0_req_7_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_3.Wanted]; decide)
  | (simp_all [Result_pre_req_7_3, Result_post_req_7_3, L0_req_7_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_3.Wanted]; grind)
  | (unfold Result_pre_req_7_3 Result_post_req_7_3 at *; simp_all; done)
  | (simp_all [Result_pre_req_7_3, Result_post_req_7_3, L0_req_7_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_3.Wanted])

theorem trace_post_Result_req_7_3 : ∀ (i : L0_req_7_3.Input) (o : L0_req_7_3.Output), L0_req_7_3.Spec.pre i → Result_post_req_7_3 i o → L0_req_7_3.Spec.post i o := by
  intros
  first
  | (simp_all [Result_pre_req_7_3, Result_post_req_7_3, L0_req_7_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_3.Wanted]; done)
  | (simp_all [Result_pre_req_7_3, Result_post_req_7_3, L0_req_7_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_3.Wanted]; omega)
  | (simp_all [Result_pre_req_7_3, Result_post_req_7_3, L0_req_7_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_3.Wanted]; decide)
  | (simp_all [Result_pre_req_7_3, Result_post_req_7_3, L0_req_7_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_3.Wanted]; grind)
  | (unfold Result_pre_req_7_3 Result_post_req_7_3 at *; simp_all; done)
  | (simp_all [Result_pre_req_7_3, Result_post_req_7_3, L0_req_7_3.Spec, Result_pre_req_1_2, Result_post_req_1_2, Result_pre_req_3_2, Result_post_req_3_2, Result_pre_req_4_2, Result_post_req_4_2, Result_pre_req_5, Result_post_req_5, Result_pre_req_6_3, Result_post_req_6_3, Result_pre_req_7_2, Result_post_req_7_2, L0_req_7_3.Wanted])

theorem po1_Site_Torrent : Contract.Compatible SiteContract TorrentContract := by
  intro m m' hpre hpost
  cases m with
  | req_req_1 i => cases hpost; exact trace_pre_Torrent_req_1 i hpre
  | res_req_1 o => cases hpost; exact trivial
  | req_req_1_2 i => cases hpost; exact hpre
  | res_req_1_2 o => cases hpost; exact trivial
  | req_req_2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_req_2 o => cases hpost; exact trivial
  | req_req_2_2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_req_2_2 o => cases hpost; exact trivial
  | req_req_3 i => cases hpost; exact trace_pre_Torrent_req_3 i hpre
  | res_req_3 o => cases hpost; exact trivial
  | req_req_3_2 i => cases hpost; exact hpre
  | res_req_3_2 o => cases hpost; exact trivial
  | req_req_4 i => cases hpost; exact trace_pre_Torrent_req_4 i hpre
  | res_req_4 o => cases hpost; exact trivial
  | req_req_4_2 i => cases hpost; exact hpre
  | res_req_4_2 o => cases hpost; exact trivial
  | req_req_4_3 i => cases hpost; exact trace_pre_Torrent_req_4_3 i hpre
  | res_req_4_3 o => cases hpost; exact trivial
  | req_req_5 i => cases hpost; exact hpre
  | res_req_5 o => cases hpost; exact trivial
  | req_req_5_2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_req_5_2 o => cases hpost; exact trivial
  | req_req_6_2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_req_6_2 o => cases hpost; exact trivial
  | req_req_6_3 i => cases hpost; exact hpre
  | res_req_6_3 o => cases hpost; exact trivial
  | req_req_7_2 i => cases hpost; exact hpre
  | res_req_7_2 o => cases hpost; exact trivial
  | req_req_7_3 i => cases hpost; exact hpre
  | res_req_7_3 o => cases hpost; exact trivial

theorem po1_Torrent_Result : Contract.Compatible TorrentContract ResultContract := by
  intro m m' hpre hpost
  cases m with
  | req_req_1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_req_1 o => cases hpost; exact trivial
  | req_req_1_2 i => cases hpost; exact trace_pre_Result_req_1_2 i hpre
  | res_req_1_2 o => cases hpost; exact trivial
  | req_req_2 i => cases hpost; exact hpre
  | res_req_2 o => cases hpost; exact trivial
  | req_req_2_2 i => cases hpost; exact hpre
  | res_req_2_2 o => cases hpost; exact trivial
  | req_req_3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_req_3 o => cases hpost; exact trivial
  | req_req_3_2 i => cases hpost; exact trace_pre_Result_req_3_2 i hpre
  | res_req_3_2 o => cases hpost; exact trivial
  | req_req_4 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_req_4 o => cases hpost; exact trivial
  | req_req_4_2 i => cases hpost; exact trace_pre_Result_req_4_2 i hpre
  | res_req_4_2 o => cases hpost; exact trivial
  | req_req_4_3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_req_4_3 o => cases hpost; exact trivial
  | req_req_5 i => cases hpost; exact trace_pre_Result_req_5 i hpre
  | res_req_5 o => cases hpost; exact trivial
  | req_req_5_2 i => cases hpost; exact hpre
  | res_req_5_2 o => cases hpost; exact trivial
  | req_req_6_2 i => cases hpost; exact hpre
  | res_req_6_2 o => cases hpost; exact trivial
  | req_req_6_3 i => cases hpost; exact trace_pre_Result_req_6_3 i hpre
  | res_req_6_3 o => cases hpost; exact trivial
  | req_req_7_2 i => cases hpost; exact trace_pre_Result_req_7_2 i hpre
  | res_req_7_2 o => cases hpost; exact trivial
  | req_req_7_3 i => cases hpost; exact trace_pre_Result_req_7_3 i hpre
  | res_req_7_3 o => cases hpost; exact trivial

theorem po2_ResultSys : Contract.Refines (((SiteContract).seq TorrentContract).seq ResultContract) ResultSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_req_1 i => exact h
    | res_req_1 o => cases h
    | req_req_1_2 i => exact h
    | res_req_1_2 o => cases h
    | req_req_2 i => exact trace_pre_Site_req_2 i h
    | res_req_2 o => cases h
    | req_req_2_2 i => exact trace_pre_Site_req_2_2 i h
    | res_req_2_2 o => cases h
    | req_req_3 i => exact h
    | res_req_3 o => cases h
    | req_req_3_2 i => exact h
    | res_req_3_2 o => cases h
    | req_req_4 i => exact h
    | res_req_4 o => cases h
    | req_req_4_2 i => exact h
    | res_req_4_2 o => cases h
    | req_req_4_3 i => exact h
    | res_req_4_3 o => cases h
    | req_req_5 i => exact h
    | res_req_5 o => cases h
    | req_req_5_2 i => exact trace_pre_Site_req_5_2 i h
    | res_req_5_2 o => cases h
    | req_req_6_2 i => exact trace_pre_Site_req_6_2 i h
    | res_req_6_2 o => cases h
    | req_req_6_3 i => exact h
    | res_req_6_3 o => cases h
    | req_req_7_2 i => exact h
    | res_req_7_2 o => cases h
    | req_req_7_3 i => exact h
    | res_req_7_3 o => cases h
  · intro m z hpre h
    obtain ⟨y2, ⟨y1, h1, h2⟩, h3⟩ := h
    cases m with
    | req_req_1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Torrent_req_1 i o hpre h2⟩
    | res_req_1 o => cases hpre
    | req_req_1_2 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3
      exact Exists.intro _ ⟨rfl, trace_post_Result_req_1_2 i o hpre h3⟩
    | res_req_1_2 o => cases hpre
    | req_req_2 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Site_req_2 i o hpre h1⟩
    | res_req_2 o => cases hpre
    | req_req_2_2 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Site_req_2_2 i o hpre h1⟩
    | res_req_2_2 o => cases hpre
    | req_req_3 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Torrent_req_3 i o hpre h2⟩
    | res_req_3 o => cases hpre
    | req_req_3_2 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3
      exact Exists.intro _ ⟨rfl, trace_post_Result_req_3_2 i o hpre h3⟩
    | res_req_3_2 o => cases hpre
    | req_req_4 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Torrent_req_4 i o hpre h2⟩
    | res_req_4 o => cases hpre
    | req_req_4_2 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3
      exact Exists.intro _ ⟨rfl, trace_post_Result_req_4_2 i o hpre h3⟩
    | res_req_4_2 o => cases hpre
    | req_req_4_3 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Torrent_req_4_3 i o hpre h2⟩
    | res_req_4_3 o => cases hpre
    | req_req_5 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3
      exact Exists.intro _ ⟨rfl, trace_post_Result_req_5 i o hpre h3⟩
    | res_req_5 o => cases hpre
    | req_req_5_2 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Site_req_5_2 i o hpre h1⟩
    | res_req_5_2 o => cases hpre
    | req_req_6_2 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3
      exact Exists.intro _ ⟨rfl, trace_post_Site_req_6_2 i o hpre h1⟩
    | res_req_6_2 o => cases hpre
    | req_req_6_3 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3
      exact Exists.intro _ ⟨rfl, trace_post_Result_req_6_3 i o hpre h3⟩
    | res_req_6_3 o => cases hpre
    | req_req_7_2 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3
      exact Exists.intro _ ⟨rfl, trace_post_Result_req_7_2 i o hpre h3⟩
    | res_req_7_2 o => cases hpre
    | req_req_7_3 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3
      exact Exists.intro _ ⟨rfl, trace_post_Result_req_7_3 i o hpre h3⟩
    | res_req_7_3 o => cases hpre

theorem system_sound_ResultSys {f1 : ResultSysMsg → ResultSysMsg} {f2 : ResultSysMsg → ResultSysMsg} {f3 : ResultSysMsg → ResultSysMsg}
    (h1 : SiteContract.Satisfies f1)
    (h2 : TorrentContract.Satisfies f2)
    (h3 : ResultContract.Satisfies f3) :
    ResultSysSystemSpec.Satisfies (f3 ∘ (f2 ∘ f1)) :=
  Contract.system_sound (Contract.compat_seq po1_Site_Torrent po1_Torrent_Result) po2_ResultSys (Contract.seq_sound po1_Site_Torrent h1 h2) h3

def ResultSysSystemImpl : ResultSysMsg → ResultSysMsg := ResultImpl ∘ (TorrentImpl ∘ SiteImpl)

theorem system_sound_ResultSys_inst : ResultSysSystemSpec.Satisfies ResultSysSystemImpl :=
  system_sound_ResultSys SiteImpl_ok TorrentImpl_ok ResultImpl_ok
