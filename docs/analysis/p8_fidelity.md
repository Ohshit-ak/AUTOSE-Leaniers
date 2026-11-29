# P8: do the specs say what the requirement says?

Three parts, all on stored data (L0 v11, `runs/*/qwen-v11/rep1`, accepted specs), no model:

1. **Grounding** (deterministic): are the spec's constants taken from the requirement? Below.
2. **Gold comparison** for 25 gamma j specs: `docs/analysis/p8_gold.md`.
3. **Fidelity review** of a 60-spec sample by two people: `docs/analysis/p8_fidelity.csv` with the rubric below;
   agreement with `python evaluation/kappa.py`.

## 3. Fidelity review: sample, rubric, agreement

**Sample** (`python evaluation/p8_grounding.py --fidelity-csv docs/analysis/p8_fidelity.csv`): 60 accepted specs,
stratified by the L0.5 strength class: 24 weak, 33 strong, 3 copy-ok (population: 203 weak, 302 strong, 12 copy-ok of
517). Within a class the SRS are taken round-robin (sorted by name) and each SRS's specs in sha256(doc, id) order, so
the sample is the same on every run and spreads over the 16 SRS that have accepted specs (peering and get real 0.2
have none). 3 to 6 specs per SRS.

**Columns.** `requirement_text`, `lean_types` (fields of every structure), `lean_pre`, `lean_post` (one line each),
`auto_hint` (deterministic signals only: ungrounded constants, the copy/constant implementation that satisfies a weak
spec, L0.5 flags), then `rater1`, `rater2`: **blank, for two team members**. Rate independently, without discussing,
before reading the other column. The `auto_hint` column is a pointer, not a verdict. No model (open or closed) fills
the rater columns: the project uses open-weight models only, and a model's labels would not be a human evaluation.

**Rubric.** Judge the spec against the requirement sentence only (not the rest of the SRS, not what a good system
would do). Read `pre` as "what the spec assumes" and `post` as "what any correct implementation must guarantee".
Pick one label:

| label | meaning | example |
|---|---|---|
| `faithful` | Every condition the requirement states is in the spec, and the spec adds nothing the requirement does not state or plainly imply. Representation choices (a `Bool` flag for "logged in", cents for money, a list for a set) are fine. | "Name of the city; maximum 20 characters alphabetic string" → `o.valid = true ↔ 1 ≤ len ≤ 20 ∧ all isAlpha` (the `1 ≤` is a reasonable reading of "name") |
| `adds` | The spec states a condition, value or threshold the requirement does not (an invented bound, a hard-coded value, an extra precondition), and otherwise covers the requirement. | "detect consecutive failed login attempts" → `failedAttempts < 3` (the SRS gives no 3); "in dollars and cents" → `value ≤ 9999` |
| `omits` | A condition the requirement states is missing or not tied to the output, and nothing is added. Weak specs often land here. | "display the number of items in the cart, along with the total cost" → only `o.itemCount = …`, no total; "default = 1; maximum = stock" → only `1 ≤ q ≤ stock`, no default |
| `wrong` | The spec contradicts the requirement, constrains the wrong thing, or both adds and omits enough that it is a different requirement. Also: `post` cannot be satisfied for inputs the requirement allows. | login succeeds iff the input equals `"registeredUsername"`; a cart `add` whose `post` keeps the cart unchanged |

Tie-breaks: both adds and omits → `wrong` if the main rule is lost, else the larger defect. A requirement that is too
vague to formalise ("the system shall be user friendly") → `faithful` only if the spec states no more than the text;
an invented measurable threshold is `adds`.

**Agreement.** `python evaluation/kappa.py` prints Cohen's κ over the four labels and for faithful vs not, the
observed agreement and the confusion matrix (accepts `F/A/O/W`). With the columns blank it prints "not yet rated".
Report the faithful rate per strength class (weak / strong) next to κ; settle disagreements after κ is computed.

