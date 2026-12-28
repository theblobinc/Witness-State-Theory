record_id: radio-diagram-eai-handbook-analog-computation-1967-p89-1
record_kind: diagram
volume_id: eai-handbook-analog-computation-1967
book_title: EAI Handbook of Analog Computation
page: 89
printed_page: null
figure_label: Figure 4
caption_text: Figure 4 and Figure 6 is that Figure 6  uses minus Reference on the Ie pot to obtain a positive initial condition  on the integrator.  The programming technique used in solving the above problem is simply stated  as follows.  We start by assuming that dx/dt (or -dx/dt) is available, and then  integr
caption_source: native
caption_confidence: null
surrounding_text: Note that the only difference between Figure 4 and Figure 6 is that Figure 6 uses minus Reference on the Ie pot to obtain a positive initial condition on the integrator. The programming technique used in solving the above problem is simply stated as follows. We start by assuming that dx/dt (or -dx/dt) is available, and then integrate it to produce the variable x at the integrator output. We then use this integrator output to generate the derivative that we started with. The reasoning appears circular: If we have -dx/dt available, then we can integrate it to obtain X; if we have x,-;e can mUltiply it by k to obtain -dx/dt. Does this simple approach really lead to a valid solution of the given equation? Perhaps the best way to see that it does, is to consider what happens if we put an initial condition on the integrator and put the computer into the OPERATE mode. For concreteness, assume Xo = 5 volts and k = 0.2. Referring to Figure 6, we see that the initial condition of +5 volts at the integrator output produces +1 volt at the integrator input. Therefore, the integrator output will decrease at the rate of 1 volt per second initially. Of course, the rate of change will not remain constant at 1 volt per second. As the integrator output decreases, its rate of change will also decrease. In fact, the rate of change of the integrator output x at any given time will be proportional to the value of x at that time. If we translate this last statement into an equation, 'ole obtain: dx/
text_source: native
chassis_or_model: null
circuit_family: unclassified
principle_tags: []
image_file: .mm-work/images/1f7bf612328f2b34bef6be2941883325bd29146655fcf1b9f9dbe67753f4def0.png
image_sha256: 1f7bf612328f2b34bef6be2941883325bd29146655fcf1b9f9dbe67753f4def0
image_kind: page-render
machine_read_fields: [caption_text, surrounding_text, figure_label]
human_verifiable_fields: [caption_text, surrounding_text]
provenance: supplied_by: Hugh (Internet Archive intake, Dec 2026); source_file: EAI_Handbook_of_Analog_Computation_1967.pdf; extraction: PyMuPDF+tesseract, node: prod3, date: 2026-12-28; github: excluded

# Diagram context — EAI Handbook of Analog Computation, p. 89

Figure 4 and Figure 6 is that Figure 6  uses minus Reference on the Ie pot to obtain a positive initial condition  on the integrator.  The programming technique used in solving the above problem is simply stated  as follows.  We start by assuming that dx/dt (or -dx/dt) is available, and then  integr

Note that the only difference between Figure 4 and Figure 6 is that Figure 6 uses minus Reference on the Ie pot to obtain a positive initial condition on the integrator. The programming technique used in solving the above problem is simply stated as follows. We start by assuming that dx/dt (or -dx/dt) is available, and then integrate it to produce the variable x at the integrator output. We then use this integrator output to generate the derivative that we started with. The reasoning appears circular: If we have -dx/dt available, then we can integrate it to obtain X; if we have x,-;e can mUltiply it by k to obtain -dx/dt. Does this simple approach really lead to a valid solution of the given equation? Perhaps the best way to see that it does, is to consider what happens if we put an initial condition on the integrator and put the computer into the OPERATE mode. For concreteness, assume Xo = 5 volts and k = 0.2. Referring to Figure 6, we see that the initial condition of +5 volts at the integrator output produces +1 volt at the integrator input. Therefore, the integrator output will decrease at the rate of 1 volt per second initially. Of course, the rate of change will not remain constant at 1 volt per second. As the integrator output decreases, its rate of change will also decrease. In fact, the rate of change of the integrator output x at any given time will be proportional to the value of x at that time. If we translate this last statement into an equation, 'ole obtain: dx/
