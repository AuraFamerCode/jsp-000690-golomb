# JSP-000690 — a Lean 4 formalization of a 3-critical 3-uniform hypergraph with minimum degree 7

A Lean 4 formalization of the positive answer recorded in the Justin Sun Prize
problem bank for **JSP-000690** (hypergraph criticality).

**Problem (JSP-000690).** *Is there a three-uniform, three-chromatic-critical
hypergraph with minimum degree at least seven?*

The catalog records the solution of Ruiliang Li, [arXiv:2512.24850](https://arxiv.org/abs/2512.24850)
(2025), *On an Erdős–Lovász problem: 3-critical 3-graphs of minimum degree 7*.
Under the chromatic interpretation (criticality with respect to weak vertex
colourings), the answer is **yes**: the paper gives an explicit 3-uniform
hypergraph `H` on 9 vertices with `χ(H) = 3`, minimum degree `δ(H) = 7`, and
such that deleting any single edge or any single vertex makes it 2-colourable.

## The hypergraph

`H` has vertex set `{1, ..., 9}` and the following 22 edges (equation (5) of
arXiv:2512.24850):

```
123 129 138 146 148 149 157 158 159 167 236 237
249 259 267 348 358 367 468 469 578 579
```

Its degrees are `d(1) = 10` and `d(v) = 7` for `v = 2, ..., 9`, so `δ(H) = 7`.

## What is proved

`Jsp000690.lean` (no dependencies, no Mathlib, no `sorry`) proves, all by
kernel `decide`:

| Declaration | Statement |
| --- | --- |
| `Jsp000690.isUniform3 H = true` | every edge is a triple of distinct vertices |
| `Jsp000690.onNineVertices H = true` | all vertices lie in `{1, ..., 9}` |
| `Jsp000690.h_degree_one` | `degree H 1 = 10` |
| `Jsp000690.h_min_degree` | every `v ∈ {1, ..., 9}` has degree at least `7` |
| `Jsp000690.h_not_two_colourable` | no 2-colouring of `{1, ..., 9}` makes every edge non-monochromatic (checked over all `2^9 = 512` colourings) |
| `Jsp000690.h_three_colourable` | the mask `10458` (base-3 digits `(0,0,1,0,0,1,2,1,1)`) is a proper 3-colouring |
| `Jsp000690.h_edge_critical` | deleting any single edge makes `H` 2-colourable |
| `Jsp000690.h_vertex_critical` | deleting any single vertex makes `H` 2-colourable |
| **`Jsp000690.jsp_000690`** | the conjunction of all the above facts for `H` |

### Statement correspondence

* "three-uniform" — every edge is a triple of distinct vertices
  (`isUniform3`), all in `{1, ..., 9}` (`onNineVertices`).
* "minimum degree at least seven" — every vertex `v ∈ {1, ..., 9}` lies in at
  least 7 edges (`degree H v ≥ 7`).
* "three-chromatic-critical" — under the chromatic interpretation, used by the
  recorded solution for the positive answer:
  * `χ(H) ≥ 3`: no proper weak 2-colouring exists (`twoColourable H = false`,
    a complete check of all 512 colourings by kernel `decide`);
  * `χ(H) ≤ 3`: an explicit proper weak 3-colouring exists (mask `10458`);
  * criticality: deleting any single edge (`deleteEdge`) or any single vertex
    (`deleteVertex`) makes the hypergraph 2-colourable (`twoColourable = true`).
* `AuditBridge.lean` restates the question independently (2-colouring via
  `Nat.testBit`, 3-colouring via an explicit list colouring) and proves the
  intended statement from the submitted theorems.

No `native_decide`, no axioms at all (every target `does not depend on any
axioms`), no `sorry`.

## Reproduce

Toolchain: `leanprover/lean4:v4.34.1` (`lean-toolchain`).  No dependencies and
no Mathlib; no network access is needed after installing the toolchain.

```bash
# clean build
lake build
# explicit check of the target module
lake build +Jsp000690
lake env lean Jsp000690.lean

# declaration / definition / axiom audit (harness file, see verification/)
lake build +Jsp000690.AuditBridge
lake env lean Audit.lean
```

Axiom audit output (full transcript in `verification/report.md`):

```
'Jsp000690.h_uniform3' does not depend on any axioms
'Jsp000690.h_on_nine' does not depend on any axioms
'Jsp000690.h_degree_one' does not depend on any axioms
'Jsp000690.h_min_degree' does not depend on any axioms
'Jsp000690.h_not_two_colourable' does not depend on any axioms
'Jsp000690.h_three_colourable' does not depend on any axioms
'Jsp000690.h_edge_critical' does not depend on any axioms
'Jsp000690.h_vertex_critical' does not depend on any axioms
'Jsp000690.h_chromatic_three' does not depend on any axioms
'Jsp000690.jsp_000690' does not depend on any axioms
'AuditBridge.intended' depends on axioms: [propext, Quot.sound]
```

No custom axioms, no `sorryAx`, no native computation.

## Files

* `Jsp000690.lean` — the edge list `H`, the hypergraph predicates and the
  target theorem `Jsp000690.jsp_000690`.
* `lakefile.toml`, `lean-toolchain` — build configuration (no dependencies).
* `verification/` — the `lean-verify`-style evidence for the proof commit:
  `targets.json`, independent statement bridge `AuditBridge.lean`, `Audit.lean`,
  logs and `report.md`.

## Attribution

* Mathematical solution: **Ruiliang Li**, *On an Erdős–Lovász problem:
  3-critical 3-graphs of minimum degree 7*, arXiv:2512.24850 (2025), as
  recorded in the JSP-000690 catalog entry; the explicit 9-vertex hypergraph is
  Theorem 4.1 / equation (5) of that paper.
* Lean formalization: **AuraFamerCode** (2026), original repository
  <https://github.com/AuraFamerCode/jsp-000690-golomb>.

License: Apache-2.0 (Lean code and documentation).
