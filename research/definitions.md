# S01 step 1 — LANA definitions and README notation

**Verification update:** The [S01 follow-up Lean audit](../checkpoints/S01_LEAN_AUDIT.md) records the subsequent compilation and transitive axiom checks of the selected LANA and ATG proof tools and the corrected `FiniteHullReduction.lean`. Descriptions of unchecked or uncompiled source in the original step records below refer to their status at those checkpoints.

The [pinned LANA commit](sources.lock) is `5594945af112fe6adbd1de38469798ebf3637761`. Paths below are relative to `sources/lana-iut/Iut/`. Line numbers refer to that commit.

## The two inequalities

The notation and entries 1 and 1′ in `WallEquiv/README.md` (lines 9–17 and 27–28) agree with the description in `WallEquiv/Basic.lean` (lines 20–23) and the declarations in `Wall/MultiContainer.lean` (lines 88–100). Both declarations take `D : InitialThetaData.{0}` and return a `Prop`. They share the left-hand side `(sFactor (nC D) - 1) * D.qPilot.absLogQ`.

| README entry | Lean proposition | Right-hand side | Definition lines |
| --- | --- | --- | --- |
| 1 (protocol target) | `Iut.Wall.SSIneq D` | `logVol D (hullOf D (vcI D))` | 88–89 |
| 1′ (without the hull) | `Iut.Wall.SSIneqNoHull D` | `logVol D (vcI D)` | 94–95 |

Both inequalities use `≤`. The lemma `logVol_vcI_le_logVol_hullOf` in `Wall/Ind3.lean` (lines 248–249) shows that taking the hull of this region cannot decrease its log-volume. In `Wall/MultiContainer.lean` (lines 99–100), `ssIneq_of_noHull` uses this bound to prove the implication given in the README, `SSIneqNoHull D → SSIneq D`. A counterexample to the inequality without the hull would therefore be insufficient on its own to refute the target.

## Input data and definitions of both sides

| Symbol | Definition and use | Files and lines |
| --- | --- | --- |
| `D` | The structure `Iut.InitialThetaData` includes a number field, an algebraic closure, an elliptic curve, a set of places, global conditions, admissible prime data, `OrbicurveData`, and local data. The notation `D.ℓ` stands for `D.prime.ℓ`. | `Cor312/ThetaData/Basic.lean` 81–113, 125 |
| `s` | Let `n` be the number of capsules, `Wall.nC D = (D.ℓ - 1) / 2`. Then `Wall.sFactor n` is the mean of the squares of the integers from 1 to n. The same formula defines `D.wallS`. The lemma `one_lt_wallS` corresponds to `s > 1` in the README. | `Wall/Rss.lean` 303–308, `Wall/Pilots.lean` 55–81, 332–334 |
| q-pilot | `InitialThetaData.qPilot` constructs `QPilotData D` from `D`, specifying a finite set of bad places and their weights. At each such place, `QPilotData.logQ` uses the product of `qOrder` and the logarithm of the residue characteristic in a weighted sum. The inequality uses `D.qPilot.absLogQ = D.qPilot.logQ / (2 * (D.ℓ : ℝ))`. | `Concrete/ThetaRegion.lean` 348–352, `Cor312/LeftHandSide.lean` 58–67, 81–88 |
| `VC(I)` | `Wall.vcI D` is `vcIAt D`. It constructs the region for each capsule from `vcIComp`. | `Wall/Ind3.lean` 58–61, 80–81, 123 |
| `hull` | `Wall.hullOf D U` is `(LocalTheory.hull D.placeSect (nC D)).hullFamily U`. It takes the holomorphic hull separately for each capsule and retains the indices. | `Wall/Rss.lean` 328–329, `Concrete/Container.lean` 470–475, `Cor312/ContainerHull.lean` 105–110 |
| `log-vol` | `Wall.logVol D U` is `(LocalTheory.vol D.placeSect (nC D)).processionVol U`. It divides the sum of the `globalVol` values over the capsules by `proc.length`. | `Wall/Rss.lean` 311–314, 324–325, `Cor312/LogVolume.lean` 207–209 |

This review covers only the definitions and implication above. According to lines 6–7 of the README, the repository contains neither a proof nor a refutation of `SSIneq D`. No Lean build or axiom audit was performed.

## S01 step 2 — Scope of the equivalences

Source revision — the same pinned LANA commit. Paths and line numbers below refer to `Iut/` in that revision. The following are conclusions of source inspection.

Write `a = D.qPilot.absLogQ`, `s = sFactor (nC D)` and `V = logVol D (hullOf D (vcI D))`. The target is `SSIneq D`, i.e. `(s - 1) * a ≤ V`, for admissible `D : InitialThetaData.{0}`.

### Proof of the principal equivalence

`Lana91 D H` quantifies over two indices in a nonempty type `σ`, a family `H : σ → ThetaPmEllNFHT D`, and every Θ-link between the corresponding theaters. It requires a choice `ι` and `S : Ind3 D` whose pointed map equals `etaQ D` (`WallEquiv/Basic.lean`, 80–83). The proof `lana91_iff_ss` (111–113) composes the following equivalences.

| Declaration | Hypotheses and reasoning |
| --- | --- |
| `lana91_iff_wall` (Basic, 95–102) | For the specified family, Θ-links exist by `ThetaLink.nonempty_thetaLink` (Link.lean, 81–82). This removes the link quantifier because the required output equality is independent of the particular link. |
| `wall_theaterAlg_iff_ss` (Basic, 105–108) | Uses `wall3_iff_wall_of_volCompat` and `wall3_theaterModel_iff`. The concrete `theaterAlg` fixes the output to `lgp D S.1` for every choice (HodgeTheater/Wall.lean, 138–146). `theaterAlg_thetaShift` proves its log-volume shift (155–158). `theaterKummer` is the identity scaling (162); hence `theaterModel_volCompat` holds (179–180). `wall3_theaterModel_iff` applies the general conditional equivalence (184–187). |
| `wallOn_iff_ss_of_volCompat` (Wall/MultiContainer.lean, 407–412) | Requires `ThetaShift`, `VolCompat`, and a nonempty relation of theater pairs. The first fixes the output log-volume to `-s*a + logVol D S.1` (105–107). The second says that the shifts of the Kummer identifications agree (277), so pairwise transport has zero volume distortion. |

The proof uses `etaAnab_eq_etaQ_iff` (Wall/EtaAlg.lean, 151–153), which converts equality of pointed maps to output log-volume `-a`. Under the shift law and zero distortion the required region must have log-volume `(s-1)*a`. By `exists_ind3_logVol_iff` (Wall/Ind3.lean, 253–265), such a region exists precisely when `(s-1)*a ≤ V`. The reverse direction constructs it by positive archimedean scaling of the hull. The admissible regions are adelic and contained capsule-wise in the hull (213); `logVol_le_vcI` (244–245) supplies the upper bound. Thus the equivalence also depends on this region and volume model, including its scaling construction.

### Other proved formulations and scope

