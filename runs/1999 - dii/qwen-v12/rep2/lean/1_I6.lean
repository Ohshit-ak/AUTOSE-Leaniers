import ContractForge
open ContractForge

-- 1/I6: Consume xml & schema documents Parsers (dom, sax) Check conformance Well-formed Validate Create validation constraints shall enable a meaningful sharing of XML-based schemas and related information. Extract semantically-valid views from an XML document (e.g., XSL) Disassemble hierarchical view to relational representation Render
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  xmlDocument : String
  schemaDocument : String
  deriving DecidableEq, Repr

structure Output where
  wellFormed : Bool
  valid : Bool
  views : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.xmlDocument ≠ "" ∧ i.schemaDocument ≠ ""
  post := fun i o =>
    o.wellFormed = true ↔
      (i.xmlDocument.allWellFormed = true) ∧
    o.valid = true ↔
      (i.xmlDocument.allValid = true) ∧
    o.views.length > 0 ↔
      (i.xmlDocument.extractViews.any (fun v => v ≠ "") = true) ∧
    o.views.length ≤ 100 ∧
    List.Pairwise (fun a b => a.length ≤ b.length) o.views

example : Spec.pre { xmlDocument := "<root><child>text</child></root>", schemaDocument := "<!DOCTYPE root [ <!ELEMENT root (child) > <!ELEMENT child (#PCDATA) > ]>" } ∧
          Spec.post { xmlDocument := "<root><child>text</child></root>", schemaDocument := "<!DOCTYPE root [ <!ELEMENT root (child) > <!ELEMENT child (#PCDATA) > ]>" }
                     { wellFormed := true, valid := true, views := ["<root><child>text</child></root>"] } := by
  unfold Spec; decide
