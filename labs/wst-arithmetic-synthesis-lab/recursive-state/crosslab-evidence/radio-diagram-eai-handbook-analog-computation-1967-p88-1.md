record_id: radio-diagram-eai-handbook-analog-computation-1967-p88-1
record_kind: diagram
volume_id: eai-handbook-analog-computation-1967
book_title: EAI Handbook of Analog Computation
page: 88
printed_page: null
figure_label: Figure 3
caption_text: Figure 3  k  dx,  - kx = Idt  In order to specify the solution completely, we need to know the initial  value of x.  (Equation 1 actually has infinitely many solutions -- one for  each initial condition.) If this initial value is given, we may implement  it on the computer by means of the Ie termina
caption_source: native
caption_confidence: null
surrounding_text: This produces -kx at the output of the pot. Since this is exactly what is needed at the integrator input, we can provide the desired input by connecting the pot output to the integrator input: -x Figure 3 k dx, - kx = Idt In order to specify the solution completely, we need to know the initial value of x. (Equation 1 actually has infinitely many solutions -- one for each initial condition.) If this initial value is given, we may implement it on the computer by means of the Ie terminal on the integrator. The appropriate Ie voltage will be achieved by means of reference voltage and a pot: + Ref xo/Ref -x k Figure 4 Note that the setting on the Ie pot is xo/Reference Voltage. The pot is connected to +Reference so that the initial voltage out of the integrator will be negative. Note that this circuit produces the output -x. If it is desired to generate +x instead, this can be done by integrating -dx/dt: -dX/dt -----~I[I:>-----+_X- Figure 5 Since -dx/dt = +kx, we can close the loop to obtain Figure 6: -Ref. x o/Ref +x Figure 6 -85-
text_source: native
chassis_or_model: null
circuit_family: unclassified
principle_tags: []
image_file: .mm-work/images/12b243a3b7b911c4584012a64f6ae3284fc43149b5984efd8974e782577c7ec3.png
image_sha256: 12b243a3b7b911c4584012a64f6ae3284fc43149b5984efd8974e782577c7ec3
image_kind: page-render
machine_read_fields: [caption_text, surrounding_text, figure_label]
human_verifiable_fields: [caption_text, surrounding_text]
provenance: supplied_by: Hugh (Internet Archive intake, Dec 2026); source_file: EAI_Handbook_of_Analog_Computation_1967.pdf; extraction: PyMuPDF+tesseract, node: prod3, date: 2026-12-28; github: excluded

# Diagram context — EAI Handbook of Analog Computation, p. 88

Figure 3  k  dx,  - kx = Idt  In order to specify the solution completely, we need to know the initial  value of x.  (Equation 1 actually has infinitely many solutions -- one for  each initial condition.) If this initial value is given, we may implement  it on the computer by means of the Ie termina

This produces -kx at the output of the pot. Since this is exactly what is needed at the integrator input, we can provide the desired input by connecting the pot output to the integrator input: -x Figure 3 k dx, - kx = Idt In order to specify the solution completely, we need to know the initial value of x. (Equation 1 actually has infinitely many solutions -- one for each initial condition.) If this initial value is given, we may implement it on the computer by means of the Ie terminal on the integrator. The appropriate Ie voltage will be achieved by means of reference voltage and a pot: + Ref xo/Ref -x k Figure 4 Note that the setting on the Ie pot is xo/Reference Voltage. The pot is connected to +Reference so that the initial voltage out of the integrator will be negative. Note that this circuit produces the output -x. If it is desired to generate +x instead, this can be done by integrating -dx/dt: -dX/dt -----~I[I:>-----+_X- Figure 5 Since -dx/dt = +kx, we can close the loop to obtain Figure 6: -Ref. x o/Ref +x Figure 6 -85-