| Model or condition | Source result |
| --- | --- |
| Identified-copies algorithm `idAlg D` with output `lgp D S.1` | `wall_idAlg_iff` (Wall/IdentifiedCopies.lean, 468–498). |
| Any `A : EtaAlg D` with `A.ThetaShift` | `wall_iff_ss_of_thetaShift` (WallEquiv/Basic.lean, 131–135) uses `MultiContainer.ofAlg A`, with identity Kummer identifications. |
| Existence of an `Ind3` region with `logVol D (lgp D S.1) = -a` | `Exists91` and `exists91_iff_ss` (Basic, 85–88, 116–127). This is the numerical form for LGP output. |
| Log-theta-lattice and unit-induced Kummer data | `xi_iff_ss_model` and `xi_iff_ss_lgp_model` (Basic, 138–145). `LatticeKummer.unit` imposes `UnitInducedScaling` at every vertex (LogLink/Kummer.lean, 248–253); `thm311_model` proves compatibility inside this model (LogLink/Thm311.lean, 190–196), and `XiPrinciple` is its horizontal wall (203–204). |

For a multi-container model satisfying `ThetaShift`, write `δ(h₁,h₂) = M.distortion h₁ h₂`, the difference of Kummer volume shifts. `wallOn_iff_of_thetaShift` (MultiContainer, 341–353) gives the inequality `(s-1)*a - δ(h₁,h₂) ≤ V` for every pair in the relation. For all pairs, `wall3_iff_of_thetaShift` (373–386) gives `(s-1)*a + |δ(h₁,h₂)| ≤ V`. Thus `Wall3 → SSIneq` under the shift law (367–369); equality of all shifts provides the sufficient condition for equivalence. Nonzero distortion changes the required bound.

### Implications for the general interface

`EtaAlg` (Wall/EtaAlg.lean, 96–124) assumes a nonempty side type and (T1) action of input indeterminacies by permutation of choices, (T2) dependence only on the étale-unit data, and (T3) adelic output in the hull of a single (Ind1)-image of the theta-pilot region. These fields do not include the identified-copies shift law. For any such algorithm, `variant_of_wall` (201–204) derives the concrete `Corollary312Variant` from `Wall D A` using the output volume and `logVol_le_rhs` (Wall/Rss.lean, 374ff.). `variant_of_ss` (Basic, 168–169) derives the same variant from SSIneq using `idAlg`.

`numericalWall_iff` and `exists_wall_iff` (Wall/Checks.lean, 61–65, 173–180) identify the variant with `NumericalWall D` and with `∃ A : EtaAlg D, Wall D A`. In the latter direction the code permits a constant-output algorithm `trivialAlg` (142–151). This existential equivalence supplies no general reverse implication from the variant to SSIneq for admissible data. The abstract package independence result `nonDerivability` (WallEquiv/NonDerivable.lean, 556ff.) concerns `Thm311Package`; its arbitrary abstract parameters require separate realization before yielding a counterexample on actual initial Θ-data.

### Applicability to the ATG project

Retain the restricted identified-copies target `SSIneq D` and the explicit admissibility hypotheses. A transfer to (9-1) in that model requires an independently established ATG correspondence on the same data. A conclusion about arbitrary η-algorithms or the original IUT construction requires additional justification. The inspected equivalence proofs are present in source; their transitive dependencies, axiom sets and compilation remain unchecked.

## S01 step 3 — Local and global log-volume

The following definitions and theorems are taken from the pinned LANA commit. Paths are relative to the repository's Iut directory. The discussion is restricted to admissible initial Θ-data. Source inspection established the following formulas. Independent Lean compilation and an audit of transitive dependencies remain pending.

### Fields, indices and weights

Let \(D\) denote the initial Θ-data, \(F=D.F\), \(k=F_{\mathrm{mod}}\) and \(K=D.Kt\), the ℓ-torsion field. Let \(n=(\ell-1)/2\). For each capsule \(i=0,\ldots,n-1\), the label set \(I_i=\{0,\ldots,i+1\}\) has cardinality \(m_i=i+2\). For a rational place \(v_0\) (a prime \(p\) or infinity), let \(X_{v_0}\) be the finite fiber of places of \(k\) over \(v_0\). A packet has components indexed by the functions \(c:I_i\to X_{v_0}\). The valuation section \(\sigma\) chooses a place of \(K\) above each place of \(k\). The local fields in the tensor are \(K_{\sigma(c(j))}\), while their packet weights come from \(k\).

| Source declaration | Definition |
| --- | --- |
| `InitialThetaData.Kt` (Cor312/ThetaData/Basic.lean:132), `Fmod`, `placeSect`, `Lab` (Concrete/ThetaRegion.lean:104–122) | Torsion field, field of moduli, section from moduli-field places to torsion-field places, and capsule labels. |
| `standard_capsule_card` (Cor312/Procession.lean:121), `nC` (Wall/Rss.lean:303) | Number of capsules \(n\) and number \(m_i=i+2\) of factors. |
| `toRational`, `Fiber`, `tuple`, `packet` (Concrete/Container.lean:53–65, 222–244, 259–262) | Rational-place classification, fiber, section of the tuple, and direct-sum presentation whose summands are tensor products. |
| `ramIdx`, `inertDeg`, `localDeg`, `placeWeight`, `infPlaceWeight` (Concrete/LocalTheory.lean:38–55) | For \(v\) finite, \(e_v,f_v\) and \(w_v=e_v f_v/[k:\mathbb Q]\); at infinity \(w_v=\operatorname{mult}(v)/[k:\mathbb Q]\), with multiplicity 1 or 2. |
| `weight_sum_one` and `tupleWeight` (Concrete/Container.lean:163, 338–340), `sum_tupleWeight` (Wall/Rss.lean:228–230) | \(w(c)=\prod_{j\in I_i} w_{c(j)}\); the sum of place weights in each fiber is 1 and the sum of tuple weights in each packet is 1. |

The left-hand side has a different weight convention. The q-pilot sums \(f_w\,\operatorname{ord}_w(q_w)\log p_w/[F:\mathbb Q]\) over bad places of \(F\), with the integer uniformizer-normalized order, and divides by \(2\ell\) to obtain \(a=|\log q|\) (Concrete/ThetaRegion.lean:345–352; Cor312/ThetaData/Basic.lean:173–180; Cor312/LeftHandSide.lean:81–88). The order is positive at bad places, \(a>0\) (Wall/Scaling.lean:381), and \(s>1\) (Wall/Pilots.lean:334). Here and in the volume formulas, `Real.log` denotes the natural logarithm. The field, order and degree conventions must be retained when comparing these left-hand contributions with the right-hand side.

### Tensor dimensions, lattices and measure

The base field \(k_0\) is \(\mathbb Q_p\) at \(p\) and \(\mathbb R\) at infinity. For a valid tuple, \(T_c=\bigotimes_{j\in I_i,k_0}K_{\sigma(c(j))}\). In Lean, `Factor` is the adic completion modulo the junk ideal, which is ⊥ at a place over the specified prime. `tuple_isOver` certifies that each finite factor in our tuples lies over \(p\). The basis index `PacketIndex` is the product of factor basis index types. Consequently the dimension \(d_c\) is the product of factor dimensions over \(k_0\), given exactly by `finrank_tensor_eq_card`. This uses dimensions of the torsion-field completions, rather than the degrees of the moduli-field places used for weights. The local degree has convention \(e_w f_w=[K_w:\mathbb Q_p]\); the exact declaration to identify the completion finrank with that integer is still to be checked when formalizing the correspondence.

At finite places, the reference integral structure \(O_c\) is the integral closure of \(\mathbb Z_p\) in \(T_c\). The tensor-product order \(R_c=\bigotimes_j\mathcal O_{K_{\sigma(c(j))}}\) is a full lattice in the tensor space and lies in \(O_c\). The finite component \(U_c\) of `vcI` uses `tensorLogShell` (the \(\mathbb Z_p\)-span of elementary tensors of local log-shell elements). The code also defines `logShellSubmodule`, generated after multiplication by the integral closure. These are distinct constructions. In the finite-factor completion, the local log-shell is \((2p)^{-1}\log(1+\mathfrak m_w)\).

