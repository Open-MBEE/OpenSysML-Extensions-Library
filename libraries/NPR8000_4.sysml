library package NPR8000_4 {
	doc /* NON-NORMATIVE vocabulary for NASA Procedural Requirements NPR 8000.4C, 'Agency Risk Management
	 * Procedural Requirements' (effective 2022-04-19), https://nodis3.gsfc.nasa.gov/displayDir.cfm?Internal_ID=N_PR_8000_004C_. NPR 7120.7A section 3.9 requires IT projects to 'conduct
	 * risk analyses throughout all life cycle phases and use the risk assessments to make risk-informed
	 * decisions in accordance with NPR 8000.4'. It covers the risk record of the CRM process (section 3.4.2)
	 * and the dispositions of Appendix A; ratings use the SysML v2 standard library's RiskMetadata levels.
	 * Not endorsed by NASA; no SysML v2 library for NPR 8000.4 was found in Open-MBEE's, NASA's or OMG's
	 * published repositories (December 2026). */

	private import ScalarValues::*;
	private import Parts::Part;
	private import DocumentQueries::*;
	private import KerML::Root::Element;

	enum def RiskDisposition {
		doc /* 'Only one of the following possible risk dispositions is applied to any given risk.' (section 3.4.2i) */
		'accept' { doc /* 'Accept. The formal process of justifying and documenting a decision not to mitigate a given risk beyond some assessed or projected level.' (Appendix A) */ }
		close { doc /* 'Close. The determination that a risk no longer exists' (Appendix A) */ }
		elevate { doc /* 'Elevate. The process of transferring the decision for the management of an identified source of risk to the risk management structure at a higher organizational level.' (Appendix A) */ }
		mitigate { doc /* 'Mitigate. The modification of a process, system, or activity in order to reduce a risk by reducing its probability, consequence severity, or uncertainty, or by shifting its timeframe.' (Appendix A) */ }
		research { doc /* 'Research. The investigation of a risk in order to acquire sufficient information to support another disposition' (Appendix A) */ }
		watch { doc /* 'Watch. The monitoring of a risk for early warning of a significant change in its probability, consequences, uncertainty, or timeframe.' (Appendix A) */ }
	}

	part def Risk :> Part {
		doc /* One risk in the unit's risk database. 'The results of risk identification are documented ... When this
		 * documentation takes the form of a "risk statement" or "risk scenario," NASA/SP-2011-3422 uses the following
		 * format: "Given that [CONDITION], there is a possibility of [DEPARTURE] from the baseline adversely impacting
		 * [ASSET], thereby leading to [CONSEQUENCE]." ... Each risk statement or scenario is accompanied by a descriptive
		 * narrative' (section 3.4.2c). The documentation of a usage is that narrative. Likelihood and consequence
		 * severity use the categories the unit's Risk Management Plan defines (section 3.2.2i(7)). */
		attribute condition : String;
		attribute departure : String;
		attribute asset : String;
		attribute consequence : String;
		attribute likelihood : RiskMetadata::LevelEnum[0..1] {
			doc /* The likelihood category, in the SysML v2 standard library's RiskMetadata levels (low, medium, high). */
		}
		attribute conditionalLikelihood : Boolean default false {
			doc /* True when the likelihood is conditional on an intentional threat being present (NPR 8000.4C Appendix C). */
		}
		attribute consequenceSeverity : RiskMetadata::LevelEnum[0..1] {
			doc /* The consequence severity category, in the standard RiskMetadata levels. */
		}
		attribute disposition : RiskDisposition[0..1];
		attribute dispositionBasis : String[0..1] {
			doc /* What the disposition requires in the risk database (section 3.4.2i): the acceptance rationale and assumptions, the mitigation plan and tracked parameters, the closure rationale and approval, the watch triggers, the research effort, or the elevation. */
		}
		attribute contingency : String[0..1] {
			doc /* For MITIGATE: 'a risk mitigation plan, including contingency planning, is developed and documented in the risk database.' (section 3.4.2i(2)) */
		}
		attribute trackedParameters : String[0..1] {
			doc /* For MITIGATE: 'The parameters that will be tracked to determine the effectiveness of the mitigation are identified in the mitigation plan.' (section 3.4.2i(2)) */
		}
		attribute implementer : String[0..1] {
			doc /* 'For "MITIGATE," "WATCH," and "RESEARCH," an entity is designated to implement the disposition.' (section 3.4.2j) */
		}
	}

	abstract part risks : Risk[0..*] nonunique :> Parts::parts;

	calc def RiskRegister :> Query {
		doc /* The risk database below root, one row per risk with its statement parts and disposition. */
		in root : Element;
		in depth : Integer default 16;
		Project(
			source = WhereType(source = Descendants(source = root, maxDepth = depth), type = "NPR8000_4::Risk"),
			properties = ("name", "condition", "departure", "asset", "consequence", "likelihood", "conditionalLikelihood", "consequenceSeverity", "disposition", "dispositionBasis", "contingency", "trackedParameters", "implementer", "documentation"),
			tolerate = true
		)
	}
}
