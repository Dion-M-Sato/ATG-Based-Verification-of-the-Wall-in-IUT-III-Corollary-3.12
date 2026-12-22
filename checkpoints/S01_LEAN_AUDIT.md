# S01 follow-up — Lean compilation and axiom audit

- Date — 2026-12-22 JST
- Authorization — Compile and audit the Lean proof tools identified during S01 and the project finite hull reduction. S02 translation design and the final research proof are outside this follow-up.
- Outcome — COMPLETE. All 75 selected declarations passed the final audit, including the three corrected project theorems.
- Mathematical target — `∀ D : Iut.InitialThetaData.{0}, Iut.Wall.SSIneq D`, unchanged.

## Pinned verification environments

The two source projects use different Lean toolchains and mathlib revisions. They were checked in separate environments. The official Darwin ARM64 archives were downloaded to the ignored local reference area, then the working environments were prepared on internal temporary storage. Both executables reported the exact versions below.

| Reference | Source revision | Lean release and compiler commit | mathlib revision |
|---|---|---|---|
| LANA | `5594945af112fe6adbd1de38469798ebf3637761` | v4.32.0, `8c9756b28d64dab099da31a4c09229a9e6a2ef35` | `81a5d257c8e410db227a6665ed08f64fea08e997` |
| OpenAI Math | `25d68c071b4859f800ddbe07a3d51f37830104d2` | v4.34.1, `5045d0056413266e57c625dcd7c365b10e377c52` | `d13f23b723b8a846827a245b89c10fc7d3f11612` |

The LANA environment used all 24 package revisions in its pinned `lake-manifest.json`. The ATG target's recursive source imports reach only Lean and mathlib outside the OpenAI Math library. A minimal audit package retained the required mathlib pins and original `autoImplicit = false` option. Its ten checked-out dependencies use the exact revisions from the ATG manifest, including all eight mathlib dependency revisions. The 347 LANA and 243 ATG source modules in the investigated import closures were byte-compared with the pinned local repositories. The research source revisions and wall proposition were preserved.

Mathlib's official build cache provided 8,639 files for LANA and the required ATG mathlib files in the targeted closure. The ATG fetch resumed using the cache tool's documented Azure legacy read endpoint after the edge endpoint was slow. Lake then built the targeted ATG modules. The build completed successfully (4,215 Lake jobs, including the cached dependencies, and 243 newly built `OAI` modules).

LANA's initial dependency build required recompiling a large collection of external formalizations. The project's published dependency build cache `lake-cache-75955910d30e` was downloaded and checked against its SHA-256 `9042f2fe6e745ae6635142b75a8e1265640f9e4859f1aee2be9a42d44065c85d`. Its manifest lists the same fifteen custom dependency revisions and Lean v4.32.0. The cache was generated at LANA commit `cf8dc5cc4c1499ae8b6ad56d69e0a7a6cd70d11e`. A Git tree comparison against the research pin found 47 changed paths overall and zero changed paths among the 347 local modules in the audited import closure. The cache's source-compatible portable Lean artifacts were reused for imports. Native Linux artifacts were excluded. The seventeen modules defining the selected LANA declarations were separately compiled from exact copies of their pinned Lean source, with audit directives appended and output `.olean` files generated. Each pass used the original model hypotheses and the relevant options from the pinned LANA Lake configuration. This approach checks the selected source proofs while reusing source-matched compiled dependencies. It does not constitute a clean rebuild of the entire upstream library or a common-toolchain build of LANA and ATG.

## Verification method

`#print axioms <declaration>` was executed for the named declarations. This reports transitive logical axiom dependencies. The recorded standard Lean axiom set is `propext`, `Classical.choice`, and `Quot.sound`. A theorem's explicit parameters and hypotheses remain part of its statement. An axiom audit does not establish those hypotheses on particular data or prove a different statement.