**Second question, weak and copy-ok rows only (`weak_r1`, `weak_r2`; strong rows say `n/a`).** These specs are
satisfied by an implementation made only of copied input fields and fixed values (shown in `auto_hint`). Is that a
defect of the spec, or is the requirement simply a copy? Pick one label, independently, as above:

| label | meaning | example |
|---|---|---|
| `under-specified` | The requirement asks for something the copy implementation does not do: a computation, a decision, a change of state, a bound. `post` should have said it. | "The initial inventory will be 100 items." with `post` accepting `{ items := i.items }`; "remove items" accepted by a copy |
| `simple` | The requirement only asks to show, store, record or pass data through, so a copy is the correct implementation. | "The system shall display the customer's name."; "The product must record the score of a play." |

`python evaluation/kappa.py --weak` prints κ for this question and, per strength class, the share each rater calls
`under-specified`, scaled to the class's population (203 weak + 12 copy-ok = 215 accepted specs of `qwen-v11/rep1`;
the sample has 24 + 3 of them). That is the estimate of how many of the 215 weak specs are really under-specified.
The strata are the stored L0.5 tags (old copy-ok verb rule), not the main-verb rule `spec_checks.copy_ok` now uses.

## 1. Grounding

`grounded(spec_code, entry, text)` in `evaluation/p8_grounding.py` is also the P11 grounding test
(`evaluation/strength_score.py` gives payoff 0 to an ungrounded spec).

Ungrounded by strength class: **strong 101 of 302 (33 %)**, weak 22 of 203 (11 %), copy-ok 2 of 12. Of the 231
ungrounded constants, 151 are strings, 78 numbers, 2 characters. So a large part of what the L0.5 checks call
*strong* is strong because of invented constants (hard-coded messages, credentials, thresholds) that a copy
implementation cannot reproduce: strength and fidelity are different properties, and the strong class should not be
read as "faithful".

Generated by `evaluation/p8_grounding.py` over `runs/*/qwen-v11/rep1` (accepted specs: checked and accepted in review.json). Deterministic, no model. A spec is ungrounded when one
of its constants (numbers, strings, chars in the definitions; not the `example`) does not come
from the requirement text or parser entry; the rules are in the module docstring.

| SRS | accepted specs | ungrounded specs | ungrounded constants |
|---|---:|---:|---:|
| 0000 - cctns | 13 | 5 | 8 |
| 0000 - gamma j | 59 | 17 | 36 |
| 1995 - gemini | 37 | 8 | 20 |
| 1998 - themas | 18 | 3 | 5 |
| 1999 - dii | 6 | 2 | 4 |
| 1999 - tcs | 46 | 16 | 35 |
| 2003 - qheadache | 4 | 1 | 1 |
| 2005 - microcare | 24 | 6 | 9 |
| 2005 - phin | 34 | 9 | 12 |
| 2006 - eirene sys 15 | 58 | 16 | 26 |
| 2007 - get real 0.2 | 0 | 0 | 0 |
| 2007-eirene_fun_7-2 | 92 | 18 | 27 |
| 2007-ertms | 36 | 6 | 9 |
| 2008 - keepass | 19 | 1 | 13 |
| 2008 - peering | 0 | 0 | 0 |
| 2009 - peppol approved | 44 | 8 | 12 |
| 2009 - video search | 20 | 7 | 10 |
| 2010-blitdraft | 7 | 2 | 4 |
| **total** | **517** | **125** (24 %) | **231** |

### Ungrounded specs

