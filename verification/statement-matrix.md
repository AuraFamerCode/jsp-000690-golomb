# JSP-000690 — original statement, formal statement, coverage matrix

## Original problem

Catalog source: `TheJustinSunPrize/awards`, branch `main`, commit
`f6ef7124a8569d2549c2614c6cf64e8da9b32d5e`, file
`problems/catalog-0601-0700.md`, entry **JSP-000690** (retrieved 2026-12-28 UTC):

> **Problem description.** Is there a three-uniform, three-chromatic-critical
> hypergraph with minimum degree at least seven?
>
> **Current status.** Solved.
>
> **Publication details.** &#91;Li25&#93; [On an Erdős--Lov'asz problem: 3-critical
> 3-graphs of minimum degree 7](https://arxiv.org/abs/2512.24850) — arXiv:2512.24850 (2025).

Interpretation note. The abstract of [Li25] states that Erdős and Lovász did not
specify what "3-critical" means and resolves the question under both readings:
the transversal reading (criticality of the transversal number `τ`) has a
negative answer (`δ(H) ≤ 6`), while the **chromatic reading** (criticality with
respect to weak vertex-colourings) has a positive answer, witnessed by an
explicit 3-uniform hypergraph on 9 vertices with `χ(H) = 3`, `δ(H) = 7`, such
that deleting any single edge or any single vertex makes it 2-colourable. The
catalog wording "three-chromatic-critical" is this chromatic reading; the
formalization below targets it and proves both the edge-deletion and the
vertex-deletion forms of criticality. The transversal reading is not
formalized here.

## Independent reading of the statement

Written directly from the prose above (`AuditBridge.lean`):

* A hypergraph is given by its finite list `E` of edges, each a triple of
  vertices `Nat × Nat × Nat`.
* "three-uniform" := every edge is a triple of distinct vertices
  (`isUniform3 E = true`) lying in `{1, ..., 9}` (`onNineVertices E = true`).
* "weak vertex-colouring" := assigning colours to vertices so that no edge is
  monochromatic (`proper2`, `proper3`, and independently `proper2bit` via
  `Nat.testBit` and `properList` on an explicit colour list).
* "three-chromatic" := not 2-colourable and 3-colourable (an explicit
  3-colouring is exhibited).
* "three-chromatic-critical" := deleting any single edge or any single vertex
  leaves a 2-colourable hypergraph.
* "minimum degree at least seven" := every vertex of `{1, ..., 9}` lies in at
  least 7 edges (`degree E v ≥ 7`).
* Original question, in positive existential form:
  `∃ E, isUniform3 E = true ∧ onNineVertices E = true ∧ twoColourableBit E = false ∧ properList 3 colouring3 E = true ∧ (∀ e ∈ E, twoColourableBit (deleteEdge E e) = true) ∧ (∀ v ∈ {1,...,9}, twoColourableBit (deleteVertex E v) = true) ∧ (∀ v ∈ {1,...,9}, 7 ≤ degree E v)`.

The witness `H` is the explicit 22-edge, 9-vertex hypergraph of [Li25]
(`Jsp000690.H`):

```
123 129 138 146 148 149 157 158 159 167 236 237
249 259 267 348 358 367 468 469 578 579
```

## Coverage matrix

| # | Original requirement / source location | Exact mathematical meaning | Lean declaration (commit `97c7f85f99d789a21051ddf709b4c84a2ebd540e`) | Correspondence | Coverage and evidence |
| --- | --- | --- | --- | --- | --- |
| 1 | "three-uniform" | every hyperedge is a triple of distinct vertices | `Jsp000690.Edge` (`Jsp000690.lean#L24`); `Jsp000690.isUniform3` (`#L35-L36`); `Jsp000690.h_uniform3` (`#L87`) — kernel `decide` | Matches | Full; `jsp_000690` conjunct 1; `AuditBridge.IntendedStatement` |
| 2 | "hypergraph" (finite, 9 vertices) | all edges lie on the vertex set `{1, ..., 9}`; the explicit witness `H` has 22 edges | `Jsp000690.H` (`#L27-L32`); `Jsp000690.onNineVertices` (`#L39-L41`); `Jsp000690.h_on_nine` (`#L89`) | Matches | Full; `jsp_000690` conjunct 2; `AuditBridge.IntendedStatement` |
| 3 | "three-chromatic", lower bound | no weak vertex 2-colouring exists: all `2^9 = 512` masks `m < 512` fail | `Jsp000690.colour2` (`#L53`); `Jsp000690.proper2` (`#L56-L58`); `Jsp000690.twoColourable` (`#L62-L63`); `Jsp000690.h_not_two_colourable` (`#L99`) — kernel `decide` | Matches | Full; `jsp_000690` conjunct 3; independent `AuditBridge.twoColourableBit` proved equal to `twoColourable` (`twoColourableBit_eq`, `#L92-L97`) |
| 4 | "three-chromatic", upper bound | `χ(H) ≤ 3`: the mask `10458` has base-3 digits `(0,0,1,0,0,1,2,1,1)` on vertices `1, ..., 9` and is a proper weak 3-colouring | `Jsp000690.colour3` (`#L67`); `Jsp000690.proper3` (`#L70-L72`); `Jsp000690.h_three_colourable` (`#L103`) — kernel `decide` | Matches | Full; `jsp_000690` conjunct 4; independent check in `AuditBridge.intended` (`properList 3 colouring3 H = true` by `decide`) |
| 5 | "three-chromatic" (`χ(H) = 3`) | not 2-colourable and 3-colourable | `Jsp000690.h_chromatic_three` (`#L115-L117`) | Matches | Full; manifest target `chromatic` |
| 6 | "chromatic-critical", edge deletion | deleting any single edge `e ∈ H` makes `H` 2-colourable | `Jsp000690.deleteEdge` (`#L79-L80`); `Jsp000690.h_edge_critical` (`#L106-L107`) — kernel `decide` over all 22 edges | Matches | Full; `jsp_000690` conjunct 5; manifest target `edge-critical`; `AuditBridge.intended` uses the independently defined `twoColourableBit` |
| 7 | "chromatic-critical", vertex deletion | deleting any single vertex `v ∈ {1, ..., 9}` (and every edge containing it) makes `H` 2-colourable | `Jsp000690.deleteVertex` (`#L83-L84`); `Jsp000690.h_vertex_critical` (`#L110-L112`) — kernel `decide` over all 9 vertices | Matches | Full; `jsp_000690` conjunct 6; manifest target `vertex-critical`; `AuditBridge.intended` |
| 8 | "minimum degree at least seven" | `degree H v` (number of edges containing `v`) is at least 7 for every `v ∈ {1, ..., 9}` | `Jsp000690.memEdge` (`#L44-L45`); `Jsp000690.degree` (`#L48-L49`); `Jsp000690.h_min_degree` (`#L95-L96`) — kernel `decide` | Matches | Full; `jsp_000690` conjunct 7; manifest target `min-degree`; `AuditBridge.IntendedStatement` |
| 9 | minimum degree is exactly 7 | `degree H 1 = 10` and `degree H v ≥ 7` for `1 ≤ v ≤ 9` (so `δ(H) = 7`) | `Jsp000690.h_degree_one` (`#L93`) | Matches (sharper) | Full; extra explanatory theorem, not needed for the answer |
| 10 | the explicit witness | the 9-vertex, 22-edge hypergraph `H` satisfies all seven properties simultaneously | **`Jsp000690.jsp_000690`** (`#L123-L130`) | Matches | Full; manifest target `main`; `result.json` reports `standard_axioms_only`, no axioms observed |
| 11 | original yes/no question, positive answer | there exists a 3-uniform, 3-chromatic-critical hypergraph of minimum degree at least 7 | `AuditBridge.IntendedStatement` (`Jsp000690/AuditBridge.lean#L47-L54`); `AuditBridge.intended` (`#L100-L112`) | Matches (positive existential answer; chromatic reading) | Full; manifest target `bridge`; contributor-written bridge awaiting maintainer review |

There are no further subquestions in the JSP-000690 entry. The 22 entries of
`H` are pairwise distinct in the displayed list; no separate `List.Nodup H`
conjunct is stated, and the degree is computed from the list `H`. The formal
statements do not introduce any extra assumptions or axioms.
