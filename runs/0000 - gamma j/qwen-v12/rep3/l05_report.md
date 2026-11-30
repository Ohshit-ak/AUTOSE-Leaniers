# L0.5 report — 0000 - gamma j.xml (qwen)

Compiles: 65/74 · rejects a bad example: 42 · ✅ pass 53 · ⚠️ flagged 11 · ❌ fail 10

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `1.4/S2` | requirement | — |
| ❌ | `1.4/S3` | requirement | does not compile |
| ✅ | `1.4/S4` | requirement | — |
| ⚠️ | `3.1.3/S1` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { username := x.username, email := x.email, history := x.history, confirmed := x.confirmed } `` |
| ❌ | `3.1.3/S2` | requirement | does not compile |
| ✅ | `3.1.3/S3` | requirement | — |
| ✅ | `3.2.3/S1` | requirement | — |
| ✅ | `3.2.3/S2` | requirement | — |
| ✅ | `3.3.3/S1` | requirement | — |
| ✅ | `3.3.3/S2` | requirement | — |
| ✅ | `3.3.3/S3` | requirement | — |
| ✅ | `3.4.3/S1` | requirement | — |
| ⚠️ | `3.4.3/S2` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `3.4.3/S3` | requirement | — |
| ⚠️ | `3.5.3/S2` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ❌ | `SI-1.2` | requirement | does not compile |
| ✅ | `CI-1` | requirement | — |
| ✅ | `CI-2` | requirement | — |
| ✅ | `5.1/R1` | requirement | — |
| ⚠️ | `5.1/R2` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `5.1/R3` | requirement | — |
| ✅ | `5.1/R4` | requirement | — |
| ⚠️ | `5.1/R5` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { results := [], elapsedMicros := 0 } ``` So code verified against this spec need not do anythi |
| ✅ | `5.1/R6` | requirement | — |
| ✅ | `5.1/R7` | requirement | — |
| ✅ | `5.1/R8` | requirement | — |
| ✅ | `5.1/R9` | requirement | — |
| ✅ | `5.3/R1` | requirement | — |
| ✅ | `5.3/R3` | requirement | — |
| ✅ | `5.3/R4` | requirement | — |
| ✅ | `5.3/R5` | requirement | — |
| ✅ | `5.5/R1` | requirement | — |
| ❌ | `5.5/R2` | requirement | does not compile |
| ✅ | `5.5/R5` | requirement | — |
| ✅ | `DD-user-id` | data_constraint | — |
| ⚠️ | `DD-password` | data_constraint | data tests skipped: `Input` is not one `String` field and `Output` one `Bool` field |
| ✅ | `DD-item-name` | data_constraint | — |
| ✅ | `DD-item-id` | data_constraint | — |
| ✅ | `DD-price` | data_constraint | — |
| ✅ | `DD-text-description` | data_constraint | — |
| ✅ | `DD-shipping-price` | data_constraint | — |
| ✅ | `DD-quantity` | data_constraint | — |
| ✅ | `DD-total` | data_constraint | — |
| ✅ | `DD-name` | data_constraint | — |
| ✅ | `DD-city` | data_constraint | — |
| ✅ | `DD-state` | data_constraint | — |
| ✅ | `DD-zip-code` | data_constraint | — |
| ✅ | `DD-e-mail-id` | data_constraint | — |
| ✅ | `DD-credit-card-no` | data_constraint | — |
| ❌ | `DD-credit-card-expiry-date` | data_constraint | does not compile |
| ✅ | `DD-order-no` | data_constraint | — |
| ✅ | `DD-tracking-no` | data_constraint | — |
| ❌ | `DD-shipping-date` | data_constraint | does not compile |
| ❌ | `DD-location` | data_constraint | does not compile |
| ✅ | `UC-customer-register-customer` | use_case | — |
| ✅ | `UC-customer-login-customer` | use_case | — |
| ✅ | `UC-customer-edit-customer-details` | use_case | — |
| ✅ | `UC-customer-logout-customer` | use_case | — |
| ✅ | `UC-customer-add-item-to-cart` | use_case | — |
| ❌ | `UC-customer-checkout-an-order` | use_case | does not compile |
| ✅ | `UC-administrator-login-administrator` | use_case | — |
| ⚠️ | `UC-administrator-logout-administrator` | use_case | could not test whether `post` rejects anything (no field types to vary) |
| ⚠️ | `UC-administrator-add-user` | use_case | could not test whether `post` rejects anything (no field types to vary) |
| ❌ | `UC-administrator-remove-user` | use_case | `post` contains `∃ u ∈ i.users, u.username = i.username`, which never mentions the output `o`: it is a fact about the input that `pre` does not ensure, so no implementation can make it true. If the requirement assumes it, move it to `pre`; otherwise remove it. Every condition of `post` must say something about `o`. |
| ⚠️ | `UC-administrator-change-user-properties` | use_case | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { username := x.username, password := x.newPassword, privileges := x.newPrivileges } ``` So cod |
| ✅ | `UC-administrator-install-plug-ins` | use_case | — |
| ✅ | `UC-administrator-remove-plug-ins` | use_case | — |
| ⚠️ | `UC-administrator-manage-plug-in-options` | use_case | compiles, but the generation loop's own checks failed: L0.5: The example gives `Spec.pre` and `Spec.post` different input records. Use exactly the same input record in both. |
| ✅ | `UC-administrator-install-patch-process` | use_case | — |
| ❌ | `UC-sales-person-login-sales-person` | use_case | does not compile |
| ✅ | `UC-sales-person-logout-sales-person` | use_case | — |
| ✅ | `UC-sales-person-add-product` | use_case | — |
| ✅ | `UC-sales-person-remove-product` | use_case | — |
| ⚠️ | `UC-sales-person-update-product-attributes` | use_case | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { productId := x.productId, name := x.name, price := x.price, stock := x.stock, rating := x.rat |
