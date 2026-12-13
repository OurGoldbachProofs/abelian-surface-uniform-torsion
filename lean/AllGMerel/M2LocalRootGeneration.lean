import Mathlib.Data.Matrix.Basis
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Finite.Perm
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.LinearAlgebra.Matrix.Adjugate

/-!
# The split/hyperbolic root-generation step in M2

This file proves the matrix algebra and the finite-permutation part of
the large-prime step. It does not identify hyperspecial subgroups of the
actual adelic stabilizer, prove M1, or prove the bounded-prime step.
-/

namespace AllGMerel.M2Local

open scoped BigOperators

universe u v

variable {ι : Type u} {R : Type v}

abbrev Signed (ι : Type u) := ι × Bool

def reflect (i : Signed ι) : Signed ι := (i.1, !i.2)

@[simp] theorem reflect_fst (i : Signed ι) : (reflect i).1 = i.1 := rfl

@[simp] theorem reflect_reflect (i : Signed ι) : reflect (reflect i) = i := by
  rcases i with ⟨a, b⟩
  cases b <;> rfl

theorem reflect_injective : Function.Injective (@reflect ι) := by
  intro i j h
  simpa only [reflect_reflect] using congrArg reflect h

variable [Fintype ι] [DecidableEq ι] [Ring R]

/-- The two entries of a root difference. The reflected entry may have
any sign or involution; the zero terms below do not depend on it. -/
def rootDiff (i j : Signed ι) (a b : R) : Matrix (Signed ι) (Signed ι) R :=
  Matrix.single i j a - Matrix.single (reflect j) (reflect i) b

/-- The large-prime matrix-unit identity, including k = reflect i. -/
theorem rootDiff_mul (i j k : Signed ι) (a b c : R)
    (hij : i.1 ≠ j.1) (hjk : j.1 ≠ k.1) (hik : i ≠ k) :
    rootDiff i j a b * rootDiff j k 1 c = Matrix.single i k a := by
  have h₁ : j ≠ reflect k := by
    intro h
    have h' := congrArg (fun x : Signed ι => x.1) h
    exact hjk h'
  have h₂ : reflect i ≠ j := by
    intro h
    have h' := congrArg (fun x : Signed ι => x.1) h
    exact hij h'
  have h₃ : reflect i ≠ reflect k := fun h => hik (reflect_injective h)
  simp [rootDiff, sub_mul, mul_sub, h₁, h₂, h₃]

/-- Each root difference within distinct unsigned pairs squares to zero. -/
theorem rootDiff_mul_self (i j : Signed ι) (a b : R) (hij : i.1 ≠ j.1) :
    rootDiff i j a b * rootDiff i j a b = 0 := by
  have h₁ : j ≠ i := by
    intro h
    have h' := congrArg (fun x : Signed ι => x.1) h
    exact hij h'.symm
  have h₂ : j ≠ reflect j := by rcases j with ⟨u, v⟩; cases v <;> simp [reflect]
  have h₃ : reflect i ≠ i := by rcases i with ⟨u, v⟩; cases v <;> simp [reflect]
  have h₄ : reflect i ≠ reflect j := by
    intro h
    have h' := congrArg (fun x : Signed ι => x.1) h
    exact hij h'
  simp [rootDiff, sub_mul, mul_sub, h₁, h₂, h₃, h₄]

