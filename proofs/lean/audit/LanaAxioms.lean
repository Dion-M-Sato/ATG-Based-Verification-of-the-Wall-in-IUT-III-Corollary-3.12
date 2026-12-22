/- Run in the pinned LANA Lean 4.32.0 environment with FiniteHullReduction on LEAN_PATH. -/
import Iut.WallEquiv.Basic
import Iut.WallEquiv.VcI
import Iut.WallEquiv.Gap
import Iut.Concrete.LocalEstimate
import Iut.Implication.Theorem110
import FiniteHullReduction

#print axioms Iut.WallEquiv.lana91_iff_ss
#print axioms Iut.WallEquiv.lana91_iff_wall
#print axioms Iut.WallEquiv.wall_theaterAlg_iff_ss
#print axioms Iut.WallEquiv.exists91_iff_ss
#print axioms Iut.WallEquiv.wall_iff_ss_of_thetaShift
#print axioms Iut.WallEquiv.variant_of_ss
#print axioms Iut.WallEquiv.variant_iff
#print axioms Iut.Wall.wall_idAlg_iff
#print axioms Iut.Wall.MultiContainer.wallOn_iff_ss_of_volCompat
#print axioms Iut.Wall.MultiContainer.wallOn_iff_of_thetaShift
#print axioms Iut.Wall.MultiContainer.wall3_iff_of_thetaShift
#print axioms Iut.Wall.EtaAlg.etaAnab_eq_etaQ_iff
#print axioms Iut.Wall.exists_ind3_logVol_iff
#print axioms Iut.Wall.ssIneq_of_noHull
#print axioms Iut.Wall.logVol_vcI_le_logVol_hullOf
#print axioms Iut.Wall.exists_wall_iff
#print axioms Iut.Wall.variant_of_wall
#print axioms Iut.WallEquiv.ssIneq_iff_packets
#print axioms Iut.WallEquiv.logVol_hull_vcI_eq
#print axioms Iut.WallEquiv.finite_support_hullPacket
#print axioms Iut.WallEquiv.hullPacket_finite
#print axioms Iut.WallEquiv.hullPacket_tame
#print axioms Iut.LocalConstruct.leastHull_tensorLogShell_eq
#print axioms Iut.LocalConstruct.componentVol_leastHull_tensorLogShell_eq
#print axioms Iut.LocalConstruct.componentVol_archLogShell_le_leastHull_le
#print axioms Iut.LocalConstruct.componentVol_arch_scale
#print axioms Iut.LocalConstruct.componentVol_prime_preimage'
#print axioms Iut.LocalConstruct.finrank_tensor_eq_card
#print axioms Iut.LocalTheory.weight_sum_one
#print axioms Iut.LocalTheory.sum_tupleWeight
#print axioms Iut.WallEquiv.gap_nonneg
#print axioms Iut.WallEquiv.gap_eq
#print axioms Iut.WallEquiv.gap_eq_rhs_add
#print axioms Iut.WallEquiv.ss_iff_le_rhs_sub_gap
#print axioms Iut.WallEquiv.logVol_hull_vcI_sub_eq
#print axioms Iut.sum_prod_tuple_mul_sum
#print axioms Iut.sum_affine_quadratic
#print axioms Iut.LocalTheory.card_labelType
#print axioms Iut.Wall.sFactor_eq
#print axioms Iut.InitialThetaData.one_lt_wallS
#print axioms Iut.Wall.absLogQ_pos
#print axioms Iut.InitialThetaData.qOrder_pos

#print axioms Iut.WallEquiv.xi_iff_ss_model
#print axioms Iut.WallEquiv.xi_iff_ss_lgp_model
#print axioms Iut.WallEquiv.classicalABC_of_ss
#print axioms Iut.LocalConstruct.orderVol_nonpos
#print axioms Iut.LocalConstruct.componentVol_tensorLogShell_eq
#print axioms Iut.LocalConstruct.componentVol_tensorLogShell_eq_tame
#print axioms Iut.LocalConstruct.componentVol_leastHull_tensorLogShell_eq_tame
#print axioms Iut.LocalConstruct.exists_isGreatest_logShellRadius
#print axioms Iut.WallEquiv.packetVol_hull_vcI
#print axioms Iut.WallEquiv.finite_support_vcIPacket
#print axioms Iut.LocalTheory.shellDefect_nonneg
#print axioms Iut.LocalTheory.archDefect_nonneg
#print axioms Iut.WallEquiv.gapNoHull_eq_gap_add
#print axioms Iut.WallEquiv.ind2Term_nonneg
#print axioms Iut.WallEquiv.ind2Term_eq_zero
#print axioms Iut.WallEquiv.ssIneqNoHull_iff_packets
#print axioms Iut.WallEquiv.hullPacket_finite_weighted_radius
#print axioms Iut.WallEquiv.hullPacket_finite_average
#print axioms Iut.WallEquiv.hullPacket_finite_average_on
