import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder

abbrev KechrimparisBaeQubit.QubitMatrix := Matrix (Fin 2) (Fin 2) ℂ

abbrev KechrimparisBaeQubit.QubitMap :=
  KechrimparisBaeQubit.QubitMatrix →ₗ[ℂ] KechrimparisBaeQubit.QubitMatrix

/-- The map N ⊗ id on the qubit and an ancillary space of dimension k.
The tensor-product matrix-unit basis is reindexed by joint row and column. -/
noncomputable def KechrimparisBaeQubit.ancillaExtension
    (N : KechrimparisBaeQubit.QubitMap) (k : ℕ) :
    Matrix (Fin 2 × Fin k) (Fin 2 × Fin k) ℂ →ₗ[ℂ]
      Matrix (Fin 2 × Fin k) (Fin 2 × Fin k) ℂ :=
  let tensorBasis := (Matrix.stdBasis ℂ (Fin 2) (Fin 2)).tensorProduct
    (Matrix.stdBasis ℂ (Fin k) (Fin k))
  let jointBasis := Matrix.stdBasis ℂ (Fin 2 × Fin k) (Fin 2 × Fin k)
  let jointIndices := Equiv.prodProdProdComm (Fin 2) (Fin 2) (Fin k) (Fin k)
  let entries := LinearMap.toMatrix tensorBasis tensorBasis
    (TensorProduct.map N (LinearMap.id :
      Matrix (Fin k) (Fin k) ℂ →ₗ[ℂ] Matrix (Fin k) (Fin k) ℂ))
  Matrix.toLin jointBasis jointBasis (Matrix.reindex jointIndices jointIndices entries)

/-- Complete positivity tests every finite ancillary dimension. -/
def KechrimparisBaeQubit.IsCPTP (N : KechrimparisBaeQubit.QubitMap) : Prop :=
  (∀ (k : ℕ) ⦃X : Matrix (Fin 2 × Fin k) (Fin 2 × Fin k) ℂ⦄,
    X.PosSemidef → (KechrimparisBaeQubit.ancillaExtension N k X).PosSemidef) ∧
  ∀ A, Matrix.trace (N A) = Matrix.trace A

def KechrimparisBaeQubit.IsDensity (A : KechrimparisBaeQubit.QubitMatrix) : Prop :=
  A.PosSemidef ∧ Matrix.trace A = 1

def KechrimparisBaeQubit.IsPOVM {n : ℕ}
    (M : Fin n → KechrimparisBaeQubit.QubitMatrix) : Prop :=
  (∀ i, (M i).PosSemidef) ∧ ∑ i, M i = 1

def KechrimparisBaeQubit.IsOptimalPOVM {n : ℕ} (q : Fin n → ℝ)
    (ρ M : Fin n → KechrimparisBaeQubit.QubitMatrix) : Prop :=
  KechrimparisBaeQubit.IsPOVM M ∧ ∀ F, KechrimparisBaeQubit.IsPOVM F →
    ∑ i, q i * (Matrix.trace (ρ i * F i)).re ≤
    ∑ i, q i * (Matrix.trace (ρ i * M i)).re

/-- An OMP channel shares at least one optimal POVM with the input ensemble. -/
def KechrimparisBaeQubit.IsOMP {n : ℕ} (q : Fin n → ℝ)
    (ρ : Fin n → KechrimparisBaeQubit.QubitMatrix)
    (N : KechrimparisBaeQubit.QubitMap) : Prop :=
  ∃ M, KechrimparisBaeQubit.IsOptimalPOVM q ρ M ∧
    KechrimparisBaeQubit.IsOptimalPOVM q (fun i => N (ρ i)) M

def KechrimparisBaeQubit.IsIsolated {n : ℕ} (q : Fin n → ℝ)
    (ρ : Fin n → KechrimparisBaeQubit.QubitMatrix) : Prop :=
  ∀ N, KechrimparisBaeQubit.IsCPTP N → KechrimparisBaeQubit.IsOMP q ρ N →
    N = LinearMap.id

/-- The expectation in the first open problem of the Conclusions. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (q : Fin n → ℝ) (ρ : Fin n → KechrimparisBaeQubit.QubitMatrix),
    (∀ i, 0 < q i) → ∑ i, q i = 1 → (∀ i, KechrimparisBaeQubit.IsDensity (ρ i)) →
    ¬ KechrimparisBaeQubit.IsIsolated q ρ