/-- Generation of the whole matrix ring, from membership of the
reflected roots in a subring. No commutativity of coefficients is needed. -/
theorem all_matrices_mem
    (S : Subring (Matrix (Signed ι) (Signed ι) R))
    (extraPair : ∀ u v : ι, ∃ w : ι, u ≠ w ∧ w ≠ v)
    (mate : Signed ι → Signed ι → R → R)
    (roots : ∀ i j a, i.1 ≠ j.1 → rootDiff i j a (mate i j a) ∈ S)
    (M : Matrix (Signed ι) (Signed ι) R) : M ∈ S := by
  have off : ∀ (i k : Signed ι) (a : R), i ≠ k → Matrix.single i k a ∈ S := by
    intro i k a hik
    obtain ⟨w, hiw, hwk⟩ := extraPair i.1 k.1
    let j : Signed ι := (w, false)
    have hm := S.mul_mem (roots i j a hiw) (roots j k 1 hwk)
    rwa [rootDiff_mul i j k a (mate i j a) (mate j k 1) hiw hwk hik] at hm
  have all : ∀ (i k : Signed ι) (a : R), Matrix.single i k a ∈ S := by
    intro i k a
    by_cases h : i = k
    · subst k
      obtain ⟨w, hiw, _⟩ := extraPair i.1 i.1
      let j : Signed ι := (w, false)
      have hij : i ≠ j := fun h => hiw (congrArg Prod.fst h)
      have hm := S.mul_mem (off i j a hij) (off j i 1 hij.symm)
      simpa using hm
    · exact off i k a h
  rw [Matrix.matrix_eq_sum_single M]
  exact S.sum_mem fun i _ => S.sum_mem fun j _ => all i j (M i j)

/-- A nilpotent root raised to the coset-action exponent. -/
theorem one_add_pow_of_mul_self_eq_zero {B : Type*} [Ring B] (X : B)
    (h : X * X = 0) (n : ℕ) : (1 + X) ^ n = 1 + n • X := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hz : (n • X) * X = 0 := by rw [nsmul_eq_mul, mul_assoc, h, mul_zero]
    rw [pow_succ, ih, add_mul, one_mul, mul_add, mul_one, hz,
      add_zero, succ_nsmul]
    ac_rfl

/-- Once the bounded coset action forces every N-th root power into the order,
invert N in the additive parameter to obtain the root differences themselves. -/
theorem all_matrices_mem_of_root_powers
    (S : Subring (Matrix (Signed ι) (Signed ι) R))
    (extraPair : ∀ u v : ι, ∃ w : ι, u ≠ w ∧ w ≠ v)
    (mate : Signed ι → Signed ι → R →+ R)
    (N : ℕ) (unitsOnParameters : Function.Surjective fun z : R => N • z)
    (rootPowers : ∀ i j a, i.1 ≠ j.1 →
      (1 + rootDiff i j a (mate i j a)) ^ N ∈ S)
    (M : Matrix (Signed ι) (Signed ι) R) : M ∈ S := by
  apply all_matrices_mem S extraPair (fun i j => mate i j) _ M
  intro i j a hij
  obtain ⟨b, hb⟩ := unitsOnParameters a
  change N • b = a at hb
  let f : R →+ Matrix (Signed ι) (Signed ι) R :=
    Matrix.singleAddMonoidHom i j -
      (Matrix.singleAddMonoidHom (reflect j) (reflect i)).comp (mate i j)
  have happly (x : R) : f x = rootDiff i j x (mate i j x) := rfl
  have hscale : N • rootDiff i j b (mate i j b) = rootDiff i j a (mate i j a) := by
    rw [← happly b, ← map_nsmul, hb, happly]
  have hp := rootPowers i j b hij
  rw [one_add_pow_of_mul_self_eq_zero _ (rootDiff_mul_self i j b (mate i j b) hij),
    hscale] at hp
  simpa using S.sub_mem hp S.one_mem





/-- The finite coset action kills factorial powers, even for nonnormal H. -/
theorem pow_factorial_mem_of_coset_bound {G : Type*} [Group G]
    (H : Subgroup G) [Finite (G ⧸ H)] (B : ℕ)
    (bound : Nat.card (G ⧸ H) ≤ B) (g : G) : g ^ B.factorial ∈ H := by
  let f := MulAction.toPermHom G (G ⧸ H)
  have hx : (f g) ^ Nat.card (Equiv.Perm (G ⧸ H)) = 1 := pow_card_eq_one'
  rw [Nat.card_perm] at hx
  obtain ⟨k, hk⟩ := Nat.factorial_dvd_factorial bound
  have hk' : (f g) ^ B.factorial = 1 := by rw [hk, pow_mul, hx, one_pow]
  have hmem : g ^ B.factorial ∈ f.ker := by
    apply MonoidHom.mem_ker.mpr
    rw [map_pow]
    exact hk'
  apply H.normalCore_le
  rw [H.normalCore_eq_ker]
  exact hmem

