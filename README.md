# ATG-Based Verification of the Wall in IUT III, Corollary 3.12

This project investigates whether Arithmetic Tensor Geometry (ATG) can provide an independent mathematical framework for analyzing the inequality associated with the wall in Corollary 3.12 of Inter-universal Teichmüller Theory (IUT) III.

The starting point is the restricted model implemented in the [LANA IUT repository](https://github.com/lana-agents/iut), specifically the proposition `Wall.SSIneq`. The project aims to construct a mathematically justified translation into ATG and determine whether the translated inequality holds for all ATG data arising from the restricted LANA model. Its primary deliverable will be a Lean formal proof of the resulting theorem or a formal proof of a counterexample, including the correspondence needed to transfer the conclusion to the restricted model. Its conclusions will be limited to the precise model and assumptions established during the investigation.

> **Scope of the project.** The sole aim of this project is to explore whether the mathematical content associated with Corollary 3.12 can be reconstructed in an alternative mathematical framework, within the scope of the restricted model. The project takes no position on the correctness of the proofs presented in IUT.

## Mathematical objective

The target, fixed in S01 against the pinned definitions, is LANA's [`Wall.SSIneq`](https://github.com/lana-agents/iut/blob/5594945af112fe6adbd1de38469798ebf3637761/Iut/Wall/MultiContainer.lean#L83-L89),

$$
(s-1)a(D) \leq V(D),
\qquad s=\frac{1}{n}\sum_{j=1}^{n}j^2,
\qquad n=\frac{\ell-1}{2},
$$

Here $\ell$ is a prime with $\ell\geq 5$ satisfying the additional representation and coprimality conditions in LANA's [`AdmissiblePrimeData`](https://github.com/lana-agents/iut/blob/5594945af112fe6adbd1de38469798ebf3637761/Iut/Cor312/ThetaData/AdmissiblePrime.lean#L107-L156). See also the definitions of [`nC`](https://github.com/lana-agents/iut/blob/5594945af112fe6adbd1de38469798ebf3637761/Iut/Wall/Rss.lean#L302-L308) and [`sFactor`](https://github.com/lana-agents/iut/blob/5594945af112fe6adbd1de38469798ebf3637761/Iut/Wall/Pilots.lean#L52-L55).

In LANA's normalization,

$$
a(D)=|\log q|=\frac{\log q}{2\ell},
$$

where $\log q$ is the normalized arithmetic degree of the $q$-divisor of the initial theta data, computed as a weighted sum over the bad places. See [`QPilotData.logQ` and `QPilotData.absLogQ`](https://github.com/lana-agents/iut/blob/5594945af112fe6adbd1de38469798ebf3637761/Iut/Cor312/LeftHandSide.lean#L78-L88).

The quantity $V(D)$ is the procession-normalized log-volume of the holomorphic hull $\mathrm{hull}(VC(I))$, as specified by [`logVol` and `hullOf`](https://github.com/lana-agents/iut/blob/5594945af112fe6adbd1de38469798ebf3637761/Iut/Wall/Rss.lean#L322-L329). The data $D$ must satisfy the model's admissibility conditions.

The proposed method is to define a map $\Phi$ from the admissible data into an ATG domain, together with independently defined quantities $A$ and $B$. An exact correspondence with the two sides of the inequality, a sign-preserving relation between their differences, or a suitable one-sided bound would establish which conclusions can be transferred between the two formulations.

The investigation has yet to establish that correspondence or prove or refute the target inequality. It addresses a restricted model of the wall. Any implication for the original corollary would require further justification.

## Research workflow

| Stage | Work |
| --- | --- |
| S00 | Prepare a reproducible research environment and pin the reference sources. |
| S01 | Establish the exact target, admissible data, definitions, and normalizations from the references. |
| S02 | Design the ATG translation, enumerate the proof obligations, and establish a version-pinned Lean project. |
| S03 | Formalize the left-hand correspondence through local valuations, norms, and scaling in Lean. |
| S04 | Formalize the required correspondence for the hull and its log-volume in Lean, including applicable group actions and bounds. |
| S05 | Formalize the global correspondence and fix the precise ATG proposition and its hypotheses in Lean. |
| S06 | Explore admissible counterexamples with Rust and construct the final theorem or formal counterexample in Lean. |
| S07 | Independently rebuild the Lean project, audit its axioms and assumptions, and verify reproducibility. |

Each stage will record its assumptions, results, unresolved obligations, and computational evidence. Conclusions will be classified as proved, refuted, conditional, or unresolved based on the formal proof and its hypotheses. Conditional results must state their additional assumptions explicitly.

## Primary deliverable

The final Lean project, planned for `proofs/lean/`, will contain:

- Formal definitions of the admissible data, the ATG quantities, and the translation map.
- Machine-checked lemmas establishing the local and global correspondence.
- A machine-checked theorem establishing the precise target inequality, or a formal counterexample with a proof of admissibility and of the negated inequality.
- A pinned Lean toolchain, Lake configuration, dependency revisions, and reproducible build instructions.

**Use of mathlib.** Before writing definitions, theorem statements, or proofs, the project will search mathlib for applicable declarations and reuse them directly whenever their types, hypotheses, and conclusions match. Project-specific statements and proofs will build on existing mathlib definitions, theorems, and lemmas wherever possible. The mathlib revision will be pinned in S02 for compatibility with the Lean toolchain and LANA dependencies, and the resulting formalization will be checked in that environment.

The final theorem and its dependencies must be free of `sorry`, `admit`, and unjustified additional axioms. Any reliance on unproved mathematical results must be made explicit as a hypothesis and reported as conditional. The final review will include a clean build and an axiom audit using `#print axioms`.

## Computational approach

Rust will support the formalization through exploratory computations, counterexample searches, and independent numerical and exact-arithmetic checks involving integer matrices, valuations, and tensors. Integer overflow must be handled explicitly. Arbitrary-precision integer or rational arithmetic and rigorous interval bounds will be used where required for exact sign decisions. Python or SageMath may provide further independent cross-checks. Any computational certificate used by the final formal proof must be justified within Lean.

The initial environment uses Rust 1.100.1 and Python 3.14.4. Both have passed basic computational smoke tests. The Lean toolchain and its dependencies will be established and pinned during S02. Dependencies, source versions, experiment parameters, and reproducibility instructions will be recorded as the work progresses.

## Reference sources

| Reference | Pinned commit |
| --- | --- |
| [LANA IUT](https://github.com/lana-agents/iut/tree/5594945af112fe6adbd1de38469798ebf3637761) | `5594945af112fe6adbd1de38469798ebf3637761` |
| [OpenAI Math](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2) | `25d68c071b4859f800ddbe07a3d51f37830104d2` |

The primary ATG reference is [*Simultaneous Adelic Comparison and Arithmetic Tensor Geometry* (December 14, 2026)](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026). The December 11, 2026, [*Arithmetic Tensor Geometry*](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026) preprint is a supplementary reference.

### Related work on multiplicative and additive structures

The December 20, 2026 manuscript by Shinichi Mochizuki and Shota Tsujimura draws a parallel between the role of additive geometry in classical L-function theory and the relationship between multiplicative and additive line bundles in IUT. Its cited passages in IUT III connect this relationship to the degree estimates underlying Corollary 3.12. See [Remark 6.4.1 of the new manuscript](https://www.kurims.kyoto-u.ac.jp/~motizuki/Topics%20surrounding%20the%20arithmeticity%20of%20the%20Grothendieck-Teichmuller%20group.pdf#page=88) and [IUT III, Remark 3.10.1 (iii)](https://www.kurims.kyoto-u.ac.jp/~motizuki/Inter-universal%20Teichmuller%20Theory%20III.pdf#page=150).

For this project, these references inform the design of the ATG translation in S02, the treatment of admissible transformations and holomorphic hulls in S04, and the preservation of arithmetic degrees and control of local-to-global scaling in S05. They motivate checks on the existing correspondence obligations. The new manuscript's Theorem 6.4 (iv) assumes nonvanishing and finiteness of the relevant L-functions at $s=1$. Obtaining an ATG bound for the target inequality remains an open research obligation. The project continues to address the restricted LANA model and retains its stated scope regarding IUT.

See [the source inventory](docs/SOURCES.md) and [source lock](research/sources.lock) for specific files and repository revisions.

## Current status

**S00 and S01 complete.** The reference revisions are pinned, and the mathematical target, admissible data, model, and normalizations have been fixed. See the [target statement](research/target.md), [definition and theorem inventory](research/definitions.md), and [S01 completion report](checkpoints/S01.md).

**S01 Lean verification complete (December 22, 2026).** All 75 selected declarations passed compilation and transitive axiom checks.

| Scope | Audited declarations | Result |
| --- | ---: | --- |
| LANA (Lean v4.32.0) | 58 | PASS |
| ATG (Lean v4.34.1) | 14 | PASS |
| Project [finite hull reduction](proofs/lean/FiniteHullReduction.lean) | 3 | PASS |

Every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`. The audit detected no `sorryAx` or additional axioms in the final checked declarations. Seventeen LANA source modules were directly compiled using source-matched dependency caches, and 243 ATG source modules were compiled in the targeted environment. The finite hull reduction passed after correcting the direction of `Finset.sum_div` in its third proof. Full details, audited declaration names, and verification scope are in the [S01 Lean audit](checkpoints/S01_LEAN_AUDIT.md).

**Mathematical result: unresolved.** The truth of the target inequality and the required ATG correspondence remain undetermined. A shared Lean environment, the correspondence proofs, and the final proof and independent review remain planned work.

S02 is the next stage and awaits approval. It will design the ATG translation, specify the proof obligations, and establish a compatible pinned Lean environment. See the [research status](checkpoints/STATUS.md).
