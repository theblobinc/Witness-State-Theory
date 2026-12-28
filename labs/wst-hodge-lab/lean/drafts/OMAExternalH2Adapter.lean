import OMAExternalR2Adapter
import H2Compat
namespace WST.Hodge.ExternalOMAAdapter
theorem conditional_H1_H3
    (h1 : OMA.R_wp_hodge_conjecture_R2.H1)
    (h3 : OMA.R_wp_hodge_conjecture_R2.H3) :
    type_of% @OMA.S_wp_hodge_conjecture.main :=
  conditional_oma_target h1 OMA.solution h3
#print axioms OMA.solution
#print axioms conditional_H1_H3
end WST.Hodge.ExternalOMAAdapter