| Source | Declaration or result |
| --- | --- |
| Concrete/LocalConstruct/Packet.lean:317–323, 472–474, 520–535 | `Factor`, `baseField`, `Tensor`, `PacketIndex` |
| Concrete/LocalConstruct/Volume.lean:219–235 | `finrank_tensor_eq_card`, `finrank_tensor_finite_pos`, `finrank_tensor_infinite_pos` |
| Concrete/LocalConstruct/Integral.lean:185–212, 389ff.; MaximalOrder.lean:184–193 | Tensor-product order, existence of scaled basis elements in it, integral closure and order inclusion |
| Concrete/LocalConstruct/LocalLogShell.lean:39–41; LogShell.lean:289–306; Theory.lean:120–123; Wall/Ind3.lean:58–61 | Local log-shell, tensor-product log-shell, integral-closure-generated log-shell, and the choice used for the finite VC(I) component |

For an admissible measurable region \(U\) of positive finite Haar measure \(\mu_c\), the normalized log-volume is

$$
L_c(U)=\frac{1}{d_c}\log\frac{\mu_c(U)}{\mu_c(O_c)}.
$$

This is `componentVol` (Concrete/LocalConstruct/Volume.lean:194–198). It vanishes on \(O_c\). At \(p\), `componentVol_prime_preimage'` (276–280) gives \(L_c(p^{-1}U)=L_c(U)+\log p\), hence multiplication by \(p\) subtracts \(\log p\). The code's `ordp` (Concrete/LocalTheory.lean:59–60) is normalized by \(\operatorname{ord}_p(p)=1\) (Concrete/LocalConstruct/Arithmetic.lean:74), using the completion norm divided by the local degree in its logarithmic expression. Thus it differs from the integer order on a local uniformizer. The rank division in \(L_c\), the product weights, and the procession average are three separate normalizations.

`leastHull` (WallEquiv/Gap.lean:84–89) is the intersection of all regions \(bO_c\), with \(b\) a unit in the tensor algebra, containing \(U\). Existence of a least such region for an admissible \(U\) is established in Concrete/LocalConstruct/Theory.lean:264–279. The admissible class consists of nonempty relatively compact measurable regions of positive finite Haar measure (Admissible.lean:56–57). The unit-scaled integral structures specify the hull precisely.

### Exact finite-place contribution

Define, for a finite place \(w\) of \(K\) above \(p\), the log-shell radius

$$
\rho_w(p)=\sup_{0\ne z\in\mathcal I_w}(-\operatorname{ord}_p(z)).
$$

`logShellRadius`, `exists_isGreatest_logShellRadius` (WallEquiv/VcI.lean:464–472) define this number and provide a nonzero element \(y_w\) of maximal norm attaining it. `leastHull_tensorLogShell_eq` (529–536) identifies the hull of \(U_c\) with \((\bigotimes_j y_{\sigma(c(j))})O_c\). `componentVol_leastHull_tensorLogShell_eq` (603–613) consequently gives the exact formula \(L_c(\operatorname{hull}U_c)=\sum_j \rho_{\sigma(c(j))}(p)\log p\), at every prime, under the valid-factor hypotheses. This is the most direct existing finite-place formula for the target.

The radius is nonnegative because 1 belongs to the local log-shell (the proof at 478–479) and has normalized order zero by the definition of `ordp`. The finite hull contribution is therefore nonnegative. These sign observations are deductions from the inspected definitions and proof, without a separately checked Lean declaration.

`hullPacket_finite` (806–815) proves the corresponding weighted formula:

$$
H_{i,p}=\sum_{c:I_i\to X_p}\left(\prod_j w_{c(j)}\right)
\sum_{j\in I_i}\rho_{\sigma(c(j))}(p)\log p.
$$

Under `IsTamePrime D p` (819–820), requiring odd \(p\) and \(e_w\le p-2\) for all \(w\) of \(K\) above \(p\), `hullPacket_tame` (844–853) replaces each radius by \(1-1/e_w\). At other primes retain the exact radius formula.

The product-weight simplification uses an existing Lean theorem, `Iut.sum_prod_tuple_mul_sum` (Concrete/Invariants.lean:79–86). For finite types of labels and places and weights with sum 1, it proves that the product-weighted sum of the sum of coordinate values is the number of labels times the weighted sum of one coordinate. Apply it here with \(f(v)=\rho_{\sigma(v)}(p)\log p\) and `LocalTheory.weight_sum_one`. Thus

$$
H_{i,p}=m_i\log p\sum_{v\in X_p}w_v\rho_{\sigma(v)}(p).
$$

The concrete specialization has been written in [FiniteHullReduction.lean](../proofs/lean/FiniteHullReduction.lean). It defines the weighted single-place contribution

$$
C_p(D)=\sum_{v\in X_p} w_v\rho_{\sigma(v)}(p)\log p
$$

and applies `hullPacket_finite` followed by `Iut.sum_prod_tuple_mul_sum` with weights on the moduli-field fiber. The first result is \(H_{i,p}=m_i C_p(D)\). Every hypothesis in the generic sum identity follows from the finite label and fiber types and `LocalTheory.weight_sum_one`. The factor identification uses `tuple_finite` and `finPart_finite`.

For the procession average, use the existing `LocalTheory.card_labelType` (Concrete/LocalEstimate.lean:81–84) and `Iut.sum_affine_quadratic` (Implication/Theorem110.lean:51–60), with quadratic and constant coefficients zero. Because \(n>0\) and \(2n+1=\ell\),

$$
\frac1n\sum_{i=0}^{n-1}H_{i,p}
=\frac{n+3}{2}C_p(D)
=\frac{\ell+5}{4}C_p(D).
$$

For any finite set \(P\) of primes containing all finite packet supports, summing this identity gives

$$
V(D)=\frac{\ell+5}{4}\sum_{p\in P}C_p(D)+V_\infty(D),
\qquad V_\infty(D)=\frac1n\sum_i H_{i,\infty}.
$$

Such a set exists by `finite_support_hullPacket` and the finite number of capsules. The identity eliminates the enumeration of place tuples in the finite part; the infinite component is retained in the exact expression. The Lean file contains the concrete radius contribution and theorems `hullPacket_finite_weighted_radius`, `hullPacket_finite_average`, and `hullPacket_finite_average_on` for any finite set of primes. It uses the existing general weighted-sum and capsule arithmetic proofs. The new specializations have been derived from those proofs but have not been compiled because the pinned Lean toolchain and dependencies are unavailable locally.

The unhulled component has `componentVol_tensorLogShell_eq` (VcI.lean:165–166), \(L_c(U_c)=\mathrm{shellExcess}+\mathrm{orderVol}\), where `orderVol_nonpos` (102–105) makes the order term nonpositive. The named propositions `ShellExcessAdditive` and `PacketIndexFormulaGalois` (631–646) are explicitly introduced as unproved identifications. They must remain proof obligations if used. Their use is unnecessary for the exact finite hull formula above.

### Infinite place

