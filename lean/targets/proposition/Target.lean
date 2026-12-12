import Mathlib

open Filter Set Topology
open scoped BigOperators

/-- Evaluate a full ordered binary tree. A nil node represents one leaf. -/
noncomputable def buiEvaluate {d : ℕ}
    (coefficients : Fin d → Fin d → Fin d → ℝ) (seed : Fin d → ℝ) :
    BinaryTree Unit → Fin d → ℝ
  | .nil => seed
  | .node _ left right => fun k =>
      ∑ i : Fin d, ∑ j : Fin d,
        coefficients k i j * buiEvaluate coefficients seed left i *
          buiEvaluate coefficients seed right j

/-- All root coordinates attained by bracketings with the given leaf count. -/
noncomputable def buiCoordinates {d : ℕ} (coefficients : Fin d → Fin d → Fin d → ℝ)
    (seed : Fin d → ℝ) (leaves : ℕ) : Set ℝ :=
  {v | ∃ tree : BinaryTree Unit,
    tree.numLeaves = leaves ∧ ∃ k : Fin d, buiEvaluate coefficients seed tree k = v}

/-- The sequence is indexed by one less than the positive leaf count. -/
def buiHasGrowthRate {d : ℕ} (coefficients : Fin d → Fin d → Fin d → ℝ)
    (seed : Fin d → ℝ) (rate : ℝ) : Prop :=
  ∃ g : ℕ → ℝ,
    (∀ n : ℕ, IsGreatest (buiCoordinates coefficients seed (n + 1)) (g n)) ∧
    Tendsto (fun n : ℕ => g n ^ (1 / ((n : ℝ) + 1))) atTop (𝓝 rate)

abbrev BuiRationalCode := ℕ × ℕ

abbrev BuiThresholdCode := ℕ × ℕ × ℕ

abbrev BuiGrowthInput :=
  ℕ × List BuiRationalCode × List BuiRationalCode × BuiThresholdCode

/-- Coefficients are listed in output, left-input, right-input index order. -/
noncomputable def buiDecodeCoefficients (d : ℕ) (entries : List BuiRationalCode)
    (k i j : Fin d) : ℝ :=
  let entry := (entries[(k.val * d + i.val) * d + j.val]?).getD (0, 0)
  (entry.1 : ℝ) / ((entry.2 : ℝ) + 1)

noncomputable def buiDecodeSeed (d : ℕ) (entries : List BuiRationalCode)
    (k : Fin d) : ℝ :=
  let entry := (entries[k.val]?).getD (0, 0)
  ((entry.1 : ℝ) + 1) / ((entry.2 : ℝ) + 1)

noncomputable def buiDecodeThreshold (entry : BuiThresholdCode) : ℝ :=
  ((entry.1 : ℝ) - (entry.2.1 : ℝ)) / ((entry.2.2 : ℝ) + 1)

/-- Uniform decidability of the inequality in Bui's Question 2 on exact rational inputs. -/
def wishpool_target_prop : Prop :=
  ∃ decideInput : BuiGrowthInput → Bool,
    Computable decideInput ∧
    ∀ (d : ℕ) (coefficients seed : List BuiRationalCode) (threshold : BuiThresholdCode),
      0 < d → coefficients.length = d * d * d → seed.length = d →
        ∃ rate : ℝ,
          buiHasGrowthRate (buiDecodeCoefficients d coefficients) (buiDecodeSeed d seed) rate ∧
          (decideInput (d, coefficients, seed, threshold) = true ↔
            rate ≠ buiDecodeThreshold threshold)
