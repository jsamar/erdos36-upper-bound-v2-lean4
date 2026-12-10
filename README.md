# Certified Upper Bound of `0.380855628331949470` for Erdős's Minimum Overlap Problem (Erdős Problem #36 / $C_{1b}$)

A **100% formally verified Lean 4.36.0 / Mathlib** proof of the continuous upper bound

$$C_{1b} \le \frac{2325558207470908012800003221996432027}{6106141105636957291151863683162832896} < 0.380855628331949470$$

for Erdős's Minimum Overlap Problem (Erdős Problem #36 / constant $C_{1b}$), with **zero `sorry`**, **zero `native_decide`**, and **standard axioms only** (`[propext, Classical.choice, Quot.sound]`).

This strictly improves upon prior published upper bounds for the continuous minimum overlap constant, including Haugland (1996, $0.380927$), Haugland (2016, $0.380924$), AlphaEvolve / Georgiev et al. (2025, $0.380924$), and the prior certified upper bound $0.3808564712$ (and unverified $0.380855629031502489^*$) tracked on `teorth/optimizationproblems`.

## Verified Theorem Statements (`Challenge.lean` / `Solution.lean`)

Let `Erdos36UB.IsValidWitness f` denote that `f : ℝ → ℝ` is measurable, `0 ≤ f ≤ 1`, supported on `[-1, 1]`, with `∫_{-1}^1 f = 1`, and let

$$\mathrm{OverlapInt}(f, x) = \int_{-1}^{1} f(t)\,(1 - f(t + x))\,\mathbf{1}_{[-1, 1]}(t + x)\,dt.$$

In `Solution.lean`, matching `Challenge.lean` and `comparator.json` verbatim, we prove:
- `Erdos36UB.erdos_36_upper_exact`:
  `∃ f : ℝ → ℝ, IsValidWitness f ∧ ∀ x ∈ Set.Icc (-2 : ℝ) 2, OverlapInt f x ≤ ubExact`
- `Erdos36UB.erdos_36_upper_decimal`:
  `∃ f : ℝ → ℝ, IsValidWitness f ∧ ∀ x ∈ Set.Icc (-2 : ℝ) 2, OverlapInt f x < ubDecimal`

*(Internally, `Erdos36UB.erdos_36_upper_exact_all` proves the bound for all `x : ℝ`, from which the `x ∈ [-2, 2]` statements follow immediately.)*

## Proof Architecture

1. **Witness:** Piecewise-constant step function on $N = 9{,}633{,}792 = 147 \times 65{,}536$ equal cells on $[-1, 1]$ with common denominator $D = 2^{50} = 1{,}125{,}899{,}906{,}842{,}624$ and exact total mass $\sum_{i=0}^{N-1} q_i = (N/2) D$.
2. **Continuous-to-Discrete Bridge (`Erdos36UpperBound/StepBridge.lean`):** Proves measurability, $[0, 1]$ bounds, unit integral, and that the continuous overlap integral is piecewise-affine between consecutive grid shifts, hence bounded by $2T_{\max} / (N D^2)$.
3. **Kronecker Packing & Binary Range-Check Tree (`Erdos36UpperBound/Kronecker.lean`, `DiscreteBridge.lean`):** Packs $M = 65{,}536 = 2^{16}$ cells per block at $b = 126$ bits per slot (`147` blocks total) and verifies $0 \le q_i \le D$, exact block-sum $q_i + p_i = D$ (`21` `PairShard`s), and total mass via `decide +kernel`.
4. **Carry-Free Sharded $O(R)$-Zip Block-Convolution (`Erdos36UpperBound/DirectConv.lean`, `DirectConvZip.lean`):** Evaluates all $294$ carry-free output blocks $S_t = (C_{t-1} \ggg s) + (C_t \bmod 2^s)$ ($s = 126 \times 65{,}536 = 8{,}257{,}536$) using structural `zipMulSum` against `Bs.reverse`, serialized across a low-RAM dependency DAG (`≤ 18 GB` peak RAM) and verified purely inside Lean's kernel (`decide +kernel`, zero `native_decide`).

## Verification

```bash
lake build Solution
```

Verified by Lean 4.36.0's kernel, `comparator`, and `con-leche` under standard axioms `[propext, Classical.choice, Quot.sound]` only. In Palomar's recorded mechanical verification run, Comparator and Lean's kernel accepted the solution, `con-leche` accepted the proof export, and `nanoda` timed out on the large proof export.

## License

Apache-2.0. Copyright 2026 J. P. Samar. Prepared with AI assistance.