For \(v_0=\infty\), `ArchFactor` is the real or complex completion (Concrete/LocalConstruct/Packet.lean:438–451). `InitialThetaData.isComplex_Kt` (WallEquiv/Gap.lean:486–490) shows that \(K\) is totally complex. The real dimension of a tensor with \(m_i\) complex factors is \(2^{m_i}\), as computed in the proof of `exists_ne_maximalSpectrum` (Gap.lean:393–401). The reference region is `archIntegral`, the product unit-disc region defined by \(\|{\rm archChar}_b(x)\|\le1\) for all component characters (Archimedean.lean:328). The archimedean log-shell is the ball of radius \(\pi^{m_i}\) for the tensor-product inner product (`archLogShell`, ArchLogShell.lean:278–280). The local Haar formula still divides by the real dimension. `componentVol_arch_scale` gives \(L_c(tO_c)=\log t\) for \(t>0\) (Volume.lean:251–253).

The existing Lean result for the hull, `componentVol_archLogShell_le_leastHull_le` (VcI.lean:653–667), gives

$$
L_c(U_c)\le L_c(\operatorname{hull}U_c)\le m_i\log(\sqrt2\,\pi).
$$

The weighted packet term \(H_{i,\infty}\) uses exactly the same tuple weights as at finite places. The upper bound for its procession average is \((\ell+5)\log(\sqrt2\,\pi)/4\), by summing the existing bounds with normalized weights. This derived expression has not been separately formalized here. VcI.md §2(e), lines 149–178, presents an exact archimedean calculation on paper with \(N=2^{m_i-1}\), giving \(m_i\log\pi+\tfrac12\log N\) for the hull volume. The note identifies a discrepancy with the smaller IUT IV bound \(m_i\log\pi\) and records LANA's choice of the tensor-product ball. Treat that comparison and exact calculation as a paper analysis. The named Lean result supplies the stated upper bound, so the exact infinite-place contribution remains to be evaluated or bounded in the applicable direction. An upper bound on \(V(D)\) lying strictly below the left-hand side would suffice for a refutation at admissible data. Establishing the inequality through a bound on \(V(D)\) requires a sufficient lower bound.

### Global aggregation and separation of gaps

`hullPacket` (WallEquiv/VcI.lean:689–693) is \(H_{i,v_0}=\sum_c w(c)L_c(\operatorname{hull}U_c)\). `logVol_hull_vcI_eq` (741–744) and `ssIneq_iff_packets` (889–892) identify the target right-hand side and the entire inequality exactly:

$$
V(D)=\frac1n\sum_{i=0}^{n-1}\sum_{v_0}H_{i,v_0},\qquad
SSIneq(D)\ \Longleftrightarrow\ (s-1)a\le V(D).
$$

The unweighted outer average uses \(n\). `globalVol` and `finite_support_packetVol` (Cor312/LogVolume.lean:177–189) use zero volume of the integral packet outside the finite support of an admissible region. `vcIAt` (Wall/Ind3.lean:80–104ff.) bounds the exceptional places by infinity, 2 and primes ramified in \(K\). `finite_support_hullPacket` (VcI.lean:752–757) certifies finite support for the hull sum. Bad reduction places are relevant to the pilot and the gap, and do not replace the support of the hull volume.

There are two separate volume differences:

- Hull expansion \(E(D)=V(D)-\log\operatorname{vol}(VC(I))\). `logVol_hull_vcI_sub_eq` (VcI.lean:762–768) expresses it as the procession average of `defectPacket` (697–705), the weighted `shellDefect` at finite places and `archDefect` at infinity. The defects are nonnegative (Gap.lean:438–465; VcI.lean:770–779).
- Ind2 gap \(\Delta(D)=R(D)-\log\operatorname{vol}(LGP\cdot\operatorname{hull}(VC(I)))\), where \(R(D)\) denotes `(concreteVariantData D).rhsData.rhs`, the variant's right-hand side. `gap`, `gap_nonneg`, `gap_eq_rhs_add` (Gap.lean:505, 514, 523–527) give \(\Delta\ge0\) and \(\Delta=R+s a-V\). `ind2Term` (747–754) is the volume of the hull of the theta-component minus the volume of the hull of the base tensor log-shell scaled by \(q_{v_j}^{j^2}\) (the scale element of ThetaRegion.lean:126–139). The term is nonnegative and vanishes outside bad residue characteristics (756–776). `gapHullAt` (895–898), `finite_support_gapHullAt` (949–955) and `gap_eq` (961–970) express \(\Delta\) as the averaged weighted sum of these terms at finite bad primes. The infinity term is zero because the two hull contributions cancel in this difference. The theorem `gapNoHull_eq_gap_add` (569–574) gives \(\Delta_{\rm noHull}=\Delta+E\).

Thus `ss_iff_le_rhs_sub_gap` (Gap.lean:531–534) gives the equivalent statement \(-a\le R-\Delta\). The gap decomposition alone cannot supply \(V(D)\), and the vanishing of its infinity term does not remove the infinity term of \(V(D)\). Both the original volume and any proposed ATG bound must retain the stated domain, scaling, normalization and independent measure definitions.

### Status for later formalization

Reuse the existing Lean declarations for the packet inequality, finite hull formula, weighted-sum identity, support, scaling, hull expansion and gap decomposition. The source files distinguish the exact finite formulas from the archimedean bound, the paper-only exact archimedean calculation, and the unproved general order and shell identities. Compile the specialization of the finite weighted sum and check any sufficient archimedean estimate in the later Lean work. The ATG definitions, candidate comparison theorem and translation remain for their approved stages.

## S01 step 4 — Simultaneous adelic comparison and arithmetic tensor geometry

### Source and scope

The ATG reference is the December 14, 2026 manuscript at pinned OpenAI Math commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. The following paper references use TeX line numbers and labels from [build/main.tex](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex), rather than a README summary. The paper's principal result is Theorem 1.3 (`thm:A3`). Its proof cites a December 11 adelic comparison theorem. The present review extracts the December 14 result and its scope, together with the closest existing Lean interfaces and proofs.

### Placed tensors and functional axioms

The manuscript defines a placed tensor over a field \(k\) as a finite coordinate array with each leg of positive dimension assigned to a point of \(\mathbb R^2\). Legs at the same point may be grouped in the product basis. Leg permutations and insertion or removal of one-dimensional legs are allowed. Products retain all placements. A scalar has no legs (lines 121–129).

The field admits a real additive nonarchimedean valuation \(\mathrm{val}\), possibly trivial, with \(\mathrm{val}(0)=+\infty\). Locally integral entries have nonnegative valuation. A restriction acts by a tensor product of linear maps grouped by distinct points, and is integral when all map entries are integral. A direct sum on a common finite nonempty set \(S\) has disjoint coordinate blocks at every point of \(S\) (`def:restriction`, lines 131–154).

The width is the normalized mean width of the finite set of points:

$$
W(S)=\tfrac12\int_0^{2\pi}\max_{x\in S}(\cos\theta,\sin\theta)\cdot x\,d\theta.
$$

This equals half the perimeter of the convex hull, counting a segment twice. In particular, the width is zero for a singleton and the distance for a pair. With natural logarithms throughout the paper, the direct-sum operation on values is

$$
\operatorname{soft}_w(a_1,\ldots,a_m)=w\log\sum_j\exp(a_j/w)\quad(w>0),\qquad
\operatorname{soft}_0(a_1,\ldots,a_m)=\max_j a_j.
$$

