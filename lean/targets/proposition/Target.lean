import Mathlib

open scoped BigOperators

/-- A partial order is respected when its comparisons agree with these ranks. -/
structure RelativeDimensionBlocks.PartialExtension (α : Type) where
  domain : Finset α
  rank : {x : α // x ∈ domain} ≃ Fin domain.card

/-- Each pair is covered, and each ordered incomparable pair has a reversal. -/
def RelativeDimensionBlocks.IsLocalRealizer {α : Type} [PartialOrder α]
    (vertices : Finset α) {t : ℕ}
    (orders : Fin t → RelativeDimensionBlocks.PartialExtension α) : Prop :=
  (∀ i : Fin t, (orders i).domain ⊆ vertices) ∧
  (∀ (i : Fin t) (x y : {x : α // x ∈ (orders i).domain}),
    x.1 ≤ y.1 → (orders i).rank x ≤ (orders i).rank y) ∧
  (∀ x ∈ vertices, ∀ y ∈ vertices,
    ∃ i : Fin t, x ∈ (orders i).domain ∧ y ∈ (orders i).domain) ∧
  (∀ x ∈ vertices, ∀ y ∈ vertices, ¬ x ≤ y → ¬ y ≤ x →
    ∃ (i : Fin t) (hx : x ∈ (orders i).domain) (hy : y ∈ (orders i).domain),
      (orders i).rank ⟨y, hy⟩ < (orders i).rank ⟨x, hx⟩)

/-- Repetitions can be removed without increasing the total occurrence cost. -/
def RelativeDimensionBlocks.AtMost {α : Type} [PartialOrder α]
    (vertices : Finset α) (bound : ℝ) : Prop :=
  ∃ (t : ℕ) (orders : Fin t → RelativeDimensionBlocks.PartialExtension α),
    RelativeDimensionBlocks.IsLocalRealizer vertices orders ∧
    (∑ i : Fin t, ((orders i).domain.card : ℝ)) / (vertices.card : ℝ) ≤ bound

def RelativeDimensionBlocks.IsCover {α : Type} [PartialOrder α] (x y : α) : Prop :=
  x < y ∧ ¬ ∃ z : α, x < z ∧ z < y

/-- Paths use covers of the ambient poset and stay in the given vertex set. -/
def RelativeDimensionBlocks.IsConnectedOn {α : Type} [PartialOrder α]
    (vertices : Finset α) : Prop :=
  vertices.Nonempty ∧
  ∀ x ∈ vertices, ∀ y ∈ vertices,
    Relation.ReflTransGen
      (fun a b : α => a ∈ vertices ∧ b ∈ vertices ∧
        (RelativeDimensionBlocks.IsCover a b ∨ RelativeDimensionBlocks.IsCover b a)) x y

def RelativeDimensionBlocks.IsTwoConnected {α : Type} [PartialOrder α] [DecidableEq α]
    (vertices : Finset α) : Prop :=
  3 ≤ vertices.card ∧
    RelativeDimensionBlocks.IsConnectedOn vertices ∧
    ∀ x ∈ vertices, RelativeDimensionBlocks.IsConnectedOn (vertices.erase x)

def RelativeDimensionBlocks.IsBlock {α : Type} [PartialOrder α] [DecidableEq α]
    (vertices : Finset α) : Prop :=
  RelativeDimensionBlocks.IsTwoConnected vertices ∧
    ∀ larger : Finset α, vertices ⊆ larger →
      RelativeDimensionBlocks.IsTwoConnected larger → larger = vertices

/-- The positive assertion in Question 4 of Relative Dimension of Posets. -/
def wishpool_target_prop : Prop :=
  ∃ f : ℝ → ℝ, ∀ (d : ℝ) (n : ℕ) (P : PartialOrder (Fin n)),
    letI : PartialOrder (Fin n) := P
    let allVertices : Finset (Fin n) := Finset.univ
    RelativeDimensionBlocks.IsConnectedOn allVertices →
    (∀ B : Finset (Fin n), RelativeDimensionBlocks.IsBlock B →
      RelativeDimensionBlocks.AtMost B d) →
    RelativeDimensionBlocks.AtMost allVertices (f d)
