# ATG-Based Verification of the Wall in IUT III, Corollary 3.12

This project investigates whether Arithmetic Tensor Geometry (ATG) can provide an independent mathematical framework for analyzing the inequality associated with the wall in Corollary 3.12 of Inter-universal Teichmüller Theory (IUT) III.

The starting point is the restricted model implemented in the [LANA IUT repository](https://github.com/lana-agents/iut), specifically the proposition `Wall.SSIneq`. The project aims to construct a mathematically justified translation into ATG and determine whether the translated inequality holds on the corresponding admissible domain. Its conclusions will be limited to the precise model and assumptions established during the investigation.

## Mathematical objective

The provisional target, subject to confirmation against the pinned definitions, is

$$
(s-1)a(D) \leq V(D),
\qquad s=\frac{1}{n}\sum_{j=1}^{n}j^2,
\qquad n=\frac{\ell-1}{2},
$$

where $a(D)=|\log q|$ and $V(D)$ is the log-volume of $\operatorname{hull}(VC(I))$ under the model's normalization. The data $D$ must satisfy the model's admissibility conditions.

The proposed method is to define a map $\Phi$ from the admissible data into an ATG domain, together with independently defined quantities $A$ and $B$. An exact correspondence with the two sides of the inequality, a sign-preserving relation between their differences, or a suitable one-sided bound would establish which conclusions can be transferred between the two formulations.

The investigation has yet to establish that correspondence or prove or refute the target inequality. It addresses a restricted model of the wall. Any implication for the original corollary would require further justification.

## Research workflow

| Stage | Work |
| --- | --- |
| S00 | Prepare a reproducible research environment and pin the reference sources. |
| S01 | Establish the exact target, admissible data, definitions, and normalizations from the references. |
| S02 | Design the ATG translation and enumerate the required mathematical lemmas. |
| S03 | Establish the correspondence for the left-hand side through local valuations, norms, and scaling. |
| S04 | Investigate the correspondence for the hull and its log-volume, including applicable group actions and bounds. |
| S05 | Establish the global correspondence and fix the precise ATG proposition and its hypotheses. |
| S06 | Search for admissible counterexamples and attempt a mathematical proof. Record exact inputs and certificates. |
| S07 | Independently review the arguments and calculations and document reproducibility. |

Each stage will record its assumptions, results, unresolved obligations, and computational evidence. Conclusions will be classified as proved, refuted, conditional, or unresolved according to the evidence and the established domain of the proposition.

## Computational approach

Rust is the primary language for computational experiments involving integer matrices, valuations, and tensors. Integer overflow must be handled explicitly. Arbitrary-precision integer or rational arithmetic and rigorous interval bounds will be used where required for exact sign decisions. Python or SageMath will provide independent cross-checks of candidate results. Lean may be used to verify selected lemmas where feasible.

The initial environment uses Rust 1.100.1 and Python 3.14.4. Both have passed basic computational smoke tests. Dependencies, source versions, experiment parameters, and reproducibility instructions will be recorded as the work progresses.

## Reference sources

| Reference | Pinned commit |
| --- | --- |
| [LANA IUT](https://github.com/lana-agents/iut/tree/5594945af112fe6adbd1de38469798ebf3637761) | `5594945af112fe6adbd1de38469798ebf3637761` |
| [OpenAI Math](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2) | `25d68c071b4859f800ddbe07a3d51f37830104d2` |

The primary ATG reference is [*Simultaneous Adelic Comparison and Arithmetic Tensor Geometry* (December 14, 2026)](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026). The December 11, 2026, [*Arithmetic Tensor Geometry*](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026) preprint is a supplementary reference.

See [the source inventory](docs/SOURCES.md) and [source lock](research/sources.lock) for specific files and repository revisions.

## Current status

**S00 complete.** The research environment and pinned reference sources are ready. S01, which establishes the mathematical target and definitions, is the next research stage.