| SRS | id | constants not in the requirement |
|---|---|---|
| 0000 - cctns | `3/registration/S1` | `"New"`, `"Rejected"` |
| 0000 - cctns | `4/access-module/R6` | `"change_security_attributes"` |
| 0000 - cctns | `4/ease-of-use/R8` | `3`, `2` |
| 0000 - cctns | `4/system-availability/R5` | `24`, `"normal"` |
| 0000 - cctns | `4/performance-and-scalability/R4` | `"C0"` |
| 0000 - gamma j | `3.1.3/S2` | `"Failed login attempt."`, `"Account registered."`, `"Logged in."`, `"Logged out."` |
| 0000 - gamma j | `3.4.3/S1` | `"Order cannot be confirmed: items are not unique"` |
| 0000 - gamma j | `CI-1` | `"Your order has been confirmed. Your items will be delivered to "` |
| 0000 - gamma j | `CI-2` | `"admin@example.com"`, `"Query from: "`, `" Type: "` |
| 0000 - gamma j | `5.1/R1` | `60000000` |
| 0000 - gamma j | `5.1/R7` | `"1234567890123456"` |
| 0000 - gamma j | `5.3/R1` | `2023`, `123`, `2`, `2024`, `456`, `"1234567890123456"`, `"9876543210987654"` |
| 0000 - gamma j | `5.3/R4` | `10` |
| 0000 - gamma j | `5.3/R5` | `3` |
| 0000 - gamma j | `5.5/R1` | `100`, `"archive"`, `"No results were found."` |
| 0000 - gamma j | `5.5/R5` | `6`, `'@'` |
| 0000 - gamma j | `DD-price` | `9999` |
| 0000 - gamma j | `DD-shipping-price` | `9999` |
| 0000 - gamma j | `DD-total` | `9999` |
| 0000 - gamma j | `DD-location` | `3`, `2` |
| 0000 - gamma j | `UC-customer-login-customer` | `"registeredUsername"`, `"registeredPassword"`, `"cookieValue"`, `"incorrectUsername"`, `"incorrectPassword"` |
| 0000 - gamma j | `UC-administrator-add-user` | `"read"` |
| 1995 - gemini | `2.6.3/S17` | `"1234567890"`, `"Visitor not recognized"` |
| 1995 - gemini | `2.9.3/I1` | `500000` |
| 1995 - gemini | `2.12/S1` | `2` |
| 1995 - gemini | `3.3.1/S6` | `"Station A"`, `"Station B"`, `"Station C"` |
| 1995 - gemini | `3.3.4.1/I1` | `"OK"`, `"ACK"`, `"NACK"`, `"error"` |
| 1995 - gemini | `3.5.4.1/I1` | `50`, `80`, `70` |
| 1995 - gemini | `4.2.4.1/I4` | `100` |
| 1995 - gemini | `4.2.4.1/I5` | `300000000`, `60000000`, `240000000`, `120000000`, `100000000` |
| 1998 - themas | `3.1.4.1.1/S1` | `1000` |
| 1998 - themas | `3.1.5.1.3/S3` | `"off"`, `"error"` |
| 1998 - themas | `3.1.7.3/S1` | `"alarm1"`, `"alarm2"` |
| 1999 - dii | `4.1/I3` | `500`, `2`, `1000` |
| 1999 - dii | `Include descriptive definitions AND synonyms for the Information Resource Definition./S1` | `100` |
| 1999 - tcs | `1.2.2/S4` | `10`, `5` |
| 1999 - tcs | `3.2.2.2/S1` | `"Data received"`, `"Control sent"` |
| 1999 - tcs | `3.2.3/S1` | `1000`, `"receive"` |
| 1999 - tcs | `3.2.3.1/S4` | `"12345"` |
| 1999 - tcs | `3.2.3.3/S2` | `1234567890`, `9012345678` |
| 1999 - tcs | `3.2.5/S6` | `"NITF201"`, `"IMAGE1"`, `"RS170A_OVERLAY"`, `"COMM1"` |
| 1999 - tcs | `3.2.11/S1` | `"other storage device"`, `"NIMA DTED"`, `"NIMA DFAD"` |
| 1999 - tcs | `3.8.1/S1` | `3`, `"Requirement1"`, `"Requirement2"`, `"Requirement3"` |
| 1999 - tcs | `3.10.1/S1` | `"planned"`, `"controlled"` |
| 1999 - tcs | `3.10.3/S1` | `"planned"`, `"monitored and controlled"` |
| 1999 - tcs | `3.11.3/S1` | `1000` |
| 1999 - tcs | `3.11.4/I5` | `100` |
| 1999 - tcs | `3.11.6/S1` | `"generic"`, `"cross-platform"` |
| 1999 - tcs | `3.12.6/S1` | `3600000000` |
| 1999 - tcs | `3.12.7/S1` | `259200000000`, `259199999999` |
| 1999 - tcs | `3.13.1/S4` | `"operational"`, `"navigation"`, `"sensor"`, `"failure"` |
| 2003 - qheadache | `3.2.2.2.1/S2` | `"Game finished. Your name: "` |
| 2005 - microcare | `2.1.1/I9` | `1000` |
| 2005 - microcare | `Design Constraints/S2` | `"Distributor master information updated successfully."`, `"new details"`, `"No changes needed."` |
| 2005 - microcare | `3./S2` | `100` |
| 2005 - microcare | `3./I5` | `"No claim forms to process."` |
| 2005 - microcare | `Design Constraints/S2#6` | `"All claims exceed the maximum amount."` |
| 2005 - microcare | `Assumptions/I2#2` | `"edit"`, `"delete"` |
| 2005 - phin | `2/I5` | `1024` |
| 2005 - phin | `2/I8` | `"active"` |
| 2005 - phin | `2.2.6.3.c/S1` | `10` |
| 2005 - phin | `2.2.6.6/S1` | `"requested"` |
| 2005 - phin | `2.2.6.10/S1` | `"Pending"`, `"Processed"`, `"Rejected"` |
| 2005 - phin | `2.4.1/S1` | `100` |
| 2005 - phin | `2.5.4/S1` | `30`, `"Lab test request response"` |
| 2005 - phin | `2.5.7/S1` | `"unclassified"` |
| 2005 - phin | `2.5.10/S1` | `"vaccine"` |
| 2006 - eirene sys 15 | `4.5.36/S1` | `100`, `50`, `80` |
| 2006 - eirene sys 15 | `5.3.12/S1` | `160` |
| 2006 - eirene sys 15 | `5.4.8/S1` | `"USSD deregistration message"` |
| 2006 - eirene sys 15 | `5.4.9/S1` | `"USSD message sent"` |
| 2006 - eirene sys 15 | `7.3.3/S1` | `"Functional number registered."`, `"Functional number deregistered."` |
| 2006 - eirene sys 15 | `8.3.2/S1` | `"first-time speaker"`, `"speaker"` |
| 2006 - eirene sys 15 | `8.3.3/S1` | `95000`, `105000` |
| 2006 - eirene sys 15 | `9.10.3/S1` | `123`, `456` |
| 2006 - eirene sys 15 | `10.5.1/S1` | `100` |
| 2006 - eirene sys 15 | `11.3.8/S1` | `10` |
| 2006 - eirene sys 15 | `11.3.9/S1` | `"Invalid mobile number"` |
| 2006 - eirene sys 15 | `11.5.4/S1` | `"0000000000"` |
| 2006 - eirene sys 15 | `13.5.6/S1` | `" - "` |
| 2006 - eirene sys 15 | `13.5.7/S1` | `4`, `"1122"`, `"Invalid short code"` |
| 2006 - eirene sys 15 | `13.5.9/S1` | `"Emergency call confirmed"`, `"Emergency call confirmed in progress"` |
| 2006 - eirene sys 15 | `13.5.10i/S1` | `"Decoded format A"`, `"Decoded format B"` |
| 2007-eirene_fun_7-2 | `3.4.4` | `10` |
| 2007-eirene_fun_7-2 | `3.5.8` | `"broadcast"`, `"group"` |
| 2007-eirene_fun_7-2 | `5.2.2.42` | `10` |
| 2007-eirene_fun_7-2 | `5.2.2.61` | `"Left the call."`, `"Call terminated."`, `"#"` |
| 2007-eirene_fun_7-2 | `5.2.2.62` | `"Shunting mode exited."` |
| 2007-eirene_fun_7-2 | `5.2.3.12` | `"Radio related prompt in "` |
| 2007-eirene_fun_7-2 | `5.2.3.41` | `"Overwritten"` |
| 2007-eirene_fun_7-2 | `5.3.5` | `3600000000` |
| 2007-eirene_fun_7-2 | `7.2.2.24` | `"private"` |
| 2007-eirene_fun_7-2 | `7.4.4.1` | `60000`, `600000000` |
| 2007-eirene_fun_7-2 | `9.2.1.1` | `"1234567890"` |
| 2007-eirene_fun_7-2 | `10.2.1` | `"Invalid priority"` |
| 2007-eirene_fun_7-2 | `11.2.1.2` | `4`, `"1234"`, `"5678"` |
| 2007-eirene_fun_7-2 | `11.2.2.1` | `16`, `'0'` |
| 2007-eirene_fun_7-2 | `11.3.3.5` | `"Deregistration successful"`, `"Deregistration failed"` |
| 2007-eirene_fun_7-2 | `12.2.3` | `"emergency stop"` |
| 2007-eirene_fun_7-2 | `13.4.8` | `"in use"` |
| 2007-eirene_fun_7-2 | `14.2.8` | `"M1"`, `"M2"` |
| 2007-ertms | `4.1.5.1b` | `"occupied"`, `"clear"` |
| 2007-ertms | `4.1.8.5` | `"Fitted"`, `"Unfitted"` |
| 2007-ertms | `4.3.3.2d` | `2` |
| 2007-ertms | `4.3.10.7` | `"normal"` |
| 2007-ertms | `4.9.9.1` | `100`, `"outside RBC area"` |
| 2007-ertms | `5.2.1.2c` | `"not transmitted"` |
| 2008 - keepass | `3.14.1/S6` | `"en"`, `"You have been transferred to the English version of the KeePass website."`, `"fr"`, `"Vous avez été redirigé vers la version française du site web KeePass."`, `"de"`, `"Sie wurden zur deutschen Version der KeePass-Website umgeleitet."`, `"es"`, `"Se ha redirigido a la versión española del sitio web KeePass."` … |
| 2009 - peppol approved | `1.1/S4` | `"Contract Notice without selection criteria"` |
| 2009 - peppol approved | `2.3.2.4/S7` | `"No valid economic operator data provided."`, `"Economic operator data accepted."` |
| 2009 - peppol approved | `3.2.3.2/S1` | `"record_value"` |
| 2009 - peppol approved | `3.3.2.3/S1` | `"Sample attestation"` |
| 2009 - peppol approved | `3.3.2.9/S3` | `"other special legal regulation"` |
| 2009 - peppol approved | `4.3.1/I2` | `" (updated)"` |
| 2009 - peppol approved | `4.3.1/S1#2` | `3`, `"Procurement Agency"`, `"Supplier A"`, `"Supplier B"` |
| 2009 - peppol approved | `5.2.1/S19` | `"The VCD structural data provides clear guidance on the evidences."` |
| 2009 - video search | `REQ-1` | `100`, `"No results were found."`, `"Torrent search requires streaming search to be enabled."` |
| 2009 - video search | `REQ-4` | `100` |
| 2009 - video search | `REQ-1#2` | `"No video results were found."` |
| 2009 - video search | `REQ-6#2` | `100` |
| 2009 - video search | `REQ-7#2` | `100` |
| 2009 - video search | `REQ-5#3` | `100000` |
| 2009 - video search | `REQ-7#3` | `"archive"`, `"No results were found."` |
| 2010-blitdraft | `2.1.1.2.1.11/S1` | `"User data saved successfully."`, `"Operation cancelled."` |
| 2010-blitdraft | `2.6.3.1/S1` | `2`, `"Integration and deployment failed this week."` |

Caveats: the rules accept a number that is a unit change or ± 1 of a stated number, so a
grounded spec can still use a stated number in the wrong place; and domain facts the SRS does
not state (a month has at most 12, an e-mail address has an `@`) count as ungrounded unless
the text names them. Read the list, not only the count.