The reproducible query lists are [LanaAxioms.lean](../proofs/lean/audit/LanaAxioms.lean) and [ATGAxioms.lean](../proofs/lean/audit/ATGAxioms.lean). They must be run in the separate pinned source environments. The finite hull reduction must first be compiled with its LANA imports available. For the selected LANA modules, direct verification used the pinned `lean` executable with the Lake search path, `-DrelaxedAutoImplicit=false`, `-DmaxSynthPendingDepth=3`, `-Dwarn.sorry=true`, `--root` and `-o`, and the matching source copy with its appended axiom queries. The LANA direct compiler completed all seventeen selected upstream modules successfully. The ATG build and audit used the actual imported declarations in the targeted package.

## Finite hull reduction

The initial check of `proofs/lean/FiniteHullReduction.lean` verified the first two statements. The third failed because the proof rewrote `Finset.sum_div` in the reverse direction. As a consequence Lean reported `sorryAx` on the failed theorem during that unsuccessful check. The pinned mathlib declaration in `Mathlib/Algebra/BigOperators/Field.lean:26–27` states the needed forward identity. The proof was corrected by replacing `← Finset.sum_div` with `Finset.sum_div`. A redundant trailing `ring` after `field_simp [hn]` was removed. The theorem statements and hypotheses did not change.

The corrected file was compiled with the LANA Lean toolchain and its three `#print axioms` queries succeeded. The actual project file was then compiled again against the freshly recompiled selected LANA artifacts, with exit code 0 and no warnings or errors. The checked statements are:

- `Iut.WallEquiv.hullPacket_finite_weighted_radius`
- `Iut.WallEquiv.hullPacket_finite_average`
- `Iut.WallEquiv.hullPacket_finite_average_on`

Each had only the three standard Lean axioms in the corrected audit. This verifies the finite-place weighted-radius reduction and the capsule-average factor. The full global wall, retained infinite-place volume, and ATG correspondence are research obligations.

## Results

| Scope | Audited declarations | Compilation and axiom audit | Additional axioms or `sorryAx` |
|---|---:|---|---|
| Existing LANA declarations in 17 directly compiled modules | 58 (42 direct queries, 16 supplementary queries) | PASS | None |
| Existing ATG declarations | 14 | PASS | None |
| Project `FiniteHullReduction.lean` | 3 | PASS after repair | None |
| Total | 75 | PASS | None |

All 75 final `#print axioms` outputs contain exactly `propext`, `Classical.choice`, and `Quot.sound`. The two initially incorrect supplementary audit query namespaces were corrected to `Iut.LocalTheory` and the supplemental audit was rerun successfully. The final audit also imported the actual newly compiled `FiniteHullReduction.olean` and confirmed its three statements again.

### Audited LANA declarations

All entries below passed.

