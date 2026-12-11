import Mathlib

open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder

def wishpool_target_prop : Prop :=
  let hockeyStick {n : Type} [Fintype n] [DecidableEq n]
      (gamma : ℝ) (rho sigma : Matrix n n ℂ) : ℝ :=
    (Matrix.trace ((rho - gamma • sigma)⁺)).re
  let marginal {R A : Type} [Fintype A]
      (X : Matrix (R × A) (R × A) ℂ) : Matrix R R ℂ :=
    fun i j => ∑ a : A, X (i, a) (j, a)
  ∀ (A B : Type) (fA : Fintype A) (dA : DecidableEq A)
    (fB : Fintype B) (dB : DecidableEq B),
    letI := fA
    letI := dA
    letI := fB
    letI := dB
    ∀ channel : CompletelyPositiveMap (CStarMatrix A A ℂ) (CStarMatrix B B ℂ),
      (∀ X : CStarMatrix A A ℂ, Matrix.trace (channel X) = Matrix.trace X) →
      let amplify {R : Type} (X : Matrix (R × A) (R × A) ℂ) :
          Matrix (R × B) (R × B) ℂ :=
        fun i j =>
          (CStarMatrix.ofMatrix.symm
            (channel (CStarMatrix.ofMatrix (fun a b => X (i.1, a) (j.1, b))))) i.2 j.2
      let coefficient (gamma : ℝ) (orthogonal : Bool) : ℝ :=
        sSup (insert 0 {ratio : ℝ | ∃ (R : Type) (fR : Fintype R) (dR : DecidableEq R),
          letI := fR
          letI := dR
          ∃ rho sigma : Matrix (R × A) (R × A) ℂ,
            rho.PosSemidef ∧ rho.trace = 1 ∧ sigma.PosSemidef ∧ sigma.trace = 1 ∧
            marginal rho = marginal sigma ∧ (orthogonal = true → rho * sigma = 0) ∧
            0 < hockeyStick gamma rho sigma ∧
            ratio = hockeyStick gamma (amplify rho) (amplify sigma) /
              hockeyStick gamma rho sigma})
      (∀ gamma : ℝ, 1 ≤ gamma → coefficient gamma true = coefficient gamma false) ∧
        AntitoneOn (fun gamma => coefficient gamma false) (Set.Ici 1)
