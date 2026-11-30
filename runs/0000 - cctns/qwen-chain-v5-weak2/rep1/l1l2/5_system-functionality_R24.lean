import ContractForge
open ContractForge

-- 5/system-functionality/R24: The system should ensure high scalability and performance through: Use of cache for storing frequent data Use of AJAX based technology to improve user experience. Aggressive page loading to be considered based on the screen and estimate usage pattern Leverage Asynchronous HTTP socket capabilities of web server for scalability and performance Host all the static content (documents, images) on the web server The search results should be fetched from the database in batches of 10 or 20 maximum as configured within the application Display of records on the screen in batches/paged manner The search should fetch only the fields that need to be displayed to the user. Only when the user clicks on a particular record to view its further details should a query be fired to fetch the additional details for this particular record only A hierarchical cache should be configured and used for caching of results of most frequently used searches Database Indexes should be applied on the key columns used for searching

-- L0 spec

structure Input where
  screen : String
  usagePattern : String
  searchQuery : String
  searchFields : List String
  additionalDetails : String
  additionalDetailsFetched : Bool
  deriving DecidableEq, Repr

structure Output where
  records : List String
  fetchedFields : List String
  additionalDetailsFetched : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.screen ≠ "" ∧ i.usagePattern ≠ "" ∧ i.searchQuery ≠ ""
  post := fun i o =>
    (o.records.length ≤ 20) ∧
    (o.fetchedFields.length ≤ 10) ∧
    (o.additionalDetailsFetched ↔ i.additionalDetailsFetched) ∧
    (i.searchFields.length = o.fetchedFields.length) ∧
    (o.records.length = (if i.additionalDetailsFetched then i.searchFields.length else 0)) ∧
    (List.Pairwise (fun a b => a.length ≤ b.length) o.records) ∧
    (List.Pairwise (fun a b => a.length ≤ b.length) o.fetchedFields)

example : Spec.pre { screen := "home", usagePattern := "high", searchQuery := "query", searchFields := ["field1", "field2"], additionalDetails := "details", additionalDetailsFetched := true } ∧
          Spec.post { screen := "home", usagePattern := "high", searchQuery := "query", searchFields := ["field1", "field2"], additionalDetails := "details", additionalDetailsFetched := true }
                    { records := ["record1", "record2"], fetchedFields := ["field1", "field2"], additionalDetailsFetched := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { records := if x.additionalDetailsFetched then x.searchFields else List.nil,
    fetchedFields := if x.additionalDetailsFetched then x.searchFields else List.nil,
    additionalDetailsFetched := decide (x.additionalDetailsFetched) }
