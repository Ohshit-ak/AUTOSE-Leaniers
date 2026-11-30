import ContractForge
open ContractForge

-- REQ-6#2: Query to video link sites will retrieve the show's name, episode name and a link to the webpage itself.
-- compiles: True · rejects_bad_example: False · checked: False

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

example : Spec.pre { query := "Breaking Bad", sites := [{ showName := "Breaking Bad", episodeName := "Pilot", link := "http://example.com/pilot" },
                                                         { showName := "Breaking Bad", episodeName := "Ozymandias", link := "http://example.com/ozymandias" }] } ∧
          Spec.post { query := "Breaking Bad", sites := [{ showName := "Breaking Bad", episodeName := "Pilot", link := "http://example.com/pilot" },
                                                          { showName := "Breaking Bad", episodeName := "Ozymandias", link := "http://example.com/ozymandias" }] }
                    { results := [{ showName := "Breaking Bad", episodeName := "Pilot", link := "http://example.com/pilot" },
                                  { showName := "Breaking Bad", episodeName := "Ozymandias", link := "http://example.com/ozymandias" }] } := by
  unfold Spec; decide