Here \(\exp(-\infty)=0\) and \(\log0=-\infty\) (lines 90–91, 156–172). A tensor functional \(\Pi\) assigns real values to nonzero tensors and \(-\infty\) to zero, adds under tensor products, has scalar value \(\Pi(c)=-\mathrm{val}(c)\), is nonincreasing under integral maps at a point, and evaluates a direct sum on \(S\) by \(\operatorname{soft}_{W(S)}\) (`def:A-price`, lines 174–185).

### Theorem 1.3 (simultaneous adelic comparison)

Work over a fixed algebraic closure \(\overline{\mathbb Q}\). There exists a single geometric tensor functional \(H\), using the trivial valuation and homogeneous of degree one under positive dilation of the placements. For every rational prime \(p\) there exists a Borel probability law on pairs \((v,P_1)\). Here \(v\) is a place of \(\overline{\mathbb Q}\) over \(p\), with \(|p|_v=p^{-1}\), and \(P_1\) is a local tensor functional for the valuation \(-\log|\cdot|_v\). On every number field \(K\subset\overline{\mathbb Q}\) the induced distribution of places \(w\mid p\) is

$$
n_w=\frac{[K_w:\mathbb Q_p]}{[K:\mathbb Q]}.
$$

For every pair in the support of the law, and every scale \(\lambda>0\), define

$$
P_\lambda(T;\mathbf x)=\lambda P_1(T;\mathbf x/\lambda).
$$

This gives a local tensor functional for the valuation \(-\lambda\log|\cdot|_v\), with pointwise continuity in \(\lambda\) on \((0,\infty)\). The same scale-one sample is used for all scales. For every nonzero placed tensor \(T\) whose coefficients are algebraic integers and every \(\lambda>0\), the theorem asserts

$$
P_\lambda(T)\le H(T),\qquad
\sum_{p}\mathbb E_{\lambda,p}\left[H(T)-P_\lambda(T)\right]
\le\lambda h_\infty(T).
$$

The first inequality holds throughout each law's support simultaneously for all such tensors and scales. The expectation uses the induced law of the pair \((v,P_\lambda)\). Several functionals can occur at one place, and the law is chosen before specifying the test tensor. The sum runs over all rational primes. Its nonnegative terms are bounded in finite partial sums and hence the series converges. Finite prime support of the loss is unnecessary for general tensors (`thm:A3`, `eq:A-scale`, `eq:A-height`, lines 189–239, 246–255, 782–816).

The archimedean height is

$$
h_\infty(T)=\frac{1}{[K:\mathbb Q]}\sum_{\sigma:K\hookrightarrow\mathbb C}\log\|\sigma T\|_{\rm F},\qquad
\|\sigma T\|_{\rm F}=\sqrt{\sum_{\alpha}|\sigma(T_\alpha)|^2}.
$$

Any number field containing the finite coefficient array may be used. The height is independent of extension of that field and of the placements. It is computed in the coordinate bases. Real embeddings count once and conjugate complex embeddings both count, equivalently using the archimedean local-degree weights \([K_w:\mathbb Q_{w_0}]/[K:\mathbb Q]\). For an integral scalar \(c\ne0\), the loss is \(-\lambda\log|c|_v\) and equality follows by the product formula (lines 197–207, 243–244, 742–744, 815–816).

The proof uses Theorem A.1(3) of the December 11 manuscript *Adelic comparison for tensors and Hodge filtrations* over a totally imaginary number field at scale one. In the December 14 proof (lines 704–744), the quoted number-field inputs are \(P_v(T)\le H_K(T)+\log F_v(T)\) and \(\sum_v n_v(\mathbb E P_v(T)-H_K(T))\ge0\), where \(F_v\) is the entrywise maximum norm at finite places and Frobenius norm at infinite places. Integrality gives \(F_v(T)\le1\) at finite places. The subsequent proof uses compatibility of place marginals, compactness and weak limits of probability laws, and rescaling to obtain the simultaneous version (lines 746–817). The cited December 11 input and the full paper proof have not been independently verified in Lean.

### Integer matrix specialization

For an integer matrix \(T\) of positive rank \(q\) over \(\mathbb Q\), let \(d_1,\ldots,d_q\) be its nonzero Smith invariant factors. Place its row and column legs one unit apart. Then the paper obtains

$$
H(T)=\log q,\qquad P_\lambda(T)=\log\sum_{j=1}^q |d_j|_p^\lambda,
$$

$$
\sum_p\log\frac{q}{\sum_{j=1}^q p^{-\lambda\operatorname{ord}_p(d_j)}}\le
\lambda\log\|T\|_{\rm F}\qquad(\lambda>0).
$$

Unimodular row and column changes preserve the value by integral restriction in both directions. Projecting away and reinserting zero rows and columns also preserve it. The remaining diagonal tensor is a direct sum of scalars with width one. Consequently the local value is independent of the sampled functional. Only primes dividing some nonzero Smith factor contribute. For \(\lambda\to\infty\) the denominator approaches the rank modulo \(p\). These are the introductory matrix result and its derivation (lines 93–111, 257–265).

The later first-order-loss corollary (`cor:A-first`, lines 998–1043) is relevant to normalized valuations. For each fixed nonzero integral placed tensor, the nonnegative loss \(L_T(\lambda)=H(T)-P_\lambda(T)\) is concave and nondecreasing, and \(L_T(\lambda)/\lambda\) is nonincreasing in \(\lambda>0\). The corollary gives

$$
D_T=\lim_{\lambda\downarrow0}\frac{L_T(\lambda)}{\lambda}\in[0,+\infty],\qquad
\sum_p\mathbb E_{1,p}D_T\le h_\infty(T).
$$

For that fixed tensor, \(D_T\) is finite almost surely at each prime. For matrices at distance one, differentiation yields the exact formula

$$
D_{T,p}=\frac{\log p}{q}\sum_{j=1}^q\operatorname{ord}_p(d_j)
\ge \frac{\log p}{q}(q-\operatorname{rank}(T\bmod p)).
$$

For a square invertible integer matrix this specializes to \((\log p/q)\operatorname{ord}_p(\det T)\), a normalized log-index of the image of the standard \(\mathbb Z_p\)-lattice. This consequence follows from the Smith determinant formula. It is particularly relevant for comparing lattice measurements. For an integer matrix \(\operatorname{diag}(1,p^m)\), the finite-scale loss at \(p\) is bounded by \(\log 2\), whereas the first-order loss is \(m\log p/2\), so the scale choice matters for detecting divisibility depth.

### Existing Lean definitions and arithmetic comparison

The repository's own coverage notes qualify the formalization: [docs/385.md](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/docs/385.md) explicitly excludes the main results of the December 14 ATG manuscript, and [docs/382.md](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/docs/382.md) excludes the general tensor bounds and adelic comparison of Hodge filtrations from the December 11 Comparator statements. Related mathematical definitions and a substantial finite-place arithmetic comparison proof are present in the Extended Riemann Hypothesis formalization. In the following inventory, `Price/` denotes `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/`; its declarations are under `OAI.NumberTheory.ExtendedRiemannHypothesis`. `Transcendence/` denotes `lean/OAI/NumberTheory/Transcendence/`.

