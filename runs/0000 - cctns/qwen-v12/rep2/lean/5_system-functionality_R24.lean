import ContractForge
open ContractForge

-- 5/system-functionality/R24: The system should ensure high scalability and performance through: Use of cache for storing frequent data Use of AJAX based technology to improve user experience. Aggressive page loading to be considered based on the screen and estimate usage pattern Leverage Asynchronous HTTP socket capabilities of web server for scalability and performance Host all the static content (documents, images) on the web server The search results should be fetched from the database in batches of 10 or 20 maximum as configured within the application Display of records on the screen in batches/paged manner The search should fetch only the fields that need to be displayed to the user. Only when the user clicks on a particular record to view its further details should a query be fired to fetch the additional details for this particular record only A hierarchical cache should be configured and used for caching of results of most frequently used searches Database Indexes should be applied on the key columns used for searching
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  screenType : String
  usagePattern : String
  searchQuery : String
  fieldsToDisplay : List String
  additionalDetails : String
  cacheLevel : Nat
  deriving DecidableEq, Repr

structure Output where
  results : List String
  additionalDetailsFetched : Bool
  cacheUsed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.screenType ≠ "" ∧ i.usagePattern ≠ "" ∧ i.searchQuery ≠ ""
  post := fun i o =>
    (o.results.length ≤ 20 ∧ o.additionalDetailsFetched = false ↔
      i.fieldsToDisplay.length ≤ 20 ∧ i.additionalDetails = "") ∧
    (o.results.length ≤ 20 ∧ o.additionalDetailsFetched = true ↔
      i.fieldsToDisplay.length > 20 ∧ i.additionalDetails ≠ "") ∧
    (o.cacheUsed = true ↔
      i.cacheLevel > 0 ∧
      (o.results.length ≤ 20 ∨ o.additionalDetailsFetched = true))

example : Spec.pre { screenType := "mobile", usagePattern := "high", searchQuery := "query", fieldsToDisplay := ["name", "source"], additionalDetails := "", cacheLevel := 2 } ∧ Spec.post { screenType := "mobile", usagePattern := "high", searchQuery := "query", fieldsToDisplay := ["name", "source"], additionalDetails := "", cacheLevel := 2 } { results := ["name", "source"], additionalDetailsFetched := false, cacheUsed := true } := by
  unfold Spec; decide
