/-
  Audit bridge for JSP-000690 (harness file; not part of the submitted proof).

  Independent reading of the catalog statement:
    "Is there a three-uniform, three-chromatic-critical hypergraph with
     minimum degree at least seven?"

  This file re-implements the colouring tests independently (using
  `Nat.testBit` for 2-colourings and an explicit list colouring for the
  3-colouring), restates the question as a proposition, and proves it from
  the submitted theorem.
-/
import Jsp000690

namespace AuditBridge

open Jsp000690

/-- Independent 2-colour test using `Nat.testBit` (bit `v - 1` is the colour of
vertex `v`). -/
def colour2bit (m v : Nat) : Bool := Nat.testBit m (v - 1)

def proper2bit (E : List Edge) (m : Nat) : Bool :=
  E.all fun e =>
    !(colour2bit m e.1 == colour2bit m e.2.1 &&
      colour2bit m e.2.1 == colour2bit m e.2.2)

/-- `E` is 2-colourable (independent bit formulation). -/
def twoColourableBit (E : List Edge) : Bool :=
  (List.range 512).any fun m => proper2bit E m

/-- An independent 3-colouring witness as a list of nine colours (the `i`-th
entry is the colour of vertex `i + 1`). -/
def colouring3 : List Nat := [0, 0, 1, 0, 0, 1, 2, 1, 1]

def listColour (c : List Nat) (v : Nat) : Nat := c.getD (v - 1) 0

def properList (k : Nat) (c : List Nat) (E : List Edge) : Bool :=
  (c.length == 9) && (c.all fun x => x < k) &&
  E.all fun e =>
    !(listColour c e.1 == listColour c e.2.1 &&
      listColour c e.2.1 == listColour c e.2.2)

/-- The intended statement (chromatic interpretation of 3-criticality):
there is a 3-uniform hypergraph on 9 vertices with chromatic number 3, minimum
degree at least 7, and deleting any edge or vertex makes it 2-colourable. -/
def IntendedStatement : Prop :=
  ∃ E : List Edge,
    isUniform3 E = true ∧ onNineVertices E = true ∧
      twoColourableBit E = false ∧ properList 3 colouring3 E = true ∧
      (∀ e ∈ E, twoColourableBit (deleteEdge E e) = true) ∧
      (∀ v ∈ List.range 10, 1 ≤ v →
        twoColourableBit (deleteVertex E v) = true) ∧
      (∀ v ∈ List.range 10, 1 ≤ v → 7 ≤ degree E v)

theorem colour2_lt_two (m v : Nat) : colour2 m v < 2 :=
  Nat.mod_lt _ (by decide)

theorem colour2bit_eq (m v : Nat) : colour2bit m v = (colour2 m v == 1) := by
  unfold colour2bit colour2
  rw [Nat.testBit_eq_decide_div_mod_eq]
  have hlt : (m / 2 ^ (v - 1)) % 2 < 2 := Nat.mod_lt _ (by decide)
  have h01 : (m / 2 ^ (v - 1)) % 2 = 0 ∨ (m / 2 ^ (v - 1)) % 2 = 1 := by omega
  rcases h01 with h | h
  · rw [h]; decide
  · rw [h]; decide

theorem bool_eq_of_lt_two {a b : Nat} (ha : a < 2) (hb : b < 2) :
    ((a == 1) == (b == 1)) = (a == b) := by
  have ha' : a = 0 ∨ a = 1 := by omega
  have hb' : b = 0 ∨ b = 1 := by omega
  rcases ha' with rfl | rfl <;> rcases hb' with rfl | rfl <;> decide

theorem edge_proper_eq (e : Edge) (m : Nat) :
    (!(colour2bit m e.1 == colour2bit m e.2.1 &&
        colour2bit m e.2.1 == colour2bit m e.2.2))
      = (!(colour2 m e.1 == colour2 m e.2.1 &&
           colour2 m e.2.1 == colour2 m e.2.2)) := by
  rw [colour2bit_eq, colour2bit_eq, colour2bit_eq]
  rw [bool_eq_of_lt_two (colour2_lt_two m e.1) (colour2_lt_two m e.2.1),
      bool_eq_of_lt_two (colour2_lt_two m e.2.1) (colour2_lt_two m e.2.2)]

theorem proper2bit_eq (E : List Edge) (m : Nat) :
    proper2bit E m = proper2 E m := by
  induction E with
  | nil => rfl
  | cons e es ih =>
      unfold proper2bit at *
      unfold proper2 at *
      rw [List.all_cons, List.all_cons, ih, edge_proper_eq]

theorem twoColourableBit_eq (E : List Edge) :
    twoColourableBit E = twoColourable E := by
  unfold twoColourableBit twoColourable
  induction (List.range 512) with
  | nil => rfl
  | cons m ms ih => simp [proper2bit_eq]

/-- The intended statement holds, by the submitted theorems. -/
theorem intended : IntendedStatement := by
  refine ⟨H, h_uniform3, h_on_nine, ?_, ?_, ?_, ?_, h_min_degree⟩
  · show twoColourableBit H = false
    rw [twoColourableBit_eq, h_not_two_colourable]
  · decide
  · intro e he
    show twoColourableBit (deleteEdge H e) = true
    rw [twoColourableBit_eq]
    exact h_edge_critical e he
  · intro v hv h1
    show twoColourableBit (deleteVertex H v) = true
    rw [twoColourableBit_eq]
    exact h_vertex_critical v hv h1

end AuditBridge