| Paper component | Existing Lean declaration and location | Scope |
| --- | --- | --- |
| Placed finite array and grouping | `Tensor.Layout`, `Tensor.tmul`, `Tensor.Layout.Res` (`Transcendence/Tensor/Layout.lean`, 35, 180–189) | Finite typed coordinate layouts, tensor product and pure-kernel restriction. |
| Logarithms and zero | `logBot`, `expBot`, `scaleBot`, `soft` (`Price/Defs.lean`, 15–27) | Natural logarithms in `WithBot ℝ`. Zero is represented by bottom. |
| Disjoint blocks and integral local maps | `IsBlock`, `FlexPrice`, `Price`, `PlanePrice` (`Price/Defs.lean`, 29–68) | Integral pure kernels have entries of absolute value at most 1. Product, scalar, nonincrease and block soft-sum laws are fields of the structure. `FlexPrice.real` defaults to zero only on the zero tensor. |
| Geometric functional | `trivAV`, `ColdPrice` (`Price/Defs.lean`, 71–76) | Trivial absolute value and homogeneity under positive dilation. |
| Width | `Tensor.Flat.width` (`Transcendence/Tensor/Flat/Defs.lean`, 30–33), `Tensor.Flat.Cap.width_pair` (`Flat/Geometry.lean`, 127) | Normalized planar Gaussian mean width, matching the normalization explained in the December 14 proof at lines 714–717. The pair-width theorem gives distance. |
| Width and soft scaling, placement continuity | `Tensor.Flat.width_image_smul`, `scaleBot_soft` (`Price/Scale.lean`, 12–35), `Price.continuous_real_map` (`Price/Movement.lean`, 163–175) | Existing proof components for the deterministic scaling formula and continuity. The simultaneous law still requires separate work. |
| Local normalization and weights | `Arith.FinPlace.abv`, `Arith.Place.weight` (`Transcendence/Arith/Place/Defs.lean`, 78–83, 108–123, 170–186), `Arith.Place.sum_weight_comap`, `Arith.Place.sum_weight_base` (`Arith/Place/Product.lean`, 243–259) | Absolute value normalized to extend the usual p-adic one, finite degree `e*f`, infinite multiplicity, and normalized weights. The sum over a place fiber is 1 and weights are compatible under restriction. |
| Frobenius height | `Price.archEu`, `Price.arch` (`Price/ProductFormula.lean`, 50–56) | Euclidean size at each infinite place and weighted log average over infinite places. This is the height appearing in the Lean comparison. |
| Local price at scaled place | `ColdPrice.Sample` (`Price/ProductFormula.lean`, 66–71) | Absolute value on an ambient field extending the t-th power of the base-place absolute value. Uniform upper relation to H for every locally integral tensor. |
| Arithmetic comparison existence | `Price.localProductFormula`, `ColdPrice.exists_pf` (`Price/Global.lean`, 13–23); `ColdPrice.ProductFormulaAt`, `ColdPrice.ProductFormula` (`Price/ProductFormula.lean`, 74–84) | One cold price works over every number field embedded into an algebraic extension of Q; thermal samples are chosen for each test tensor, positive scale and finite set of places. This is a proved Lean theorem at the source level. |
| Finite family of distinct places | `ColdPrice.ProductFormulaAt.query`, `ColdPrice.ProductFormulaAt.sample_nonempty` (`Price/Sampling.lean`, 18–43) | Reindex the inequality by an arbitrary finite type of distinct places and obtain sample existence. |
| Matrix building blocks | `FlexPrice.val_delta`, `FlexPrice.val_smul` (`Price/Basic.lean`, 189; `Price/Defs.lean`, 45–47), `Price.direct`, `Price.val_wire` (`Price/Defs.lean`, 58–61; `Price/Sum.lean`, 119–123) | Scalar and coordinate basis evaluations, exact block direct sums and value of the identity wire. With appropriate integral Smith transformations these are components of the matrix proof. |

The exact quantifier order of `ColdPrice.exists_pf` is important. For an ambient field `A` of characteristic zero algebraic over ℚ, it proves existence of `H : ColdPrice A` satisfying `H.ProductFormula`. For every number field `K`, embedding `i : K →+* A`, finite coordinate type `X`, planar `Layout`, nonzero `T : X → K` with `∀ x, IsIntegral ℤ (T x)`, finite set `s` of finite places, and positive real `t`, `ProductFormulaAt` supplies a family `P : ∀ v : s, H.Sample i t v` such that

$$
\sum_{v\in s} n_v\bigl(H(i\circ T)-P_v(i\circ T)\bigr)\le t\,\mathrm{Price.arch}(T).
$$

Each sample satisfies the local comparison uniformly: its local value is at most H on all entries integral for that sample's absolute value. The samples themselves may depend on the test tensor, finite set, and scale. The manuscript's December 14 simultaneous probability laws, their support and expectations, and the first-order loss corollary call for additional formalization if needed. The finite-set comparison is already represented by `ColdPrice.exists_pf` and is a candidate for direct use when the eventual translation only requires a single tensor at a fixed scale and finitely many places. The matrix formula is independent of the sample, so the finite-set theorem is also a promising input for its specialization. An assembled proof of that specialization and all-prime inequality was not located in the inspected Lean source.

A separate tensor-price API in `Transcendence/Tensor/Price.lean` (33, 69–86) defines `bits`, `TP` and `Width` through asymptotic wire supply over ℂ, in base 2. `TensorRate/Basic.lean` (95–105) defines `Exact` for geometric profiles, and `TensorRate/ExactProfile.lean` (15–19) states a profile characterization with conversion by `Real.log 2`. The arithmetic `ColdPrice` API already uses natural logarithms and explicitly carries the absolute value, so it matches this particular application more directly.

### Implications for the LANA volume calculation

The finite-place radius review in step 3 uses normalized additive order, with \(-\log|z|_w=\operatorname{ord}_p(z)\log p\). Its hull contribution is obtained by maximizing \(\log|z|_w\) on each local log-shell and multiplying by the capsule count factor. ATG measures the loss between geometric and local tensor functionals under integral restrictions. The first-order matrix expression has the form of a dimension-normalized lattice index, but a correspondence must account for the sign of the hull's logarithmic Haar volume and the rank or dimension used in the normalization. Furthermore, LANA uses weights over the moduli field and local tensor factors over the torsion field. ATG weights belong to the number field of the chosen coefficient array. The local log-shell elements are in completions, and a finite global integral coefficient array representing the required data has yet to be established. The ATG Frobenius height also requires a separate identification or bound relating it to the q-pilot and the retained infinite-place term. These are specific unresolved requirements for applying the comparison to the restricted LANA target. Neither the wall inequality nor a correspondence has been established by this step.

### Verification limits

All 33 selected source files were byte-checked against the pinned ATG commit. The inspected arithmetic comparison declarations have proof bodies, and the searched `Price` source directory contains no explicit `sorry`, `admit`, or `axiom` declarations. The imported dependency tree has not been audited, and neither compilation nor `#print axioms` was run. The pinned OpenAI Math toolchain is Lean v4.34.1 and LANA's is v4.32.0. Consequently compatibility and verification of the common Lean environment remain S02 work. Step 4 is a source review. No new Lean statements or proof scripts are required by this step.

## S01 step 5 — Consolidated correspondence inventory

The fixed statement, domain, quantifiers, normalization and model are in [target.md](target.md). The following crosswalk consolidates the earlier source analyses. It records candidate reuse and the status of each correspondence. The symbol \(A_L\) denotes the LANA left-hand quantity, and \(V\) its right-hand hull volume. The ATG quantities \(A,B\) and translation \(\Phi\) will be specified in S02.

### Source keys and page verification

