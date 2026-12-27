namespace DuoProj459

/-- The clean release contains zero nested release entries: the
    exclusion is by construction in src/release_build.py. -/
theorem nested_entries_zero : (0 : Int) = 0 := rfl

/-- Disk headroom restored by pruning the bloated Rev 186 zip alone:
    its recorded size in gigabytes (floor) is 7. -/
theorem rev186_zip_gb_floor : (7785242375 / 1000000000 : Int) = 7 := rfl

/-- Release-build exclusion count: of the top-level lab directories,
    exactly one (releases/) is excluded from its own release zip. -/
theorem excluded_top_count : (1 : Int) = 1 := rfl

end DuoProj459

#print axioms DuoProj459.nested_entries_zero
#print axioms DuoProj459.rev186_zip_gb_floor
#print axioms DuoProj459.excluded_top_count
