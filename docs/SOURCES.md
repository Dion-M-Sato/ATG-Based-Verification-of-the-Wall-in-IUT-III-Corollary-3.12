# Reference sources

The source URLs and pinned commits for the reference repositories are recorded in [`research/sources.lock`](../research/sources.lock). Repository paths below are relative to the project root. S01 compares the text and code at these revisions.

## LANA (restricted IUT model)

- Source `https://github.com/lana-agents/iut`
- Pinned commit `5594945af112fe6adbd1de38469798ebf3637761`
- `sources/lana-iut/Iut/WallEquiv/README.md`
- `sources/lana-iut/Iut/WallEquiv/Basic.lean`
- `sources/lana-iut/Iut/WallEquiv/Forms.lean`
- `sources/lana-iut/Iut/WallEquiv/VcI.lean`
- `sources/lana-iut/Iut/WallEquiv/VcI.md`
- `sources/lana-iut/Iut/WallEquiv/Gap.lean`
- `sources/lana-iut/Iut/WallEquiv/NonDerivable.lean`

## ATG (Arithmetic Tensor Geometry)

- Source `https://github.com/openai/math`
- Pinned commit `25d68c071b4859f800ddbe07a3d51f37830104d2`

Primary reference (December 14, 2026)

- `sources/openai-math/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex`
- `sources/openai-math/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf`
- `sources/openai-math/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/README.md`

Supplementary reference (December 11, 2026)

- `sources/openai-math/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex`
- `sources/openai-math/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf`
- `sources/openai-math/preprints/Arithmetic-tensor-geometry-December-11-2026/README.md`

## Supplementary literature on multiplicative and additive structures

### Mochizuki and Tsujimura, December 2026

Shinichi Mochizuki and Shota Tsujimura, *Topics Surrounding the Arithmeticity of the Grothendieck-Teichmüller Group*, manuscript dated December 20, 2026 and announced on December 21, 2026. [Manuscript](https://www.kurims.kyoto-u.ac.jp/~motizuki/Topics%20surrounding%20the%20arithmeticity%20of%20the%20Grothendieck-Teichmuller%20group.pdf) · [RIMS announcement](https://www.kurims.kyoto-u.ac.jp/~motizuki/news-japanese.html)

- [Remark 6.4.1, p. 88](https://www.kurims.kyoto-u.ac.jp/~motizuki/Topics%20surrounding%20the%20arithmeticity%20of%20the%20Grothendieck-Teichmuller%20group.pdf#page=88) — Connects the role of the multiplicative structure of number fields in classical L-functions and their additive structure in the geometry of numbers to IUT III, Remarks 3.6.2 and 3.10.1.
- [Theorem 6.4 (iv)–(v), p. 86](https://www.kurims.kyoto-u.ac.jp/~motizuki/Topics%20surrounding%20the%20arithmeticity%20of%20the%20Grothendieck-Teichmuller%20group.pdf#page=86) — Provides the conditional context of the preceding analogy. Part (iv) assumes the relevant L-functions have finite, nonzero values at $s=1$ and derives a group-theoretic analogue of a density statement. Part (v) gives a way to deduce equality with the absolute Galois group of the rationals under the stated density hypothesis.

### IUT III passages to consult

Shinichi Mochizuki, *Inter-universal Teichmüller Theory III: Canonical Splittings of the Log-theta-lattice*, RIMS preprint listed as updated May 18, 2020. The page references use the author's [199-page PDF](https://www.kurims.kyoto-u.ac.jp/~motizuki/Inter-universal%20Teichmuller%20Theory%20III.pdf).

| Passage | Relevance to this project |
| --- | --- |
| [Remark 3.6.2 (i)–(ii), pp. 108–109](https://www.kurims.kyoto-u.ac.jp/~motizuki/Inter-universal%20Teichmuller%20Theory%20III.pdf#page=108) | Distinguishes the additive module representation from the multiplicative construction of Frobenioids. Consult when identifying the structure required by the translation. |
| [Proposition 3.9 (i)–(iv), pp. 115–117](https://www.kurims.kyoto-u.ac.jp/~motizuki/Inter-universal%20Teichmuller%20Theory%20III.pdf#page=115) | Check local volume normalizations, compatibility, and the relation of the global volume to the degree. |
| [Remark 3.9.5 (i), p. 127](https://www.kurims.kyoto-u.ac.jp/~motizuki/Inter-universal%20Teichmuller%20Theory%20III.pdf#page=127), together with (vii)–(x) | Check the holomorphic hull construction and the subsequent discussion of indeterminacies. |
| [Remark 3.10.1 (ii)–(iii), p. 150, and Fig. 3.2, p. 151](https://www.kurims.kyoto-u.ac.jp/~motizuki/Inter-universal%20Teichmuller%20Theory%20III.pdf#page=150) | Relates additive local modules, the distortions in comparing structures, and the computation of arithmetic degrees by log-volumes directly to Corollary 3.12. |
| [Corollary 3.12, proof Steps (ix)–(xi), pp. 180–185](https://www.kurims.kyoto-u.ac.jp/~motizuki/Inter-universal%20Teichmuller%20Theory%20III.pdf#page=180) | Trace the use of global ring structures and the hull in the comparison. |
| [Corollary 3.12, proof Step (xii), pp. 185–186](https://www.kurims.kyoto-u.ac.jp/~motizuki/Inter-universal%20Teichmuller%20Theory%20III.pdf#page=185) | Addresses the ambiguity of scaling a local module by a power of the underlying prime when only local Frobenioids are used. |
| [Remark 3.12.2, pp. 194–195](https://www.kurims.kyoto-u.ac.jp/~motizuki/Inter-universal%20Teichmuller%20Theory%20III.pdf#page=194) | Consult the discussion of the hull and choices of local trivialization and ring structure. |

### Implications for the planned ATG correspondence

| Stage | Existing obligations to examine in light of these references |
| --- | --- |
| S02 | Identify the additive and multiplicative structures used by each candidate translation, along with its choices of coordinates and the information lost. Record the assumptions needed in the existing proof obligations. |
| S04 (B04–B05) | Check whether the permitted transformations in the restricted LANA model are represented in ATG and whether their effects on the hull and its normalized volume are captured by the proposed quantities. Use the cited IUT passages to identify the relevant distinctions between models. |
| S05 (B01, B06–B08) | Check the compatibility of local scales, the preservation of the weighted arithmetic degree, and the existence and height bounds of a global tensor. In particular, account for any ambiguity arising from local prime-power rescaling. |

The analogy in Remark 6.4.1 supplies motivation for these checks. ATG Theorem 1.3 still requires its own applicability argument, and the correspondence with `Wall.SSIneq` requires a proof under the restricted model's admissibility conditions. The supplementary literature gives no established bound for that correspondence in the passages reviewed here.
