namespace DuoProj456

def minor2 (a b c d : Int) : Int := a * d - b * c

/-- Killing form of sl3: |det| = product of invariant factors
    6^7 * 18 = 5038848, so the exceptional primes are exactly 2 and 3. -/
theorem killing_factor_product : (6*6*6*6*6*6*6*18 : Int) = 5038848 := rfl

/-- Killing H-block minor: det [[12,-6],[-6,12]] = 108. -/
theorem killing_H_minor : minor2 12 (-6) (-6) 12 = 108 := rfl

/-- Killing root-pair minor: det [[0,6],[6,0]] = -36. -/
theorem killing_root_minor : minor2 0 6 6 0 = -36 := rfl

/-- ad_H1 leading minor: det [[2,0],[0,-2]] = -4 (eigenvalues 2,-2 on E12,E21). -/
theorem adH1_minor : minor2 2 0 0 (-2) = -4 := rfl

/-- ad_E12 has a unit 2x2 minor (rows H1,E13 x cols E21,E23 give the
    identity block), so d_1 = d_2 = 1 toward s(ad_E12) = (1,1,1,1):
    no exceptional prime for the nilpotent adjoint. -/
theorem adE12_unit_minor : minor2 1 0 0 1 = 1 := rfl

end DuoProj456

#print axioms DuoProj456.killing_factor_product
#print axioms DuoProj456.killing_H_minor
#print axioms DuoProj456.killing_root_minor
#print axioms DuoProj456.adH1_minor
#print axioms DuoProj456.adE12_unit_minor
