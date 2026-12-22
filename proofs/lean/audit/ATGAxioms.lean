/- Run in the pinned ATG Lean 4.34.1 environment. -/
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Global
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Sampling
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Sum
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Scale
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Movement
import OAI.NumberTheory.Transcendence.Arith.Place.Product
import OAI.NumberTheory.Transcendence.Tensor.Flat.Geometry

open OAI.NumberTheory.ExtendedRiemannHypothesis
open OAI.NumberTheory.Transcendence

#print axioms ColdPrice.exists_pf
#print axioms Price.localProductFormula
#print axioms ColdPrice.ProductFormulaAt.query
#print axioms ColdPrice.ProductFormulaAt.sample_nonempty
#print axioms Price.val_wire
#print axioms Price.direct
#print axioms FlexPrice.val_delta
#print axioms FlexPrice.val_smul
#print axioms Tensor.Flat.Cap.width_pair
#print axioms Tensor.Flat.width_image_smul
#print axioms scaleBot_soft
#print axioms Price.continuous_real_map
#print axioms Arith.Place.sum_weight_comap
#print axioms Arith.Place.sum_weight_base
