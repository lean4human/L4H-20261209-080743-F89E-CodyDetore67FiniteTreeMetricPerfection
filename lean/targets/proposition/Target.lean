import Mathlib

/-- A shortest walk in its own graph with at most `d` edges. -/
def CodyDetoreQuestion67.Geodesic {V : Type*} {G : SimpleGraph V} {a b : V}
    (p : G.Walk a b) (d : ℕ) : Prop :=
  p.length = G.dist a b ∧ p.length ≤ d

/-- Every `k`-element subset lies on one bounded geodesic. -/
def CodyDetoreQuestion67.MetricClique {V : Type*} (G : SimpleGraph V) (k d : ℕ)
    (S : Finset V) : Prop :=
  ∀ U : Finset V, U ⊆ S → U.card = k →
    ∃ (a b : V) (p : G.Walk a b), CodyDetoreQuestion67.Geodesic p d ∧
      ∀ x ∈ U, x ∈ p.support

/-- Each color occurs on fewer than `k` distinct vertices of any bounded geodesic. -/
def CodyDetoreQuestion67.Proper {V : Type*} [DecidableEq V] (G : SimpleGraph V) (k d : ℕ)
    {c : ℕ} (f : V → Fin c) : Prop :=
  ∀ (a b : V) (p : G.Walk a b), CodyDetoreQuestion67.Geodesic p d → ∀ j : Fin c,
    (p.support.toFinset.filter fun x => f x = j).card < k

/-- The positive palette sizes admitting a proper coloring. -/
def CodyDetoreQuestion67.HasColoring {V : Type*} [DecidableEq V] (G : SimpleGraph V)
    (k d c : ℕ) : Prop :=
  0 < c ∧ ∃ f : V → Fin c, CodyDetoreQuestion67.Proper G k d f

/-- The cardinalities attained by bounded-geodesic cliques. -/
def CodyDetoreQuestion67.CliqueSize {V : Type*} (G : SimpleGraph V) (k d : ℕ) : Set ℕ :=
  {n | ∃ S : Finset V, CodyDetoreQuestion67.MetricClique G k d S ∧ S.card = n}

/-- Cody–Detore Question 6.7. The embedding presents a nonempty induced subgraph. -/
def wishpool_target_prop : Prop :=
  ∀ (V W : Type) [Finite V] [Finite W] [Nonempty W] [DecidableEq W]
    (T : SimpleGraph V) (H : SimpleGraph W) (e : W ↪ V),
    T.IsTree → (∀ a b, H.Adj a b ↔ T.Adj (e a) (e b)) →
    ∀ k d : ℕ, 1 ≤ d → 2 ≤ k → k ≤ d + 1 →
    ∃ ω χ : ℕ, IsGreatest (CodyDetoreQuestion67.CliqueSize H k d) ω ∧
      IsLeast {c | CodyDetoreQuestion67.HasColoring H k d c} χ ∧
      χ = (ω + (k - 2)) / (k - 1)
