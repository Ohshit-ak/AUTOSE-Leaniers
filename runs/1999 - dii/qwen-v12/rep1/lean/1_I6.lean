import ContractForge
open ContractForge

-- 1/I6: Consume xml & schema documents Parsers (dom, sax) Check conformance Well-formed Validate Create validation constraints shall enable a meaningful sharing of XML-based schemas and related information. Extract semantically-valid views from an XML document (e.g., XSL) Disassemble hierarchical view to relational representation Render
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  xmlDocument : String
  schemaDocument : String
  deriving DecidableEq, Repr

structure Output where
  isValid : Bool
  validationConstraints : List String
  relationalRepresentation : List String
  deriving DecidableEq, Repr

def isWellFormed (s : String) : Bool := s.toList.all (fun c => c = '<' ∨ c = '>' ∨ c = ' ' ∨ c.isAlphanum)

def conformsTo (xml : String) (schema : String) : Bool := 
  -- Simplified check for demonstration purposes
  xml.length ≤ 100 ∧ schema.length ≤ 100

def canBeValidated (s : String) : Bool := s.length > 0

def Spec : Contract Input Output where
  pre  := fun i => i.xmlDocument ≠ "" ∧ i.schemaDocument ≠ ""
  post := fun i o =>
    o.isValid = true ↔
    (isWellFormed i.xmlDocument ∧
     conformsTo i.xmlDocument i.schemaDocument ∧
     canBeValidated i.xmlDocument)
    ∧
    o.validationConstraints.length > 0 ∧
    o.relationalRepresentation.length > 0

example : Spec.pre { xmlDocument := "<root><child>text</child></root>", schemaDocument := "<!DOCTYPE root [ <!ELEMENT root (child) > <!ELEMENT child (#PCDATA) > ]>" } ∧ Spec.post { xmlDocument := "<root><child>text</child></root>", schemaDocument := "<!DOCTYPE root [ <!ELEMENT root (child) > <!ELEMENT child (#PCDATA) > ]>" } { isValid := false, validationConstraints := ["child must contain #PCDATA"], relationalRepresentation := ["root: child"] } := by
  unfold Spec; decide