/-- The needed invertibility is automatic on the actual p-adic integer parameters. -/
theorem padic_factorial_surjective (p B : ℕ) [Fact p.Prime] (h : B < p) :
    Function.Surjective fun z : ℤ_[p] => B.factorial • z := by
  have hu : IsUnit (B.factorial : ℤ_[p]) :=
    PadicInt.isUnit_iff.mpr <|
      PadicInt.norm_natCast_eq_one_iff.mpr ((Fact.out : p.Prime).coprime_factorial_of_lt h)
  obtain ⟨u, hu⟩ := hu
  intro a
  refine ⟨(↑(u⁻¹) : ℤ_[p]) * a, ?_⟩
  change B.factorial • ((↑(u⁻¹) : ℤ_[p]) * a) = a
  rw [nsmul_eq_mul, ← hu, ← mul_assoc]
  simp

/-- The split large-prime step starting at a finite-index stabilizer
and actual root elements, not at a pre-assumed power condition. -/
theorem all_matrices_mem_of_coset_action_padic
    {G : Type*} [Group G] (H : Subgroup G) [Finite (G ⧸ H)]
    (p B : ℕ) [Fact p.Prime] (hlarge : B < p) (bound : Nat.card (G ⧸ H) ≤ B)
    (ρ : G →* (Matrix (Signed ι) (Signed ι) ℤ_[p])ˣ)
    (S : Subring (Matrix (Signed ι) (Signed ι) ℤ_[p]))
    (stabilizes : ∀ g ∈ H, (↑(ρ g) : Matrix (Signed ι) (Signed ι) ℤ_[p]) ∈ S)
    (extraPair : ∀ u v : ι, ∃ w : ι, u ≠ w ∧ w ≠ v)
    (mate : Signed ι → Signed ι → ℤ_[p] →+ ℤ_[p])
    (rootLifts : ∀ i j a, i.1 ≠ j.1 →
      ∃ g : G, (↑(ρ g) : Matrix (Signed ι) (Signed ι) ℤ_[p]) =
        1 + rootDiff i j a (mate i j a))
    (M : Matrix (Signed ι) (Signed ι) ℤ_[p]) : M ∈ S := by
  apply all_matrices_mem_of_root_powers S extraPair mate B.factorial
    (padic_factorial_surjective p B hlarge) _ M
  intro i j a hij
  obtain ⟨g, hg⟩ := rootLifts i j a hij
  have hp := stabilizes (g ^ B.factorial) (pow_factorial_mem_of_coset_bound H B bound g)
  rw [map_pow, Units.val_pow_eq_pow_val, hg] at hp
  exact hp

#print axioms rootDiff_mul
#print axioms all_matrices_mem_of_coset_action_padic





/-- The ring of coefficient matrices that preserve a specified submodule
under a ring representation. This realizes the order predicate by actual
membership, rather than an abstract Prop-valued evaluator. -/
def preservingSubmodule {B S V : Type*} [Ring B] [Ring S]
    [AddCommGroup V] [Module S V]
    (act : B →+* Module.End S V) (L : Submodule S V) : Subring B where
  carrier := {b | ∀ x ∈ L, (act b) x ∈ L}
  zero_mem' := by intro x hx; simpa only [map_zero, LinearMap.zero_apply] using L.zero_mem
  one_mem' := by intro x hx; rw [map_one]; exact hx
  add_mem' := by
    intro a b ha hb x hx
    simpa only [map_add, LinearMap.add_apply] using L.add_mem (ha x hx) (hb x hx)
  mul_mem' := by
    intro a b ha hb x hx
    rw [map_mul]
    exact ha ((act b) x) (hb x hx)
  neg_mem' := by
    intro a ha x hx
    simpa only [map_neg, LinearMap.neg_apply] using L.neg_mem (ha x hx)

