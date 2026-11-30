import ContractForge
open ContractForge

-- REQ-6: Results will be arranged in size/date/alphabetical order by clicking on the column headers.
-- compiles: False · rejects_bad_example: None · checked: False

structure Torrent where
  size   : Nat
  date   : Nat
  name   : String
  deriving DecidableEq, Repr

structure Input where
  torrents : List Torrent
  selected : List String
  deriving DecidableEq, Repr

structure Output where
  torrents : List Torrent
  deriving DecidableEq, Repr

def SortedBy (f : Torrent → Nat) (ts : List Torrent) : List Torrent :=
  ts.sort fun a b => f a ≤ f b

def Spec : Contract Input Output where
  pre  := fun i => i.torrents.Nodup
  post := fun i o => o.torrents = SortedBy (fun t => t.size) i.torrents ∧
                     o.torrents = SortedBy (fun t => t.date) i.torrents ∧
                     o.torrents = SortedBy (fun t => t.name) i.torrents

example : Spec.pre { torrents := [{ size := 100, date := 2023, name := "file1" },
                                   { size := 200, date := 2022, name := "file2" }],
                     selected := ["size", "date", "name"] } ∧
          Spec.post { torrents := [{ size := 100, date := 2023, name := "file1" },
                                   { size := 200, date := 2022, name := "file2" }],
                      selected := ["size", "date", "name"] }
                    { torrents := [{ size := 100, date := 2023, name := "file1" },
                                   { size := 200, date := 2022, name := "file2" }] } := by
  unfold Spec; decide
