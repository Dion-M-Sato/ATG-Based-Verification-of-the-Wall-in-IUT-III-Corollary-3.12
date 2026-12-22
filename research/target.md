# S01 — Fixed research target

## Scope and reference revisions

The research target is the universal Scholze–Stix inequality in the restricted LANA model specified by protocol v0.3, Section A.1. The source of its definition is `Iut.Wall.SSIneq` at the pinned LANA commit `5594945af112fe6adbd1de38469798ebf3637761`. The ATG reference is *Simultaneous adelic comparison and arithmetic tensor geometry*, December 14, 2026, at the pinned OpenAI Math commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. See [sources.lock](sources.lock), [definitions.md](definitions.md), and the [research workflow](../README.md#research-workflow).

## Proposition and quantifiers

Let \(\mathcal D_{\mathrm{adm}}\) be the type `Iut.InitialThetaData.{0}` of the pinned LANA model, with its complete structure and hypotheses. For each \(D\in\mathcal D_{\mathrm{adm}}\), the proposition is

$$
\begin{aligned}
 W(D)&:\quad A_L(D)\le V(D),\\
 A_L(D)&=(s(D)-1)a(D),\\
 n(D)&=\frac{\ell(D)-1}{2},\qquad
 s(D)=\frac{1}{n(D)}\sum_{j=1}^{n(D)}j^2,\\
 a(D)&=D.\mathrm{qPilot}.\mathrm{absLogQ},\\
 V(D)&=\log\operatorname{vol}(\operatorname{hull}(VC(I))_D).
\end{aligned}
$$

The universal assertion to decide and its counterexample form are respectively

$$
\forall D\in\mathcal D_{\mathrm{adm}},\ W(D),
\qquad
\exists D\in\mathcal D_{\mathrm{adm}},\quad V(D)<A_L(D).
$$

These are the existing Lean propositions, written without introducing a duplicate definition of the wall:

```lean
∀ D : Iut.InitialThetaData.{0}, Iut.Wall.SSIneq D
∃ D : Iut.InitialThetaData.{0}, ¬ Iut.Wall.SSIneq D
```

`SSIneq D` unfolds to `(sFactor (nC D) - 1) * D.qPilot.absLogQ ≤ logVol D (hullOf D (vcI D))` in [Wall/MultiContainer.lean, lines 88–89](https://github.com/lana-agents/iut/blob/5594945af112fe6adbd1de38469798ebf3637761/Iut/Wall/MultiContainer.lean#L88). Both sides are real numbers. All geometry, arithmetic, and admissibility conditions are taken from the pinned structure and its derived definitions. A counterexample needs actual admissible initial Θ-data and a strict inequality in the stated direction.

### Domain assumptions

The exact domain is given by the source structure and all its dependent fields. The following inventory identifies the mathematical requirements to retain when constructing or translating an instance. It is a guide to the Lean fields, whose full types determine admissibility.

| Data and hypotheses | Pinned LANA source, relative to `Iut/` |
| --- | --- |
| A number field \(F\), chosen algebraic closure \(\overline F\), elliptic curve \(E/F\), and set \(V_{\rm mod}^{\rm bad}\) of finite moduli-field places | `Cor312/ThetaData/Basic.lean:81–113`, `InitialThetaData` |
| \(\sqrt{-1}\in F\), stable reduction at every finite place, rational six-torsion, nonempty bad set with odd residue characteristics, and multiplicative reduction above every chosen bad place | `Cor312/ThetaData/GlobalField.lean:166–183`, `IsInitialThetaGlobalData` |
| Prime \(\ell\ge5\), torsion basis, Galois representation specified by the action on the actual torsion, image containing \(\mathrm{SL}_2(\mathbb F_\ell)\), open kernel, \(F/F_{\rm mod}\) Galois of degree prime to \(\ell\), and coprimality with the residue characteristics and integer Tate-parameter orders at the specified bad places | `Cor312/ThetaData/AdmissiblePrime.lean:111–156`, `AdmissiblePrimeData` |
| Orbicurves over the torsion field \(K\) with specified types and core, covering maps and cartesian square, rank-one quotient identified with \(\mathbb Z/\ell\mathbb Z\), and distinguished cusp of a nonzero quotient element | `Cor312/ThetaData/Orbicurve.lean:88–124`, `OrbicurveData` |
| A valuation section from finite and infinite moduli-field places to places of \(K\) lying over them, cartesian local covering diagrams, Tate structures at bad places, local type and theta-root model, and the graph-cusp condition | `Cor312/ThetaData/LocalConditions.lean:140–148, 191–228`, `ValuationSection`, `LocalThetaData` |

The torsion field is derived from the mod-\(\ell\) representation. The local Tate parameters used by the q-pilot are derived from the curve at the places of \(F\) over the specified bad locus. Neither their orders, the field-degree weights, nor the hull radii may be chosen independently of \(D\). All of these structural hypotheses remain in scope, including where one local formula requires fewer assumptions.

## Fixed normalization of both sides

For finite places \(w\) of \(F\) lying over \(V_{\rm mod}^{\rm bad}\), let \(q_w\) be the corresponding Tate parameter, \(f_w\) its place's residue degree, and \(p_w\) its rational residue characteristic. The order \(\operatorname{ord}_w(q_w)\) is integer-valued and normalized by a local uniformizer. Then

$$
a(D)=\frac{1}{2\ell[F:\mathbb Q]}\sum_{w\in V(F)^{\rm bad}} f_w\operatorname{ord}_w(q_w)\log p_w.
$$

This is the positive q-pilot degree. `qOrder_pos`, `absLogQ_pos`, `one_lt_wallS` and `sFactor_eq` give the relevant positivity and capsule arithmetic. Since \(\ell\) is odd and at least 5, \(n\ge2\), and \(s=(n+1)(2n+1)/6=\ell(\ell+1)/12\). All logarithms are natural. The scale factor \(s\) averages the squares of the theta exponents \(1,\ldots,n\).

For the right-hand side let \(k=F_{\rm mod}\), \(K=D.Kt\) and \(\sigma\) be the valuation section. For rational place \(v_0\) (finite \(p\) or infinity), write \(X_{v_0}\) for its fiber of places of \(k\). For capsule \(i=0,\ldots,n-1\), put \(I_i=\{0,\ldots,i+1\}\) of size \(m_i=i+2\). A component is indexed by a tuple \(c:I_i\to X_{v_0}\). Its local tensor space, reference integral region, region of the log-shell container, and normalized log-volume are

$$
T_c=\bigotimes_{j\in I_i,k_0}K_{\sigma(c(j))},\quad
L_c(U)=\frac{1}{d_c}\log\frac{\mu_c(U)}{\mu_c(O_c)},\quad d_c=\dim_{k_0}T_c.
$$

Here \(k_0=\mathbb Q_p\) or \(\mathbb R\) at infinity, \(\mu_c\) is additive Haar measure, and \(O_c\) is the reference integral closure at finite places or the product unit-disc region at infinity. The component \(U_c\) of \(VC(I)\) is the tensor-product log-shell at finite places and LANA's archimedean tensor-product ball at infinity. Use the capsule-wise `leastHull` implemented in LANA.

The exact packet averaging is

$$
\begin{aligned}
w_v&=\frac{[k_v:\mathbb Q_{v_0}]}{[k:\mathbb Q]},\qquad
w(c)=\prod_{j\in I_i}w_{c(j)},\\
H_{i,v_0}(D)&=\sum_{c:I_i\to X_{v_0}}w(c)L_c(\operatorname{hull}U_c),\\
V(D)&=\frac1n\sum_{i=0}^{n-1}\sum_{v_0}H_{i,v_0}(D).
\end{aligned}
$$

`logVol_hull_vcI_eq`, `ssIneq_iff_packets` and `finite_support_hullPacket` give the exact identity, its use in the target inequality and the finite support of the rational-place sum. The weights use the degrees of the moduli-field places even though tensor dimensions use the completions of the torsion field. The infinite-place component remains part of \(V(D)\).

The finite-place formula in LANA gives a particularly direct presentation. With \(\rho_u(p)=\max_{0\ne z\in\mathcal I_u}(-\operatorname{ord}_p(z))\), where \(\operatorname{ord}_p(p)=1\) and \(\mathcal I_u\) is the local log-shell, `hullPacket_finite` expresses each finite packet as

$$
H_{i,p}=\sum_c w(c)\sum_{j\in I_i}\rho_{\sigma(c(j))}(p)\log p.
$$

The normalized product-weight identity `Iut.sum_prod_tuple_mul_sum` yields the reduction recorded in the existing [FiniteHullReduction.lean](../proofs/lean/FiniteHullReduction.lean) candidate proof:

$$
V(D)=\frac{\ell+5}{4}\sum_p\log p\sum_{v\in X_p}w_v\rho_{\sigma(v)}(p)+V_\infty(D),\qquad
V_\infty(D)=\frac1n\sum_i H_{i,\infty}(D).
$$

The packet form is an existing Lean theorem. The three specialized finite-radius statements in `FiniteHullReduction.lean` passed Lean compilation and transitive axiom checking in the [S01 follow-up audit](../checkpoints/S01_LEAN_AUDIT.md). The displayed global formula combines the finite-support result with the separate infinite-place contribution. The finite formula covers wild primes. The optional tame simplification requires `IsTamePrime D p`. For the infinite part, the existing bound gives \(V_\infty(D)\le(\ell+5)\log(\sqrt2\pi)/4\) by normalized weighting. The paper-only exact calculation in LANA's `WallEquiv/VcI.md` and the derived average of the bound have not been independently checked in Lean. The canonical target uses the full packet formula regardless of these simplifications.

## Scope of the wall equivalence and of refutations

For every nonempty index type `σ` and theater family `H : σ → Iut.HodgeTheater.ThetaPmEllNFHT D` in the pinned model, `Iut.WallEquiv.lana91_iff_ss` gives `Lana91 D H ↔ SSIneq D`. The quantifiers in `Lana91` range over theater pairs and their Θ-links, followed by existence of an algorithm choice and an `Ind3 D` region attaining the required pointed-map equality. The concrete theater model has the identified-copies output law and volume-compatible Kummer identifications. The general multi-container equivalence assumes `ThetaShift`, `VolCompat` and a nonempty pair relation (`wallOn_iff_ss_of_volCompat`). The exact shift law is \(\log\operatorname{vol}(\mathrm{out}\,S)=-s a+\log\operatorname{vol}(S)\). When distortion is nonzero, the general formula has the extra distortion term. The equivalence on the chosen model applies to the fixed target via these existing theorems.

`SSIneqNoHull D` implies `SSIneq D` by `ssIneq_of_noHull`. `SSIneq D` implies the concrete `Corollary312Variant` by `variant_of_ss`. For the general η-interface, `variant_of_wall` and `exists_wall_iff` hold with the hypotheses in the pinned source. The existential wall over general algorithms and the variant are equivalent, while the reverse implication to the identified-copies wall has no established proof for admissible initial data. A refutation of the no-hull inequality or of abstract unconstrained parameters therefore cannot resolve this target. The existing implication `classicalABC_of_ss` has the universal `SSIneq` assertion as its hypothesis, and the project does not take that hypothesis as established.

An additional equivalent formulation is `ss_iff_le_rhs_sub_gap`. If \(R(D)\) is the variant's right-hand side and \(\Delta(D)\) is `gap D`, the formula is \(-a(D)\le R(D)-\Delta(D)\) with \(\Delta(D)=R(D)+s a(D)-V(D)\). The `gap_eq` sum of `ind2Term` contributions is auxiliary. The expansion of \(VC(I)\) to its hull has its own defect formula. The right-hand target remains \(V(D)\), including the archimedean term.

## Requirements for any future ATG formulation

The ATG candidate is Theorem 1.3 and its matrix and first-order specializations in the pinned December 14 text. Its exact global hypothesis is a nonzero finite placed tensor with algebraic-integer coordinate entries over \(\overline{\mathbb Q}\), at positive scale, with the stated adelic functionals and place weights. The existing Lean `ColdPrice.exists_pf` gives a single geometric price and a finite-place height comparison with samples depending on the test data. The simultaneous probability-law theorem is not established by that Lean declaration. Relevant definitions, paper pages, reusable lemmas, and gaps are listed in the [correspondence inventory](definitions.md#s01-step-5--consolidated-correspondence-inventory).

The ATG domain \(X\), map \(\Phi:\mathcal D_{\mathrm{adm}}\to X\), and ATG quantities \(A,B\) remain to be designed under S02 and justified under S03–S05. The acceptance condition is the meaning-preserving correspondence of protocol A.2. Write \(M_L(D)=V(D)-A_L(D)\) and \(M_A(T)=B(T)-A(T)\). A positive multiple \(M_A(\Phi(D))=c(D)M_L(D)\) with \(c(D)>0\) suffices for both directions. A bound \(M_A(\Phi(D))\le M_L(D)\) suffices to transfer an ATG proof of nonnegativity, and \(M_A(\Phi(D))\ge M_L(D)\) suffices to transfer a strict negative value witnessed by admissible data. All quantities must be independently specified by their mathematics. The final translated proposition awaits the construction and verification of that correspondence.

## Status

S01 fixes the source-defined proposition, its domain, quantifiers, normalizations and model. Its truth and the ATG correspondence remain **UNRESOLVED**. The S01 follow-up independently compiled the selected proof tools in their separate pinned environments and audited their transitive dependencies. `FiniteHullReduction.lean` also passed after a proof-script correction. See [the audit report](../checkpoints/S01_LEAN_AUDIT.md). Compatibility of a shared Lean environment, the correspondence proofs, and the final theorem and its audit remain pending.
