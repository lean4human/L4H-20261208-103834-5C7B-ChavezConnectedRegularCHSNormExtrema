import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Circulant
import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs

open Classical in
noncomputable def connectedRegularCHSNorm {n : ℕ} (G : SimpleGraph (Fin n)) (d : ℕ) : ℝ :=
  (MvPolynomial.eval
    (Matrix.IsHermitian.eigenvalues (A := G.adjMatrix ℝ)
      (Matrix.isHermitian_iff_isSymm.mpr G.isSymm_adjMatrix))
    (MvPolynomial.hsymm (Fin n) ℝ d)) ^ ((1 : ℝ) / d)

open Classical in
def wishpool_target_prop : Prop :=
  ∀ (n m : ℕ), 3 ≤ n → 1 ≤ m →
    ((SimpleGraph.cycleGraph n).Connected ∧
      (∃ r, (SimpleGraph.cycleGraph n).IsRegularOfDegree r) ∧
      (⊤ : SimpleGraph (Fin n)).Connected ∧
      (∃ r, (⊤ : SimpleGraph (Fin n)).IsRegularOfDegree r)) ∧
    ∀ G : SimpleGraph (Fin n), G.Connected → (∃ r, G.IsRegularOfDegree r) →
      connectedRegularCHSNorm (SimpleGraph.cycleGraph n) (2 * m) ≤
        connectedRegularCHSNorm G (2 * m) ∧
      connectedRegularCHSNorm G (2 * m) ≤
        connectedRegularCHSNorm (⊤ : SimpleGraph (Fin n)) (2 * m)