/-- The preceding large-prime result as a statement about an actual
specified stable lattice (allowing any module and any coefficient action). -/
theorem padic_matrices_preserve_lattice
    {G S V : Type*} [Group G] [Ring S] [AddCommGroup V] [Module S V]
    (H : Subgroup G) [Finite (G ⧸ H)] (p B : ℕ) [Fact p.Prime]
    (hlarge : B < p) (bound : Nat.card (G ⧸ H) ≤ B)
    (ρ : G →* (Matrix (Signed ι) (Signed ι) ℤ_[p])ˣ)
    (act : Matrix (Signed ι) (Signed ι) ℤ_[p] →+* Module.End S V)
    (L : Submodule S V)
    (stabilizes : ∀ g ∈ H, ∀ x ∈ L, act (↑(ρ g)) x ∈ L)
    (extraPair : ∀ u v : ι, ∃ w : ι, u ≠ w ∧ w ≠ v)
    (mate : Signed ι → Signed ι → ℤ_[p] →+ ℤ_[p])
    (rootLifts : ∀ i j a, i.1 ≠ j.1 →
      ∃ g : G, (↑(ρ g) : Matrix (Signed ι) (Signed ι) ℤ_[p]) =
        1 + rootDiff i j a (mate i j a))
    (M : Matrix (Signed ι) (Signed ι) ℤ_[p]) (x : V) (hx : x ∈ L) :
    act M x ∈ L := by
  have hM := all_matrices_mem_of_coset_action_padic H p B hlarge bound ρ
    (preservingSubmodule act L) stabilizes extraPair mate rootLifts M
  exact hM x hx

/-- This bound does not invert N. It is a small-prime fallback *when*
the same root matrices can be lifted into the chosen compact group. -/
theorem scaled_matrices_mem_of_scaled_roots
    (S : Subring (Matrix (Signed ι) (Signed ι) R))
    (extraPair : ∀ u v : ι, ∃ w : ι, u ≠ w ∧ w ≠ v)
    (mate : Signed ι → Signed ι → R → R)
    (N : ℕ)
    (roots : ∀ i j a, i.1 ≠ j.1 → N • rootDiff i j a (mate i j a) ∈ S)
    (M : Matrix (Signed ι) (Signed ι) R) : (N ^ 3) • M ∈ S := by
  have hm (m n : ℕ) (X Y : Matrix (Signed ι) (Signed ι) R) :
      (m • X) * (n • Y) = (m * n) • (X * Y) := by
    rw [smul_mul_assoc, mul_smul_comm, smul_smul]
  have off : ∀ (i k : Signed ι) (a : R), i ≠ k → N ^ 2 • Matrix.single i k a ∈ S := by
    intro i k a hik
    obtain ⟨w, hiw, hwk⟩ := extraPair i.1 k.1
    let j : Signed ι := (w, false)
    have hh := S.mul_mem (roots i j a hiw) (roots j k 1 hwk)
    rwa [hm, rootDiff_mul i j k a (mate i j a) (mate j k 1) hiw hwk hik, ← pow_two] at hh
  have hthree : N ^ 2 * N = N ^ 3 := by
    rw [← pow_succ]
  have all : ∀ (i k : Signed ι) (a : R), N ^ 3 • Matrix.single i k a ∈ S := by
    intro i k a
    by_cases h : i = k
    · subst k
      obtain ⟨w, hiw, _⟩ := extraPair i.1 i.1
      let j : Signed ι := (w, false)
      have hij : i ≠ j := fun h => hiw (congrArg Prod.fst h)
      have hjr : j ≠ reflect i := by
        intro hh
        have hh' := congrArg (fun x : Signed ι => x.1) hh
        exact hiw hh'.symm
      have hh := S.mul_mem (off i j a hij) (roots j i 1 hiw.symm)
      rw [hm, hthree] at hh
      simpa [rootDiff, mul_sub, hjr] using hh
    · have hh := S.toAddSubgroup.nsmul_mem (off i k a h) N
      rwa [smul_smul, Nat.mul_comm N (N ^ 2), hthree] at hh
  rw [Matrix.matrix_eq_sum_single M]
  simp only [Finset.smul_sum]
  exact S.sum_mem fun i _ => S.sum_mem fun j _ => all i j (M i j)

#print axioms padic_matrices_preserve_lattice
#print axioms scaled_matrices_mem_of_scaled_roots





