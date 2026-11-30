import ContractForge
open ContractForge

-- 5/system-functionality/R24: The system should ensure high scalability and performance through: Use of cache for storing frequent data Use of AJAX based technology to improve user experience. Aggressive page loading to be considered based on the screen and estimate usage pattern Leverage Asynchronous HTTP socket capabilities of web server for scalability and performance Host all the static content (documents, images) on the web server The search results should be fetched from the database in batches of 10 or 20 maximum as configured within the application Display of records on the screen in batches/paged manner The search should fetch only the fields that need to be displayed to the user. Only when the user clicks on a particular record to view its further details should a query be fired to fetch the additional details for this particular record only A hierarchical cache should be configured and used for caching of results of most frequently used searches Database Indexes should be applied on the key columns used for searching

-- L0 spec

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

-- L1 architecture (mode=chain, success=True)

structure Mid where
  results : List String
  additionalDetailsFetched : Bool
  cacheUsed : Bool
  cacheLevel : Nat
  deriving DecidableEq, Repr

def ComputeResultsContract : Contract Input Mid where
  pre  := fun i => i.screenType ≠ "" ∧ i.usagePattern ≠ "" ∧ i.searchQuery ≠ ""
  post := fun i m => ((m.results.length ≤ 20 ∧ m.additionalDetailsFetched = false ↔
                      i.fieldsToDisplay.length ≤ 20 ∧ i.additionalDetails = "") ∧
                     (m.results.length ≤ 20 ∧ m.additionalDetailsFetched = true ↔
                      i.fieldsToDisplay.length > 20 ∧ i.additionalDetails ≠ "") ∧
                     m.cacheUsed = false) ∧ m.cacheLevel = i.cacheLevel

def ProcessCacheContract : Contract Mid Output where
  pre  := fun m => m.cacheUsed = false
  post := fun m o => (o.results.length ≤ 20 ∧ o.additionalDetailsFetched = false ↔
                      m.results.length ≤ 20 ∧ m.additionalDetailsFetched = false) ∧
                     (o.results.length ≤ 20 ∧ o.additionalDetailsFetched = true ↔
                      m.results.length ≤ 20 ∧ m.additionalDetailsFetched = true) ∧
                     (o.cacheUsed = true ↔ m.cacheUsed = true) ∧
                     (o.cacheUsed = true ↔ m.cacheLevel > 0 ∧
                      (o.results.length ≤ 20 ∨ o.additionalDetailsFetched = true))



theorem po1 : Contract.Compatible ComputeResultsContract ProcessCacheContract := by
  discharge_po1 [ComputeResultsContract, ProcessCacheContract, Spec]

theorem po2 : Contract.Refines (ComputeResultsContract.seq ProcessCacheContract) Spec := by
  discharge_po2 [ComputeResultsContract, ProcessCacheContract, Spec]

-- L2 ComputeResultsContract (success=False)

def ComputeResultsContractImpl (x : Input) : Mid :=
  { results := if x.fieldsToDisplay.length ≤ 20 then x.fieldsToDisplay else List.take 20 x.fieldsToDisplay,
    additionalDetailsFetched := x.additionalDetails = "",
    cacheUsed := false,
    cacheLevel := x.cacheLevel }

-- L2 ProcessCacheContract (success=False)

def ProcessCacheContractImpl (x : Mid) : Output :=
  { results := x.results,
    additionalDetailsFetched := x.additionalDetailsFetched,
    cacheUsed := decide (x.cacheLevel > 0 ∧ (x.results.length ≤ 20 ∨ x.additionalDetailsFetched))
  }
