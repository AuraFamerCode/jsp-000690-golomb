/-
  JSP-000690 — an explicit 3-critical 3-uniform hypergraph with minimum degree 7.

  Problem (JSP-000690, catalog entry):
    "Is there a three-uniform, three-chromatic-critical hypergraph with minimum
     degree at least seven?"

  The recorded solution is Ruiliang Li, arXiv:2512.24850 (2025).  Under the
  chromatic interpretation (criticality with respect to weak vertex-colourings)
  the answer is yes: the paper gives an explicit 3-uniform hypergraph H on 9
  vertices with chi(H) = 3, minimum degree delta(H) = 7, and such that deleting
  any single edge or any single vertex makes it 2-colourable.

  This file formalizes that example.  No Mathlib, no `sorry`.
  Author: AuraFamerCode
  License: Apache-2.0
-/

set_option maxRecDepth 1000000

namespace Jsp000690

/-- A 3-uniform hypergraph edge: a sorted triple of distinct vertices. -/
abbrev Edge := Nat × Nat × Nat

/-- The 22 edges of the 9-vertex hypergraph H of Theorem 4.1 of arXiv:2512.24850. -/
def H : List Edge :=
  [ (1,2,3), (1,2,9), (1,3,8), (1,4,6), (1,4,8), (1,4,9),
    (1,5,7), (1,5,8), (1,5,9), (1,6,7),
    (2,3,6), (2,3,7), (2,4,9), (2,5,9), (2,6,7),
    (3,4,8), (3,5,8), (3,6,7),
    (4,6,8), (4,6,9), (5,7,8), (5,7,9) ]

/-- Each edge is a triple of distinct vertices. -/
def isUniform3 (E : List Edge) : Bool :=
  E.all fun e => decide (e.1 ≠ e.2.1 ∧ e.1 ≠ e.2.2 ∧ e.2.1 ≠ e.2.2)

/-- Every vertex of every edge lies in `{1, ..., 9}`. -/
def onNineVertices (E : List Edge) : Bool :=
  E.all fun e =>
    decide (1 ≤ e.1 ∧ e.1 ≤ 9 ∧ 1 ≤ e.2.1 ∧ e.2.1 ≤ 9 ∧ 1 ≤ e.2.2 ∧ e.2.2 ≤ 9)

/-- `v` belongs to the edge `e`. -/
def memEdge (v : Nat) (e : Edge) : Bool :=
  decide (e.1 = v ∨ e.2.1 = v ∨ e.2.2 = v)

/-- The degree of the vertex `v`: the number of edges containing `v`. -/
def degree (E : List Edge) (v : Nat) : Nat :=
  (E.filter fun e => memEdge v e).length

/-- The colour in `{0, 1}` of vertex `v` in the 2-colouring encoded by `m`
(vertex `v` uses bit `v - 1` of `m`). -/
def colour2 (m v : Nat) : Nat := (m / 2 ^ (v - 1)) % 2

/-- `m` encodes a proper weak 2-colouring of `E`: no edge is monochromatic. -/
def proper2 (E : List Edge) (m : Nat) : Bool :=
  E.all fun e =>
    !(colour2 m e.1 == colour2 m e.2.1 && colour2 m e.2.1 == colour2 m e.2.2)

/-- `E` is 2-colourable (weak vertex-colouring); the search covers all 2^9
colourings of the 9 possible vertices. -/
def twoColourable (E : List Edge) : Bool :=
  (List.range 512).any fun m => proper2 E m

/-- The colour in `{0, 1, 2}` of vertex `v` in the 3-colouring encoded by `m`
(vertex `v` uses the `v - 1`-th base-3 digit of `m`). -/
def colour3 (m v : Nat) : Nat := (m / 3 ^ (v - 1)) % 3

/-- `m` encodes a proper weak 3-colouring of `E`. -/
def proper3 (E : List Edge) (m : Nat) : Bool :=
  E.all fun e =>
    !(colour3 m e.1 == colour3 m e.2.1 && colour3 m e.2.1 == colour3 m e.2.2)

/-- `E` is 3-colourable. -/
def threeColourable (E : List Edge) : Bool :=
  (List.range 19683).any fun m => proper3 E m

/-- `H - e`: delete the edge `e`. -/
def deleteEdge (E : List Edge) (e : Edge) : List Edge :=
  E.filter fun f => f != e

/-- `H - v`: delete the vertex `v` and every edge containing it. -/
def deleteVertex (E : List Edge) (v : Nat) : List Edge :=
  E.filter fun e => !memEdge v e

/-- Every edge of `H` is a triple of distinct vertices in `{1, ..., 9}`. -/
theorem h_uniform3 : isUniform3 H = true := by decide

theorem h_on_nine : onNineVertices H = true := by decide

/-- Degree bounds: vertex 1 has degree 10 and every vertex `v ≤ 9` has
degree at least 7.  In particular `delta(H) = 7`. -/
theorem h_degree_one : degree H 1 = 10 := by decide

theorem h_min_degree :
    ∀ v ∈ List.range 10, 1 ≤ v → 7 ≤ degree H v := by decide

/-- `H` is not 2-colourable (so `chi(H) ≥ 3`). -/
theorem h_not_two_colourable : twoColourable H = false := by decide

/-- `H` is 3-colourable: the colouring `m = 10458` has base-3 digits
`(0,0,1,0,0,1,2,1,1)` on vertices `1, ..., 9`. -/
theorem h_three_colourable : proper3 H 10458 = true := by decide

/-- `H` is edge-critical: deleting any single edge makes it 2-colourable. -/
theorem h_edge_critical :
    ∀ e ∈ H, twoColourable (deleteEdge H e) = true := by decide

/-- `H` is vertex-critical: deleting any single vertex makes it 2-colourable. -/
theorem h_vertex_critical :
    ∀ v ∈ List.range 10, 1 ≤ v → twoColourable (deleteVertex H v) = true := by
  decide

/-- The graph `H` is 3-chromatic: not 2-colourable and 3-colourable. -/
theorem h_chromatic_three :
    twoColourable H = false ∧ proper3 H 10458 = true :=
  ⟨h_not_two_colourable, h_three_colourable⟩

/-- **JSP-000690, positive answer (chromatic interpretation).** There exists a
3-uniform hypergraph on 9 vertices that is 3-chromatic-critical (χ = 3, and
deleting any single edge or any single vertex makes it 2-colourable) and has
minimum degree at least 7. -/
theorem jsp_000690 :
    isUniform3 H = true ∧ onNineVertices H = true ∧
      twoColourable H = false ∧ proper3 H 10458 = true ∧
      (∀ e ∈ H, twoColourable (deleteEdge H e) = true) ∧
      (∀ v ∈ List.range 10, 1 ≤ v → twoColourable (deleteVertex H v) = true) ∧
      (∀ v ∈ List.range 10, 1 ≤ v → 7 ≤ degree H v) :=
  ⟨h_uniform3, h_on_nine, h_not_two_colourable, h_three_colourable,
    h_edge_critical, h_vertex_critical, h_min_degree⟩

end Jsp000690