/-- Bounded-prime split fallback using only the actual root lifts and
the finite coset action. In contrast to the large-prime theorem,
this does not assume factorial invertibility. -/
theorem scaled_matrices_mem_of_coset_action
    {G : Type*} [Group G] (H : Subgroup G) [Finite (G ⧸ H)] (B : ℕ)
    (bound : Nat.card (G ⧸ H) ≤ B)
    (ρ : G →* (Matrix (Signed ι) (Signed ι) R)ˣ)
    (S : Subring (Matrix (Signed ι) (Signed ι) R))
    (stabilizes : ∀ g ∈ H, (↑(ρ g) : Matrix (Signed ι) (Signed ι) R) ∈ S)
    (extraPair : ∀ u v : ι, ∃ w : ι, u ≠ w ∧ w ≠ v)
    (mate : Signed ι → Signed ι → R → R)
    (rootLifts : ∀ i j a, i.1 ≠ j.1 →
      ∃ g : G, (↑(ρ g) : Matrix (Signed ι) (Signed ι) R) =
        1 + rootDiff i j a (mate i j a))
    (M : Matrix (Signed ι) (Signed ι) R) : (B.factorial ^ 3) • M ∈ S := by
  apply scaled_matrices_mem_of_scaled_roots S extraPair mate B.factorial _ M
  intro i j a hij
  obtain ⟨g, hg⟩ := rootLifts i j a hij
  have hp := stabilizes (g ^ B.factorial) (pow_factorial_mem_of_coset_bound H B bound g)
  rw [map_pow, Units.val_pow_eq_pow_val, hg,
    one_add_pow_of_mul_self_eq_zero _ (rootDiff_mul_self i j a (mate i j a) hij)] at hp
  simpa using S.sub_mem hp S.one_mem

#print axioms scaled_matrices_mem_of_coset_action





/-- The adjugate step used to pass from a finite list of span generators
to an integral lattice index at a bounded prime. -/
theorem det_smul_mem_of_columns_mem {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    (A : Matrix n n R) (L : Submodule R (n → R))
    (h : ∀ j, (fun i => A i j) ∈ L) (v : n → R) : A.det • v ∈ L := by
  have hv : A.mulVec (A.adjugate.mulVec v) ∈ L := by
    rw [Matrix.mulVec_eq_sum]
    refine L.sum_mem fun j _ => ?_
    have hj : A.transpose j ∈ L := by
      change (fun i => A i j) ∈ L
      exact h j
    simpa only [op_smul_eq_smul] using L.smul_mem (A.adjugate.mulVec v j) hj
  rwa [Matrix.mulVec_mulVec, Matrix.mul_adjugate, Matrix.smul_mulVec, Matrix.one_mulVec] at hv

/-- In Z_p the factor left by the adjugate can be replaced by its
uniformizer power. A nonzero determinant is still required. -/
theorem padic_valuation_smul_mem_of_columns_mem {n : Type*} [Fintype n] [DecidableEq n]
    (p : ℕ) [Fact p.Prime] (A : Matrix n n ℤ_[p]) (L : Submodule ℤ_[p] (n → ℤ_[p]))
    (h : ∀ j, (fun i => A i j) ∈ L) (hn : A.det ≠ 0) (v : n → ℤ_[p]) :
    ((p : ℤ_[p]) ^ A.det.valuation) • v ∈ L := by
  let u := PadicInt.unitCoeff hn
  have hmem := L.smul_mem (↑(u⁻¹) : ℤ_[p]) (det_smul_mem_of_columns_mem A L h v)
  rw [smul_smul] at hmem
  have hu : (↑(u⁻¹) : ℤ_[p]) * A.det = (p : ℤ_[p]) ^ A.det.valuation := by
    conv_lhs => rw [PadicInt.unitCoeff_spec hn]
    change (↑(u⁻¹) : ℤ_[p]) * ((↑u : ℤ_[p]) * (p : ℤ_[p]) ^ A.det.valuation) = _
    rw [← mul_assoc]
    simp
  rwa [hu] at hmem

#print axioms padic_valuation_smul_mem_of_columns_mem


end AllGMerel.M2Local
