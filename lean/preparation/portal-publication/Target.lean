import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Combinatorics.SimpleGraph.Metric

universe u

/-- The sum of the three distances of a vertex triple, with repetitions allowed. -/
noncomputable def HakKozerenkoTriameter.perimeter {V : Type*} (G : SimpleGraph V)
    (a : Fin 3 → V) : ℕ :=
  G.dist (a 0) (a 1) + G.dist (a 0) (a 2) + G.dist (a 1) (a 2)

noncomputable def HakKozerenkoTriameter.triameter {V : Type*} [Fintype V]
    (G : SimpleGraph V) : ℕ :=
  Finset.univ.sup (HakKozerenkoTriameter.perimeter G)

/-- The layer on chain i at a depth from zero through 2 q(i). -/
abbrev HakKozerenkoTriameter.Layer (q : Fin 3 → ℕ) :=
  Σ i : Fin 3, Fin (2 * q i + 1)

abbrev HakKozerenkoTriameter.BlockIndex (q : Fin 3 → ℕ) :=
  Option (Σ i : Fin 3, Fin (q i))

/-- The three depth-zero layers share a block. Each positive pair 2t−1, 2t is a block. -/
def HakKozerenkoTriameter.block {q : Fin 3 → ℕ}
    (x : HakKozerenkoTriameter.Layer q) : HakKozerenkoTriameter.BlockIndex q :=
  if h : x.2.val = 0 then none else
    some ⟨x.1, ⟨(x.2.val - 1) / 2, by
      have hd := x.2.isLt
      omega⟩⟩

/-- An interface joins consecutive layers from different blocks on the same chain. -/
def HakKozerenkoTriameter.Interface {q : Fin 3 → ℕ}
    (x y : HakKozerenkoTriameter.Layer q) : Prop :=
  x.1 = y.1 ∧
    ((x.2.val % 2 = 0 ∧ x.2.val + 1 = y.2.val) ∨
      (y.2.val % 2 = 0 ∧ y.2.val + 1 = x.2.val))

/-- The layer fibers partition the vertices into the central and peripheral cliques. -/
structure HakKozerenkoTriameter.CliqueChains {V : Type*} (G : SimpleGraph V)
    (q : Fin 3 → ℕ) (f : V → HakKozerenkoTriameter.Layer q) : Prop where
  layers_nonempty : Function.Surjective f
  within_cliques : ∀ x y, x ≠ y →
    HakKozerenkoTriameter.block (f x) = HakKozerenkoTriameter.block (f y) → G.Adj x y
  allowed_edges : ∀ x y, G.Adj x y →
    HakKozerenkoTriameter.block (f x) = HakKozerenkoTriameter.block (f y) ∨
      HakKozerenkoTriameter.Interface (f x) (f y)
  interfaces_nonempty : ∀ u v, HakKozerenkoTriameter.Interface u v →
    ∃ x y, G.Adj x y ∧ f x = u ∧ f y = v

/-- Hak–Kozerenko, Question 1 at k = 1, on the source's graph domain. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type u) [Fintype V] (G : SimpleGraph V), G.Connected → 3 ≤ Fintype.card V →
    (HakKozerenkoTriameter.triameter G = 4 * G.indepNum - 1 ↔
      ∃ (q : Fin 3 → ℕ) (f : V → HakKozerenkoTriameter.Layer q),
        HakKozerenkoTriameter.CliqueChains G q f)
