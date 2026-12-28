record_id: radio-diagram-eai-handbook-analog-computation-1967-p116-1
record_kind: diagram
volume_id: eai-handbook-analog-computation-1967
book_title: EAI Handbook of Analog Computation
page: 116
printed_page: null
figure_label: Figure 12
caption_text: Figure 12 shows another method of programming  the problem, with a net saving of one amplifier.  The scaling table for this circuit  will therefore contain fewer entries -- there i's no need to estimate a maximum value  for X, since it does not appear as an amplifier output.  The scale factors for x
caption_source: native
caption_confidence: null
surrounding_text: The Multiple-Input Integrator The circuit diagram given in Figure 12 shows another method of programming the problem, with a net saving of one amplifier. The scaling table for this circuit will therefore contain fewer entries -- there i's no need to estimate a maximum value for X, since it does not appear as an amplifier output. The scale factors for x and x are, of course, the same as before. Taking the unsealed equation: x = - 1 (bx + ex) a we substitute computer variables to obtain: 10 dd [x/lOJ = -1 (lOb [x/10J + 5c [x/5J) t a. (46) (47) Note the form of the left-hand side. The equation must be put in the right form for an integrator, so that the left-hand side must be the rate of change of the output. Solving for this rate of change, we obtain: ~t [x/lOJ = - [ (;) [x/lOJ +(~a) [xis]} (48) Since the factors in parenthesis are greater than unity, we must use gains of 10, which gives the scaled equation: ~.t [x/lOJ = - [ 10 (l~a)[x/lOJ + 10(2~a)[x/5J} which leads to the circuit diagram in Figure 34. +1 b 100 c 20a Figure 34 (49) Note that the second integrator produces [-x/5J rather than [+x/5J; hence + Reference is used as input to the I.C. pot. 7. Time Scaling The scaling process described in the previous sections is called magnitude scaling or voltage scaling; its purpose is to assure that all amplifier outputs cover the appropriate range (from a to 1 unit in magnitude). It is equally important to assure that the rate of change of the computer variables is consistent wit
text_source: native
chassis_or_model: null
circuit_family: unclassified
principle_tags: []
image_file: .mm-work/images/0c8325a1e707695e35731bf3c253023089ccc0f054aadd1d7aa489d49bcad7f4.png
image_sha256: 0c8325a1e707695e35731bf3c253023089ccc0f054aadd1d7aa489d49bcad7f4
image_kind: page-render
machine_read_fields: [caption_text, surrounding_text, figure_label]
human_verifiable_fields: [caption_text, surrounding_text]
provenance: supplied_by: Hugh (Internet Archive intake, Dec 2026); source_file: EAI_Handbook_of_Analog_Computation_1967.pdf; extraction: PyMuPDF+tesseract, node: prod3, date: 2026-12-28; github: excluded

# Diagram context — EAI Handbook of Analog Computation, p. 116

Figure 12 shows another method of programming  the problem, with a net saving of one amplifier.  The scaling table for this circuit  will therefore contain fewer entries -- there i's no need to estimate a maximum value  for X, since it does not appear as an amplifier output.  The scale factors for x

The Multiple-Input Integrator The circuit diagram given in Figure 12 shows another method of programming the problem, with a net saving of one amplifier. The scaling table for this circuit will therefore contain fewer entries -- there i's no need to estimate a maximum value for X, since it does not appear as an amplifier output. The scale factors for x and x are, of course, the same as before. Taking the unsealed equation: x = - 1 (bx + ex) a we substitute computer variables to obtain: 10 dd [x/lOJ = -1 (lOb [x/10J + 5c [x/5J) t a. (46) (47) Note the form of the left-hand side. The equation must be put in the right form for an integrator, so that the left-hand side must be the rate of change of the output. Solving for this rate of change, we obtain: ~t [x/lOJ = - [ (;) [x/lOJ +(~a) [xis]} (48) Since the factors in parenthesis are greater than unity, we must use gains of 10, which gives the scaled equation: ~.t [x/lOJ = - [ 10 (l~a)[x/lOJ + 10(2~a)[x/5J} which leads to the circuit diagram in Figure 34. +1 b 100 c 20a Figure 34 (49) Note that the second integrator produces [-x/5J rather than [+x/5J; hence + Reference is used as input to the I.C. pot. 7. Time Scaling The scaling process described in the previous sections is called magnitude scaling or voltage scaling; its purpose is to assure that all amplifier outputs cover the appropriate range (from a to 1 unit in magnitude). It is equally important to assure that the rate of change of the computer variables is consistent wit
