import Mathlib

universe u

/-- Forward metric shadowing, with the pseudo-orbit and the tracing orbit both starting at time zero. -/
def pengForwardShadowing {X : Type u} [MetricSpace X] (f : X → X) : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ δ : ℝ, 0 < δ ∧
      ∀ z : ℕ → X, (∀ i : ℕ, dist (f (z i)) (z (i + 1)) < δ) →
        ∃ x : X, ∀ i : ℕ, dist (Nat.rec (motive := fun _ => X) x (fun _ y => f y) i) (z i) < ε

/-- A one-sided, one-step shift of finite type with the product-subspace topology. -/
abbrev PengOneStepSFT (alphabetSize : ℕ) (allowed : Fin alphabetSize → Fin alphabetSize → Prop) :=
  {a : ℕ → Fin alphabetSize // ∀ i : ℕ, allowed (a i) (a (i + 1))}

def pengLeftShift {alphabetSize : ℕ} (allowed : Fin alphabetSize → Fin alphabetSize → Prop)
    (a : PengOneStepSFT alphabetSize allowed) : PengOneStepSFT alphabetSize allowed :=
  ⟨fun i => a.val (i + 1), fun i => a.property (i + 1)⟩

/-- Adjacent compatibility gives the inverse limit for a sequence, with its subspace topology. -/
abbrev PengSequenceLimit (Y : ℕ → Type) (bond : (n : ℕ) → Y (n + 1) → Y n) :=
  {y : (n : ℕ) → Y n // ∀ n : ℕ, bond n (y (n + 1)) = y n}

/-- Peng, arXiv:2606.14435v3, Remark 3.4. Conjugacy is expressed in each limit coordinate. -/
def wishpool_target_prop : Prop :=
  ∀ (X : Type u) [MetricSpace X] [CompactSpace X] (f : X → X),
    Continuous f →
    (∀ U : Set X, IsOpen U → ∀ x : X, x ∈ U →
      ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ V ⊆ U) →
    pengForwardShadowing f →
    ∃ (alphabetSize : ℕ → ℕ)
      (allowed : (n : ℕ) → Fin (alphabetSize n) → Fin (alphabetSize n) → Prop),
      let Y := fun n => PengOneStepSFT (alphabetSize n) (allowed n)
      let shift := fun n => pengLeftShift (allowed n)
      ∃ bond : (n : ℕ) → Y (n + 1) → Y n,
        (∀ n : ℕ, Continuous (bond n) ∧ Function.Surjective (bond n) ∧
          ∀ y : Y (n + 1), bond n (shift (n + 1) y) = shift n (bond n y)) ∧
        ∃ h : Homeomorph X (PengSequenceLimit Y bond),
          ∀ (x : X) (n : ℕ), (h (f x)).val n = shift n ((h x).val n)