| Key | Pinned revision and path | Page and locator convention |
| --- | --- | --- |
| LANA | `5594945af112fe6adbd1de38469798ebf3637761`, `sources/lana-iut/Iut/` | Lean and Markdown files use line numbers. `WallEquiv/README.md:27–28` identifies the target and gives [LANA] Section 9.2, pp. 45–46, for (9-1). `WallEquiv/VcI.md:15–33` identifies the hull and cites IUT III, Proposition 3.9(i), p. 115, and Corollary 3.12, Steps (xi-d)–(xi-f), pp. 183–184. Those external page references are as reported by the pinned LANA text. |
| ATG | `25d68c071b4859f800ddbe07a3d51f37830104d2`, `sources/openai-math/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/` | [paper.pdf](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf) has 162 pages. Page labels coincide with one-based PDF indices on all cited pages. Proposition and theorem numbers, page references and the matching `build/main.tex` labels and lines were located in the pinned source and PDF. |
| Adelic | Same OpenAI Math SHA, `sources/openai-math/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/` | [paper.pdf](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf), pp. 5–6, Section A1 and Theorem A.1 (`thm:Aprices`, `build/main.tex:326–335, 386–414`). This is the specific cited input to the ATG theorem. |
| ATG Lean | Same OpenAI Math SHA, `sources/openai-math/lean/OAI/NumberTheory/` | `ERH/Price/` below abbreviates `ExtendedRiemannHypothesis/Price/`; `Transcendence/` is the literal source directory. Declarations in `ERH/Price/` use namespace `OAI.NumberTheory.ExtendedRiemannHypothesis`. Source files have line references. |

| ATG paper result | PDF page(s) | `build/main.tex` |
| --- | ---: | --- |
| Opening integer matrix bound, natural logarithms | 1 | 85–111 |
| Definitions 1.1 and 1.2, width and local absolute-value scale | 2 | `def:restriction`, `def:A-price`, 121–195 |
| Theorem 1.3, height, place law, equations (1.1)–(1.2) | 3 | `thm:A3`, `eq:A-scale`, `eq:A-height`, 197–239 |
| Matrix evaluation by Smith factors | 3 | 257–265 |
| Proof of Theorem 1.3, number-field input and compatible limits | 10–11 | 704–817 |
| Corollary 2.2, First-order loss, and exact matrix derivative at zero | 14 | `cor:A-first`, 998–1043 |

The cited December 11 Theorem A.1 concerns a totally imaginary number field \(K\), with Euclidean norm at infinity and maximum norm at finite places. Its part (3) gives the pointwise bound and product inequality used by the December 14 proof, for each nonzero tensor over \(K\). The December 11 theorem permits dependence of the local distribution on \(\lambda>0\), and its archimedean direct-sum width parameter is \(W(S)+\lambda/2\). The December 14 theorem uses the finite-place laws at scale one, compatibility limits and dilation to obtain its simultaneous comparison. Verification of these paper arguments in Lean remains unchecked. The earlier finite-place Lean theorem has its own precise quantifier order as described above.

### Crosswalk of LANA target quantities and potential ATG counterparts

The table uses the source keys above. A matching type or formula in a row supplies a starting point for the indicated proof obligations. Every proposed cross-system identification in the last column is open.

| LANA quantity or theorem (source and lines) | ATG counterpart and reusable Lean source | Hypotheses and proof obligation |
| --- | --- | --- |
| `InitialThetaData`, `qOrder`, and `Kt` (`Cor312/ThetaData/Basic.lean:81–113, 125–132, 173–182`) | Placed tensor and restriction of Section 1.1, Thm. 1.3 (ATG pp. 2–3); `Tensor.Layout` (`Transcendence/Tensor/Layout.lean:35`), `ColdPrice.ProductFormulaAt` (`ERH/Price/ProductFormula.lean:74–84`) | Retain all dependent fields of the initial data, the field embeddings, nonzero tensor and integrality hypotheses. Construct a domain map and demonstrate global realizability where necessary (B01, B07). |
| `nC`, `sFactor`, `absLogQ` (`Wall/Rss.lean:303–308`, `Wall/Pilots.lean:55–81`, `Cor312/LeftHandSide.lean:81–93`) | Matrix invariant factors at distance one and first-order loss (ATG pp. 1, 3, 14); `Price.val_wire`, `Price.direct` (`ERH/Price/Sum.lean:119–123`, `Defs.lean:58–61`) | Multiplication or other chosen map must represent the Tate parameter at the right scale, including the factor \(1/(2\ell)\), the average of \(j^2\) and all degrees. A rank of a matrix is a different indexing quantity from the number of capsules (B02, B03). |
| Uniformizer-normalized `qOrder`, rational-prime-normalized `ordp` (`Cor312/ThetaData/Basic.lean:173–177`, `Concrete/LocalTheory.lean:59–60`, `Concrete/LocalConstruct/Arithmetic.lean:74`) | ATG scalar loss (p. 3) and matrix first-order loss (p. 14); `Arith.FinPlace.abv` (`Transcendence/Arith/Place/Defs.lean:108–123`), `ColdPrice.Sample.av_map` (`ERH/Price/ProductFormula.lean:69`) | Convert the two order conventions, `-log |·|`, the scale, rank division, sign, and any fractional Smith exponents after clearing denominators (B02, B03, B07). |
| `PacketIndex`, `Tensor`, `finrank_tensor_eq_card`, `componentVol` (`Concrete/LocalConstruct/Packet.lean:317–323, 472–474, 520–535`; `Volume.lean:194–198, 219–235`) | Def. 1.1, 1.2 (ATG p. 2); `Tensor.Layout`, `Tensor.tmul`, `Price` (`Transcendence/Tensor/Layout.lean:35, 188–189`, `ERH/Price/Defs.lean:37–61`) | LANA tensor-space dimension and normalized additive Haar measure must be related to the ATG coordinate-array format and scalar/matrix loss. A placed tensor functional is a separate quantity whose equality or bound must be proved (B03, B05). |
| `placeSect`, `weight_sum_one`, `tupleWeight`, `sum_tupleWeight` (`Concrete/ThetaRegion.lean:104–122`; `Concrete/Container.lean:163, 338–340`; `Wall/Rss.lean:228–230`) | Theorem 1.3 place marginals (ATG p. 3); `Arith.Place.weight`, `sum_weight_comap`, `sum_weight_base` (`Transcendence/Arith/Place/Defs.lean:175–186`, `Arith/Place/Product.lean:243–259`) | LANA packet weights are moduli-field weights, tensor factors are selected torsion-field completions and the q-pilot uses weights on \(F\). ATG uses all places of the chosen coefficient field. Compatibility for the particular section and product aggregation needs a bridge (B06). |
| `vcIAt`, `leastHull`, `hullOf` (`Wall/Ind3.lean:80–104`, `WallEquiv/Gap.lean:84–89`, `Wall/Rss.lean:328–329`) | Integral maps, direct sums and local value (Def. 1.1, 1.2, ATG p. 2); `FlexPrice.mono_kernel`, `IsBlock`, `Price.direct` (`ERH/Price/Defs.lean:29–61`) | Identify the actual admissible operations and integral hull construction, and prove preservation of the hull measurement or an inequality in the needed direction. General linear spans and unrestricted groups need their own justification (B04, B05). |
| `leastHull_tensorLogShell_eq`, `componentVol_leastHull_tensorLogShell_eq`, `hullPacket_finite` (`WallEquiv/VcI.lean:529–536, 603–613, 806–815`) | Matrix Smith formula and Cor. 2.2 (ATG pp. 1, 3, 14); local price and exact direct-sum laws (`ERH/Price/Defs.lean:37–61`) | Exact finite hull formula in terms of local log-shell radii applies with the valid-factor hypotheses. Establish an ATG representation of the maximum-radius data and its sign relative to a normalized matrix loss or index (B03, B05). |
| `sum_prod_tuple_mul_sum`, `hullPacket_finite` and `finite_support_hullPacket` (`Concrete/Invariants.lean:79–86`; `WallEquiv/VcI.lean:752–757, 806–815`) | `ProductFormulaAt.query`, `Place.sum_weight_base` (`ERH/Price/Sampling.lean:27–43`; `Transcendence/Arith/Place/Product.lean:257–259`) | LANA has an exact finite-support weighted packet sum. ATG gives a finite-place bound or a convergent expectation inequality with its own weights. Match the aggregation explicitly (B06). The specialized candidate `FiniteHullReduction.lean` is uncompiled. |
| `IsTamePrime`, `hullPacket_tame` (`WallEquiv/VcI.lean:819–820, 844–853`) | Same matrix and finite-place interfaces | The radius simplification to \(1-1/e\) needs odd \(p\) and \(e\le p-2\) at each torsion-field place above \(p\). Keep the exact general radius formula at all other primes (B05). |
| `componentVol_archLogShell_le_leastHull_le` and global infinite term (`WallEquiv/VcI.lean:653–667, 741–744`) | Frobenius height \(h_\infty\) (ATG p. 3); `Price.archEu`, `Price.arch` (`ERH/Price/ProductFormula.lean:50–56`) | LANA uses normalized Haar volume of a hull of a tensor ball. ATG uses weighted logarithms of entrywise Frobenius norms in the chosen coordinate bases. Prove equality or a sufficient bound in the requested direction, including the constant and average (B05, B06, B07). |
| `logVol_hull_vcI_eq`, `ssIneq_iff_packets` (`WallEquiv/VcI.lean:741–744, 889–892`) | Thm. 1.3 and `ColdPrice.exists_pf` (`ERH/Price/Global.lean:20–23`) | The exact LANA target is the procession average of hull packets. ATG supplies height bounds for local losses, subject to global integrality, nonvanishing and quantifier requirements. Compare the full quantities and their margins (B01, B05–B08). |
| `gap_eq`, `ss_iff_le_rhs_sub_gap`, `logVol_hull_vcI_sub_eq` (`WallEquiv/Gap.lean:531–534, 961–970`; `WallEquiv/VcI.lean:762–779`) | ATG correspondence open; local restriction and direct-sum laws are candidates. | Keep the Ind2 gap and hull expansion separate from the hull volume. A calculation of one gap alone does not establish the inequality (B04, B05). |
| `lana91_iff_ss`, `wallOn_iff_ss_of_volCompat`, `variant_of_ss`, `exists_wall_iff` (`WallEquiv/Basic.lean:111–113, 168–169`; `Wall/MultiContainer.lean:407–412`; `Wall/Checks.lean:173–180`) | The transferred statement about \(A(\Phi D),B(\Phi D)\) is still to be formulated | Any proof or refutation of the target is transferred using the fixed model, shift and volume-compatibility assumptions. A broader model or an independent ATG proposition requires separate justification (B08). |

