# PS1 Research coursework package

This directory contains authoritative inputs and layout templates for generated classroom deliverables. Generated Markdown and Typst files are build outputs, not separately maintained sources.

- `gantt.typ` owns the Activity 1 page layout; `schedule.json` owns traceable dated milestones and explicitly undated future work.
- Activity 2 is generated from the canonical name-to-specialization mapping in `quality/team-role-charter.md`.
- Activity 3 is generated from `templates/activity-3-prototype-validation.md.in`; its technical facts are substituted from `research/research-contract.typ`.
- The Introduction, Theoretical Framework, Conceptual Framework, and Chapters I–III Typst documents are extracted at build time from `manuscript/revised_proposal.typ`.
- All generated PDFs and Markdown responses are rebuilt by the existing pinned Typst workflow and published together from one source commit to `typst-preview/coursework/`.

Classroom screenshots establish assignment titles and posting dates, not task durations or full rubrics. The Gantt shows dated milestones only; next-semester facility access, characterization, design review, fabrication, commissioning, calibration, and experiments remain undated until confirmed. Activity 3 is a classroom product-concept exercise, not a change to the approved research methodology.
