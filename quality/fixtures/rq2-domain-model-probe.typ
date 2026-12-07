// Compile-time compatibility probe: the pinned Typst renderer must consume the same JSON fixture.
#let model = json("rq2-domain-model.json")

#assert(model.schema_version == "0.1.0")
#assert(model.model_id == "ps1-rq2-pilot")
#assert(model.nodes.len() == 23)
#assert(model.edges.len() == 18)
#assert(model.nodes.at(0).parent_id == none)
#assert(model.nodes.at(2).attributes.objective_number == 2)
#assert(model.nodes.at(3).attributes.objective_number == 3)
#assert(model.nodes.at(4).attributes.objective_number == 4)
#assert(model.nodes.at(7).attributes.role == "independent_variable")
#assert(model.nodes.at(7).attributes.unit == none)
#assert(model.nodes.at(7).attributes.treatment_levels == none)
#assert(model.nodes.at(12).attributes.plane == "immediately upstream of the burner atomizer")
#assert(model.edges.at(0).type == "answers")
#assert(model.edges.at(2).type == "depends_on")
#assert(model.edges.at(2).from == "ps1-objective-0003")
#assert(model.edges.at(2).to == "ps1-objective-0002")
#assert(model.nodes.at(5).parent_id == "ps1-objective-0003")

#set page(margin: 20mm)
#text(size: 14pt, weight: "bold")[RQ2 domain-model JSON compatibility probe]
#text()[Schema: #model.schema_version]
#text()[Nodes: #model.nodes.len() · Edges: #model.edges.len()]
#text()[This document is a test fixture, not a research deliverable.]