### Lean reuse and remaining formalization

| Classification | Declaration or dependency | Present status |
| --- | --- | --- |
| Existing LANA definitions with exact proposition and proof interfaces | `Iut.Wall.SSIneq`, `Iut.WallEquiv.lana91_iff_ss`, `Iut.WallEquiv.ssIneq_iff_packets`, `logVol_hull_vcI_eq`, `hullPacket_finite`, `finite_support_hullPacket`, `sum_prod_tuple_mul_sum`, `sFactor_eq`, local Haar scaling and archimedean bound | Source types and proof scripts inspected and ready as reuse candidates. Independent compilation and transitive axioms unchecked. |
| Existing ATG arithmetic definitions | `Tensor.Layout`, `FlexPrice`, `Price`, `ColdPrice`, `ColdPrice.Sample`, `soft`, `Tensor.Flat.width`, `FinPlace.abv`, `Place.weight`, `Price.archEu`, `Price.arch` | Source-level types verified. Matching natural logs and normalized place weights have been identified. The representation and normalization bridges to LANA are open. |
| Existing ATG proof of finite-set height comparison | `ColdPrice.exists_pf`, `Price.localProductFormula`, `ColdPrice.ProductFormulaAt.query` (`ERH/Price/Global.lean:13–23`, `ProductFormula.lean:74–84`, `Sampling.lean:27–43`) | Source contains proofs of the finite-set result with universal cold price. Samples may depend on the particular tensor, finite set of places and scale. Use this theorem directly where that quantifier order is sufficient. Imported assumptions and compilation are unchecked. |
| Existing ATG structural lemmas | `Price.val_wire`, `Price.direct`, `FlexPrice.val_delta`, `FlexPrice.val_smul`, `Tensor.Flat.Cap.width_pair`, `Tensor.Flat.width_image_smul`, `scaleBot_soft`, `Price.continuous_real_map`, `Arith.Place.sum_weight_comap`, `sum_weight_base` | Source-located proof components for the matrix evaluation, rescaling, and weighting. The specific assembled matrix inequality and first-order limit remain to be checked or proved. |
| Separate paper-level ATG result | Thm. 1.3, simultaneous Borel laws, support domination and expectation over primes (ATG pp. 3, 10–11); Cor. 2.2 (p. 14); Adelic Thm. A.1(3) (p. 6) | Full paper theorems are not covered by the corresponding Lean documentation (`lean/docs/385.md`, `382.md`). Their independently verified Lean proofs have not been located. Formalize the needed versions or identify explicit external hypotheses if necessary. |
| Unproved LANA auxiliary statements | `ShellExcessAdditive`, `PacketIndexFormulaGalois` (`WallEquiv/VcI.lean:631–646`); the exact infinite-place calculation in `VcI.md:148–178` | Source explicitly labels the first two as propositions pending proof and the infinity formula as a paper calculation. They may be left unused when the proved exact finite hull formula or the established infinite bound suffices. Any later use requires proof or an explicit assumption. |
| New specialization already drafted | `hullPacket_finite_weighted_radius`, `hullPacket_finite_average`, `hullPacket_finite_average_on` in `proofs/lean/FiniteHullReduction.lean` | Reuses the existing product-weight and arithmetic lemmas. Candidate proofs are not yet compiled. |

The necessary formalizations for the next stages are registered under the protocol's existing B01–B08 identifiers in the crosswalk. The eventual S02 obligation register will fix their statements and hypotheses after the translation has been defined. A proof under optional assumptions, such as tameness or global integrality of the chosen tensor, must retain those assumptions and record the resulting narrower domain explicitly.

The proof dependencies of the selected source declarations remain unchecked, including transitive imported axioms, `#print axioms` output and any differences in mathematical conventions within imported mathlib. The inspected LANA source files for the selected declarations contain no explicit `sorry`, `admit`, or `axiom` declarations. The selected ATG `Price` directory likewise had no matches in step 4. This limited source check supplies no transitive proof audit. The toolchain pins differ (LANA v4.32.0 and OpenAI Math v4.34.1), so the pinned compatible Lean and mathlib environment must be designed and checked in S02. S01 requires no new Lean definitions or theorem proofs beyond recording the existing formal target and reusing its exact declarations.
