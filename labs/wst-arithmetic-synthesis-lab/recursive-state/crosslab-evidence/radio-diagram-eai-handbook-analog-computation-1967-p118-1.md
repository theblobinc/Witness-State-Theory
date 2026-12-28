record_id: radio-diagram-eai-handbook-analog-computation-1967-p118-1
record_kind: diagram
volume_id: eai-handbook-analog-computation-1967
book_title: EAI Handbook of Analog Computation
page: 118
printed_page: null
figure_label: Figure 35
caption_text: Figure 35  Thus we arrive at the general rule:  to speed up or slow down the computer  solution by a factor ~, every integrator input must be divided by ~.  This factor l/~ is in addition to the voltage scale factors and other co- efficients required by the problem.  For example, suppose maximum val
caption_source: native
caption_confidence: null
surrounding_text: From this equation, we see that if a voltage proportional to input to an integrator, we need only multiply the integrator preceding it) by l/~ to convert from dx/dt to dx/dT. dx/dt is available as an gain (or the pot-setting dx dx [:> __ dt __ ~()~_~ __ ~I[C> ___ -_X __ _ Figure 35 Thus we arrive at the general rule: to speed up or slow down the computer solution by a factor ~, every integrator input must be divided by ~. This factor l/~ is in addition to the voltage scale factors and other co- efficients required by the problem. For example, suppose maximum values have been estimated for x (= dx/dt) and x. If x is scaled as, say, [x/50J and x is scaled as [x/2], then we may write a scaled equation starting from equation 52 as follows: dx 1 dx 1-. =--·-=-x d,. ~ dt ~ Substituting the appropriate scaled variables, 2 • :1' [x/2J = ~O [x/50J (53) d Solving for Of [x/2J which is the rate of change of the integrator output we obtain d [x/2J = 25 [x/50] dT ~ (54) If the signs of x and x are as given in Figure 35, we must multiply by -1 to obtain: ~ [-x/2] = - (25) [x/50J d,. ~ (55) which is in the correct form for an integrator output. The factor 25/f3 in parenthesis is the product of the pot-setting and the integrator gain. If it is greater than one, we may use an appropriate input gain on the integrator. For example, if f3 = 100, then the pot-setting 25/f3 is less than one, and a gain of one may be used, leading to the final scaled equation: d [-x/2] = _1(25) [x/50] (56) d1' f3 I
text_source: native
chassis_or_model: null
circuit_family: unclassified
principle_tags: []
image_file: .mm-work/images/0c32bdd753b323822ec75b2ad0563f0c99628b4fc176b44aa90c43c6f50747a6.png
image_sha256: 0c32bdd753b323822ec75b2ad0563f0c99628b4fc176b44aa90c43c6f50747a6
image_kind: page-render
machine_read_fields: [caption_text, surrounding_text, figure_label]
human_verifiable_fields: [caption_text, surrounding_text]
provenance: supplied_by: Hugh (Internet Archive intake, Dec 2026); source_file: EAI_Handbook_of_Analog_Computation_1967.pdf; extraction: PyMuPDF+tesseract, node: prod3, date: 2026-12-28; github: excluded

# Diagram context — EAI Handbook of Analog Computation, p. 118

Figure 35  Thus we arrive at the general rule:  to speed up or slow down the computer  solution by a factor ~, every integrator input must be divided by ~.  This factor l/~ is in addition to the voltage scale factors and other co- efficients required by the problem.  For example, suppose maximum val

From this equation, we see that if a voltage proportional to input to an integrator, we need only multiply the integrator preceding it) by l/~ to convert from dx/dt to dx/dT. dx/dt is available as an gain (or the pot-setting dx dx [:> __ dt __ ~()~_~ __ ~I[C> ___ -_X __ _ Figure 35 Thus we arrive at the general rule: to speed up or slow down the computer solution by a factor ~, every integrator input must be divided by ~. This factor l/~ is in addition to the voltage scale factors and other co- efficients required by the problem. For example, suppose maximum values have been estimated for x (= dx/dt) and x. If x is scaled as, say, [x/50J and x is scaled as [x/2], then we may write a scaled equation starting from equation 52 as follows: dx 1 dx 1-. =--·-=-x d,. ~ dt ~ Substituting the appropriate scaled variables, 2 • :1' [x/2J = ~O [x/50J (53) d Solving for Of [x/2J which is the rate of change of the integrator output we obtain d [x/2J = 25 [x/50] dT ~ (54) If the signs of x and x are as given in Figure 35, we must multiply by -1 to obtain: ~ [-x/2] = - (25) [x/50J d,. ~ (55) which is in the correct form for an integrator output. The factor 25/f3 in parenthesis is the product of the pot-setting and the integrator gain. If it is greater than one, we may use an appropriate input gain on the integrator. For example, if f3 = 100, then the pot-setting 25/f3 is less than one, and a gain of one may be used, leading to the final scaled equation: d [-x/2] = _1(25) [x/50] (56) d1' f3 I
