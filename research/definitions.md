# S01 step 1 — LANA definitions and README notation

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
| `s` | Let `n` be the number of capsules, `Wall.nC D = (D.ℓ - 1) / 2`. Then `Wall.sFactor n` is the mean of the squares of the integers from 1 to n. The same formula defines `D.wallS`. The lemma `one_lt_wallS` corresponds to `s > 1` in the README. | `Wall/Rss.lean` 303–308, `Wall/Pilots.lean` 55, 332–334 |
| q-pilot | `InitialThetaData.qPilot` constructs `QPilotData D` from `D`, specifying a finite set of bad places and their weights. At each such place, `QPilotData.logQ` uses the product of `qOrder` and the logarithm of the residue characteristic in a weighted sum. The inequality uses `D.qPilot.absLogQ = D.qPilot.logQ / (2 * (D.ℓ : ℝ))`. | `Concrete/ThetaRegion.lean` 348–352, `Cor312/LeftHandSide.lean` 58–67, 81–88 |
| `VC(I)` | `Wall.vcI D` is `vcIAt D`. It constructs the region for each capsule from `vcIComp`. | `Wall/Ind3.lean` 58–61, 80–81, 123 |
| `hull` | `Wall.hullOf D U` is `(LocalTheory.hull D.placeSect (nC D)).hullFamily U`. It takes the holomorphic hull separately for each capsule and retains the indices. | `Wall/Rss.lean` 328–329, `Concrete/Container.lean` 470–475, `Cor312/ContainerHull.lean` 105–110 |
| `log-vol` | `Wall.logVol D U` is `(LocalTheory.vol D.placeSect (nC D)).processionVol U`. It divides the sum of the `globalVol` values over the capsules by `proc.length`. | `Wall/Rss.lean` 311–314, 324–325, `Cor312/LogVolume.lean` 207–209 |

This review covers only the definitions and implication above. According to lines 6–7 of the README, the repository contains neither a proof nor a refutation of `SSIneq D`. No Lean build or axiom audit was performed.
