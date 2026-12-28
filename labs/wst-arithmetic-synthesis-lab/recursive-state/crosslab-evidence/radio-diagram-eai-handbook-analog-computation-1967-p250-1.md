record_id: radio-diagram-eai-handbook-analog-computation-1967-p250-1
record_kind: diagram
volume_id: eai-handbook-analog-computation-1967
book_title: EAI Handbook of Analog Computation
page: 250
printed_page: null
figure_label: Figure 111-9
caption_text: Figure 111-9, in which the mass m appears on a single pot, is to be preferred  to the circuit in Figure 111-4, in which two pots must be re-set to change the  mass.  In some cases, where it appears that the parameter cannot be isolated on one  pot, ganged potentiometers may be used (potentiometers m
caption_source: native
caption_confidence: null
surrounding_text: C. Programming Considerations. Programming a problem for repetitive operation differs very little from programming for ordinary "slow" or "real time" operation. In fact, the same problem can be run both ways, with the operator changing from "slow" operation to repetitive operation and back again at the touch of a button. The time-scale change brought about by changing capacitors is a purely me- chanical change and is done automatically when the computer is put into repe- titive operation. The programmer should choose his time-scale factor for the problem in the usual manner, by examining integrator gains and dividing them all by the proper factor, so that all pot-settings are reasonable and the solution takes a "reasonable" amount of time, say 20 to 100 seconds, without repetitive op- eration. The automatic speedup for rep-op in no way affects this part of the programming. There are, however, two things that the programmer should keep in mind: 1) If a problem is to run in repetitive operation, mechanical computing components, such as servo multipliers, servo resolvers, and relay comparators can not be used since they are too slow. The program should use only electronic computing components such as quarter- square multipliers, electronic resolvers and solid-state switches which can function either in repetitive operation or in "slow" time. (Exception: certain problems can be run in repetitive operation with relay comparators. If the comparator throws only once or twice per OPE
text_source: native
chassis_or_model: null
circuit_family: unclassified
principle_tags: []
image_file: .mm-work/images/3b74390adf7f5f9b90289b8ab259b3fa36eda4de2f97666f08bbb54e5881c4e3.png
image_sha256: 3b74390adf7f5f9b90289b8ab259b3fa36eda4de2f97666f08bbb54e5881c4e3
image_kind: page-render
machine_read_fields: [caption_text, surrounding_text, figure_label]
human_verifiable_fields: [caption_text, surrounding_text]
provenance: supplied_by: Hugh (Internet Archive intake, Dec 2026); source_file: EAI_Handbook_of_Analog_Computation_1967.pdf; extraction: PyMuPDF+tesseract, node: prod3, date: 2026-12-28; github: excluded

# Diagram context — EAI Handbook of Analog Computation, p. 250

Figure 111-9, in which the mass m appears on a single pot, is to be preferred  to the circuit in Figure 111-4, in which two pots must be re-set to change the  mass.  In some cases, where it appears that the parameter cannot be isolated on one  pot, ganged potentiometers may be used (potentiometers m

C. Programming Considerations. Programming a problem for repetitive operation differs very little from programming for ordinary "slow" or "real time" operation. In fact, the same problem can be run both ways, with the operator changing from "slow" operation to repetitive operation and back again at the touch of a button. The time-scale change brought about by changing capacitors is a purely me- chanical change and is done automatically when the computer is put into repe- titive operation. The programmer should choose his time-scale factor for the problem in the usual manner, by examining integrator gains and dividing them all by the proper factor, so that all pot-settings are reasonable and the solution takes a "reasonable" amount of time, say 20 to 100 seconds, without repetitive op- eration. The automatic speedup for rep-op in no way affects this part of the programming. There are, however, two things that the programmer should keep in mind: 1) If a problem is to run in repetitive operation, mechanical computing components, such as servo multipliers, servo resolvers, and relay comparators can not be used since they are too slow. The program should use only electronic computing components such as quarter- square multipliers, electronic resolvers and solid-state switches which can function either in repetitive operation or in "slow" time. (Exception: certain problems can be run in repetitive operation with relay comparators. If the comparator throws only once or twice per OPE