- `Iut.InitialThetaData.one_lt_wallS`
- `Iut.InitialThetaData.qOrder_pos`
- `Iut.LocalConstruct.componentVol_archLogShell_le_leastHull_le`
- `Iut.LocalConstruct.componentVol_arch_scale`
- `Iut.LocalConstruct.componentVol_leastHull_tensorLogShell_eq`
- `Iut.LocalConstruct.componentVol_leastHull_tensorLogShell_eq_tame`
- `Iut.LocalConstruct.componentVol_prime_preimage'`
- `Iut.LocalConstruct.componentVol_tensorLogShell_eq`
- `Iut.LocalConstruct.componentVol_tensorLogShell_eq_tame`
- `Iut.LocalConstruct.exists_isGreatest_logShellRadius`
- `Iut.LocalConstruct.finrank_tensor_eq_card`
- `Iut.LocalConstruct.leastHull_tensorLogShell_eq`
- `Iut.LocalConstruct.orderVol_nonpos`
- `Iut.LocalTheory.archDefect_nonneg`
- `Iut.LocalTheory.card_labelType`
- `Iut.LocalTheory.shellDefect_nonneg`
- `Iut.LocalTheory.sum_tupleWeight`
- `Iut.LocalTheory.weight_sum_one`
- `Iut.Wall.EtaAlg.etaAnab_eq_etaQ_iff`
- `Iut.Wall.MultiContainer.wall3_iff_of_thetaShift`
- `Iut.Wall.MultiContainer.wallOn_iff_of_thetaShift`
- `Iut.Wall.MultiContainer.wallOn_iff_ss_of_volCompat`
- `Iut.Wall.absLogQ_pos`
- `Iut.Wall.exists_ind3_logVol_iff`
- `Iut.Wall.exists_wall_iff`
- `Iut.Wall.logVol_vcI_le_logVol_hullOf`
- `Iut.Wall.sFactor_eq`
- `Iut.Wall.ssIneq_of_noHull`
- `Iut.Wall.variant_of_wall`
- `Iut.Wall.wall_idAlg_iff`
- `Iut.WallEquiv.classicalABC_of_ss`
- `Iut.WallEquiv.exists91_iff_ss`
- `Iut.WallEquiv.finite_support_hullPacket`
- `Iut.WallEquiv.finite_support_vcIPacket`
- `Iut.WallEquiv.gapNoHull_eq_gap_add`
- `Iut.WallEquiv.gap_eq`
- `Iut.WallEquiv.gap_eq_rhs_add`
- `Iut.WallEquiv.gap_nonneg`
- `Iut.WallEquiv.hullPacket_finite`
- `Iut.WallEquiv.hullPacket_tame`
- `Iut.WallEquiv.ind2Term_eq_zero`
- `Iut.WallEquiv.ind2Term_nonneg`
- `Iut.WallEquiv.lana91_iff_ss`
- `Iut.WallEquiv.lana91_iff_wall`
- `Iut.WallEquiv.logVol_hull_vcI_eq`
- `Iut.WallEquiv.logVol_hull_vcI_sub_eq`
- `Iut.WallEquiv.packetVol_hull_vcI`
- `Iut.WallEquiv.ssIneqNoHull_iff_packets`
- `Iut.WallEquiv.ssIneq_iff_packets`
- `Iut.WallEquiv.ss_iff_le_rhs_sub_gap`
- `Iut.WallEquiv.variant_iff`
- `Iut.WallEquiv.variant_of_ss`
- `Iut.WallEquiv.wall_iff_ss_of_thetaShift`
- `Iut.WallEquiv.wall_theaterAlg_iff_ss`
- `Iut.WallEquiv.xi_iff_ss_lgp_model`
- `Iut.WallEquiv.xi_iff_ss_model`
- `Iut.sum_affine_quadratic`
- `Iut.sum_prod_tuple_mul_sum`

### Audited ATG declarations

All entries below passed.

- `OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.ProductFormulaAt.query`
- `OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.ProductFormulaAt.sample_nonempty`
- `OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.exists_pf`
- `OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_delta`
- `OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_smul`
- `OAI.NumberTheory.ExtendedRiemannHypothesis.Price.continuous_real_map`
- `OAI.NumberTheory.ExtendedRiemannHypothesis.Price.direct`
- `OAI.NumberTheory.ExtendedRiemannHypothesis.Price.localProductFormula`
- `OAI.NumberTheory.ExtendedRiemannHypothesis.Price.val_wire`
- `OAI.NumberTheory.ExtendedRiemannHypothesis.scaleBot_soft`
- `OAI.NumberTheory.Transcendence.Arith.Place.sum_weight_base`
- `OAI.NumberTheory.Transcendence.Arith.Place.sum_weight_comap`
- `OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.width_pair`
- `OAI.NumberTheory.Transcendence.Tensor.Flat.width_image_smul`

## Acceptance criteria and limitations

The selected S01 proof tools have now been actually checked by the pinned compilers and their transitive logical axiom dependencies inspected. The project’s three finite hull reduction theorem statements are unchanged and compile. The full December 14 Theorem 1.3, its simultaneous probability laws, and Corollary 2.2 remain paper-level results for purposes of this project. The narrower `ColdPrice.exists_pf` and its finite-set comparison are formally verified by this audit. The audit preserves all hypotheses of every theorem. The existence of the required global integral tensor, the exact ATG correspondence, and the truth or falsity of the target wall inequality remain undetermined. S02 has not started. A single compatible Lean/Lake project and the final independent review remain future work.
