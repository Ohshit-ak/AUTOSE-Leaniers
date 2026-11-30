import ContractForge
open ContractForge

-- REQ-8: Results will be arranged in length/date/alphabetical order by clicking on the column headers.
-- compiles: False · rejects_bad_example: None · checked: False

structure Video where
  title   : String
  length  : Nat
  date    : Nat  -- in seconds since epoch
  deriving DecidableEq, Repr

structure Input where
  videos : List Video
  selected : String
  deriving DecidableEq, Repr

structure Output where
  videos : List Video
  deriving DecidableEq, Repr

def SortedBy (f : Video → Video → Bool) (vs : List Video) : List Video :=
  vs.sort fun a b => f a b

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.videos = SortedBy
    (fun a b => a.length < b.length) (SortedBy
    (fun a b => a.date < b.date) (SortedBy
    (fun a b => a.title < b.title) i.videos))

example : Spec.pre { videos := [{ title := "A", length := 10, date := 100 },
                                { title := "B", length := 20, date := 200 }],
                    selected := "title" } ∧
          Spec.post { videos := [{ title := "A", length := 10, date := 100 },
                                  { title := "B", length := 20, date := 200 }],
                      selected := "title" }
                    { videos := [{ title := "A", length := 10, date := 100 },
                                 { title := "B", length := 20, date := 200 }] } := by
  unfold Spec; decide
