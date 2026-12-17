library package NPR7120_7 {
	doc /* NON-NORMATIVE vocabulary for NASA Procedural Requirements NPR 7120.7A, 'NASA Information
	 * Technology Program and Project Management Requirements' (Updated with Change 2, effective
	 * 2020-08-17), https://nodis3.gsfc.nasa.gov/displayDir.cfm?Internal_ID=N_PR_7120_007A_. NPR 7123.1D section P.2b sends IT projects
	 * here: 'For IT programs and projects and applicable SE tailoring for IT, see NPR 7120.7', and
	 * section 5.1.1.2: 'NPR 7120.7 ... defines life cycles for IT'. It follows the pattern of
	 * Open-MBEE's NPR7120 library for NPR 7120.5F: definitions specialising NPR7123's
	 * KeyDecisionPoint, TechnicalReview, LifeCycleReview, SuccessCriterion and WorkProduct, the
	 * NPR quoted verbatim with its section. It covers the life cycle of section 5.4 and the
	 * criteria of KDP-Formulation (5.4.1.2) and the SRR (5.4.2.1); the rest of the NPR is not yet
	 * modelled. Not endorsed by NASA; candidate for Open-MBEE/OpenSysML-Extensions-Library. */

	private import ScalarValues::*;
	private import NPR7123::*;
	private import Requirements::RequirementCheck;
	private import Parts;
	private import NPR7120;

	enum def ITLifeCyclePhase {
		doc /* 'All IT projects have an IT life cycle that is divided into phases: Pre-Formulation, Formulation, Implementation, Operations, and Decommission' (section 5.4a, Figure 5-1). */
		preFormulation;
		formulation;
		implementation;
		operations;
		decommission;
	}

	enum def ITProjectPhase {
		doc /* The project life cycle phases of Figure 5-2, under sections 5.4.1 to 5.4.5. */
		conceptStudies { doc /* 'The IT Pre-Formulation Phase consists of the Concept Studies project life cycle phase.' (5.4.1) */ }
		conceptAndRequirements { doc /* Formulation, section 5.4.2.1. */ }
		preliminaryDesign { doc /* Formulation, section 5.4.2.2. */ }
		finalDesignAndBuild { doc /* Implementation, section 5.4.3.1. */ }
		systemAssemblyAndIntegration { doc /* Implementation, section 5.4.3.2. */ }
		testAndPreDeployment { doc /* Implementation, section 5.4.3.3. */ }
		deployment { doc /* Operations, section 5.4.4.1. */ }
		operationsAndMaintenance { doc /* Operations, section 5.4.4.2. */ }
		decommissioning { doc /* Decommission, section 5.4.5.1. */ }
		projectCompletion { doc /* Decommission, section 5.4.5.2. */ }
	}

	occurrence def ITKeyDecisionPoint :> KeyDecisionPoint {
		doc /* 'The transition from one IT life cycle phase to another is approved by a KDP review.' (section 5.4c) */
		attribute enters : ITLifeCyclePhase[0..1];
	}

	occurrence def KDPFormulation :> ITKeyDecisionPoint {
		doc /* 'Pre-Formulation culminates in KDP-Formulation when the KDP DA authorizes a Project Manager to perform the analysis required to formulate a sound Project Plan that captures Pre-Formulation results.' (section 5.4.1.2a) */
		:>> designation = "KDP-Formulation";
		:>> enters = ITLifeCyclePhase::formulation;
	}

	abstract part def ProjectFAD :> NPR7120::FormulationAuthorizationDocument {
		doc /* The project Formulation Authorization Document: 'During the Concept Studies Phase, a project team considers a broad range of system/service-enabling concepts that align with the service line objectives and result in a project FAD.' (section 5.4.1.1a) */
		:>> title default = "Formulation Authorization Document";
		attribute signature : String[0..1] {
			doc /* Who signed the FAD and when: 'Once the Organizational Summary or FAD is signed and the Compliance Matrix has been briefed and approved by the DA, the tailoring is considered approved' (C.5). */
		}
	}
	abstract part def ITComplianceMatrix :> DocumentQueries::Document, WorkProduct {
		doc /* 'The Project Manager documents compliance with this NPR by appending a completed Compliance Matrix (see Appendix C.7 and C.9) to the IT project FAD for KDP DA approval. At KDP-Formulation, the Compliance Matrix must address requirements through KDP-Implementation.' (section 5.4.1.2b) */
		:>> title default = "NPR 7120.7 Compliance Matrix";
	}
	abstract part def KDPPresentation :> DocumentQueries::Document, WorkProduct {
		doc /* The presentation a KDP or SE review is held on, filed in the records repository (e.g. 'Final KDP-Formulation presentation', section 5.4.1.2c(3)). */
		:>> title default = "KDP presentation";
	}

	action def ITKDPReview :> TechnicalReview {
		doc /* A KDP review: 'The KDP DA shall make a decision on the readiness to begin the Formulation Phase.' (section 5.4.1.2d) */
		ref occurrence decisionPoint : ITKeyDecisionPoint[0..1];
	}

	package KDPFormulationCriteria {
		doc /* 'To affect a project's entry into the Formulation Phase, the Project Manager shall meet the following KDP-Formulation success criteria by filing the following documentation in the records repository accessible by the Agency OCIO' (section 5.4.1.2c). */
		requirement def Success1 :> SuccessCriterion {
			doc /* (1) Final Project FAD. */
			:>> number = 1;
		}
		requirement def Success2 :> SuccessCriterion {
			doc /* (2) Final Compliance Matrix. */
			:>> number = 2;
		}
		requirement def Success3 :> SuccessCriterion {
			doc /* (3) Final KDP-Formulation presentation. */
			:>> number = 3;
		}
	}

	action def ITSystemRequirementsReview :> LifeCycleReview {
		doc /* 'The SRR is conducted to examine the functional, technical, performance, and IT security requirements for the product, system, or service, ensuring the requirements with the selected concept will satisfy the project objectives.' (section 5.4.2.1b) It closes the Concept & Requirements Phase; 'The SE DA shall make a decision on the readiness to begin the Preliminary Design Phase.' (5.4.2.1d) */
		:>> kind = ReviewKind::SRR;
	}

	package SRRCriteria {
		doc /* 'The Project Manager shall meet the following SRR success criteria by filing the following documentation in the records repository accessible by the Agency OCIO' (section 5.4.2.1c). */
		requirement def Success1 :> SuccessCriterion {
			doc /* (1) Final Requirements Specification (RS). */
			:>> number = 1;
		}
		requirement def Success2 :> SuccessCriterion {
			doc /* (2) The preliminary Requirements Traceability Matrix (RTM). */
			:>> number = 2;
		}
		requirement def Success3 :> SuccessCriterion {
			doc /* (3) Final SRR presentation charts. */
			:>> number = 3;
		}
		requirement def Success4 :> SuccessCriterion {
			doc /* (4) Final Enterprise Architecture Project Assessment (EAPA). */
			:>> number = 4;
		}
		requirement def Success5 :> SuccessCriterion {
			doc /* (5) Preliminary Project Plan. */
			:>> number = 5;
		}
		requirement def Success6 :> SuccessCriterion {
			doc /* (6) Preliminary Project Communications Plan. */
			:>> number = 6;
		}
		requirement def Success7 :> SuccessCriterion {
			doc /* (7) Preliminary IT System Security Plan. */
			:>> number = 7;
		}
		requirement def Success8 :> SuccessCriterion {
			doc /* (8) Preliminary Software Development Plan/Software Management Plan. */
			:>> number = 8;
		}
		requirement def Success9 :> SuccessCriterion {
			doc /* (9) Preliminary ConOps. */
			:>> number = 9;
		}
		requirement def Success10 :> SuccessCriterion {
			doc /* (10) Preliminary AoA. */
			:>> number = 10;
		}
	}

	/* Chapter 2 and section 3.3: roles and decisions */

	part def ChiefInformationOfficer :> Parts::Part {
		doc /* 'the NASA CIO delegates the KDP DA for NASA IT project KDPs based on the criteria in Table A-1' (section 2.2.1b). */
	}
	part def KDPDecisionAuthority :> Parts::Part {
		doc /* The KDP DA, who 'shall make a decision on the readiness to begin the Formulation Phase' (5.4.1.2d) and 'approves the KDP Review decision memos' (3.3a(5)). */
	}
	part def SEDecisionAuthority :> Parts::Part {
		doc /* The SE DA, who 'approves the SE review decision memos' (3.3a(5)) and decides on readiness after each SE review (5.4.2.1d). */
	}
	part def TechnicalReviewBoard :> Parts::Part {
		doc /* 'The Technical Review Board (TRB) shall conduct each SE review and make a recommendation to the SE DA on whether the project should pass the SE review.' (2.2.2b) */
	}
	part def RequirementsOwner :> Parts::Part {
		doc /* 'Service Line Deputy Directors or Project Managers must obtain written approval from the OCIO requirements owner to tailor any IT policy requirement and annotate the name of the requirement owner and the date of their approval in the Justification column' (C.3). */
	}
	part def ProjectManager :> Parts::Part {
		doc /* 'The Project Manager is responsible for managing the project in accordance with the IT Project Life Cycle' (2.1.7a). */
	}
	abstract part def DecisionMemorandum :> NPR7120::DecisionMemorandum {
		doc /* 'Create a Decision Memorandum to document results and decisions of all IT service line and IT project reviews including actions. The SE DA approves the SE review decision memos and the KDP DA approves the KDP Review decision memos.' (3.3a(5)) */
		:>> title default = "Decision Memorandum";
		attribute decision : String;
		attribute approvedBy : String;
		attribute date : String;
	}

	abstract part def ITProjectPlan :> NPR7120::ProjectPlan {
		doc /* The Project Plan of NPR 7120.7A: 'The term project baseline is defined as a set of requirements, cost, and schedule controlled through a KDP review and approval process and is documented in the Project Plan.' (5.3a) It takes the form of NPR7120's ProjectPlan. */
		:>> title default = "Project Plan";
	}

	/* Appendix C: the compliance matrices */

	enum def ITComplianceKind :> ComplyCode {
		doc /* The 'Compliance' column of Appendix C (section C.8.4), 'to describe the level of compliance and identify the approach to the requirement.' */
		C {
			doc /* '"C" for Comply - requirement is met without tailoring and within the specified phase.' (C.8.4.1) */
			:>> code = "C";
		}
		PC {
			doc /* '"PC" for Partially Comply - requirement is partially met within the annotated phase; requirement is partially met outside the annotated phase; or requirement is fully met outside of the annotated phase.' (C.8.4.2) */
			:>> code = "PC";
		}
		NC {
			doc /* '"NC" for Not Comply - requirement will not be met.' (C.8.4.3) */
			:>> code = "NC";
		}
		NA {
			doc /* '"NA" for Not Applicable - requirement does not apply.' (C.8.4.4) */
			:>> code = "NA";
		}
	}

	enum def ITProductState {
		doc /* The 'Product State' column of Tables C-2 to C-9 (section C.8.2). */
		final; preliminary; update;
	}

	requirement def ITMandatoryAction :> RequirementCheck {
		doc /* One row of a compliance matrix of Appendix C. The documentation is the 'Mandatory Action' column (the 'NPR 7120.7 requirement statement' of C.8.1); `number` is the '#' column, `productState` the 'Product State' (C.8.2), `paragraphs` the 'Req Para #' (C.8.3) and `table` and `group` the table and heading the row stands under. A project states its compliance with each by annotating a usage with `@ITCompliance`. */
		attribute table : String;
		attribute group : String[0..1];
		attribute number : Integer;
		attribute productState : ITProductState[0..1];
		attribute paragraphs : String;
	}

	package TableC1 {
		doc /* Table C-1. IT Service Line and Project Policy Requirements */
		requirement def Row1 :> ITMandatoryAction {
			doc /* OCIO Standard Templates (or equivalent) */
			:>> table = "Table C-1";
			:>> number = 1;
			:>> paragraphs = "3.3a(3)";
		}
		requirement def Row2 :> ITMandatoryAction {
			doc /* Review Item Discrepancy (RID) and Request for Action (RFA) */
			:>> table = "Table C-1";
			:>> number = 2;
			:>> paragraphs = "3.3a(4)";
		}
		requirement def Row3 :> ITMandatoryAction {
			doc /* Decision Memorandum to document results and decisions */
			:>> table = "Table C-1";
			:>> number = 3;
			:>> paragraphs = "3.3a(5)";
		}
		requirement def Row4 :> ITMandatoryAction {
			doc /* Records repository accessible by the Agency OCIO */
			:>> table = "Table C-1";
			:>> number = 4;
			:>> paragraphs = "3.3a(9)";
		}
		requirement def Row5 :> ITMandatoryAction {
			doc /* NASA Enterprise Architecture Procedures, NPR 2830.1 */
			:>> table = "Table C-1";
			:>> number = 5;
			:>> paragraphs = "3.4";
		}
		requirement def Row6 :> ITMandatoryAction {
			doc /* NASA Information Security Policy, NPD 2810.1 */
			:>> table = "Table C-1";
			:>> number = 6;
			:>> paragraphs = "3.5";
		}
		requirement def Row7 :> ITMandatoryAction {
			doc /* Security of Information and Information Systems, NPR 2810.1 */
			:>> table = "Table C-1";
			:>> number = 7;
			:>> paragraphs = "3.5";
		}
		requirement def Row8 :> ITMandatoryAction {
			doc /* Records Management: NPD 1440.6 and NPR 1441.1 */
			:>> table = "Table C-1";
			:>> number = 8;
			:>> paragraphs = "3.6";
		}
		requirement def Row9 :> ITMandatoryAction {
			doc /* Privacy: NPR 1382.1 */
			:>> table = "Table C-1";
			:>> number = 9;
			:>> paragraphs = "3.7";
		}
		requirement def Row10 :> ITMandatoryAction {
			doc /* Paperwork Reduction Act, NAII 2800.1 */
			:>> table = "Table C-1";
			:>> number = 10;
			:>> paragraphs = "3.8";
		}
		requirement def Row11 :> ITMandatoryAction {
			doc /* Risk Management, NPR 8000.4 */
			:>> table = "Table C-1";
			:>> number = 11;
			:>> paragraphs = "3.9";
		}
		requirement def Row12 :> ITMandatoryAction {
			doc /* Capital Asset Identification and Treatment, NPD 9250.1 */
			:>> table = "Table C-1";
			:>> number = 12;
			:>> paragraphs = "3.10";
		}
		requirement def Row13 :> ITMandatoryAction {
			doc /* Information and Communication Technology Accessibility, NPR 2800.2 */
			:>> table = "Table C-1";
			:>> number = 13;
			:>> paragraphs = "3.11";
		}
		requirement def Row14 :> ITMandatoryAction {
			doc /* Independent Assessment */
			:>> table = "Table C-1";
			:>> number = 14;
			:>> paragraphs = "3.12";
		}
		requirement def Row15 :> ITMandatoryAction {
			doc /* Termination Review */
			:>> table = "Table C-1";
			:>> number = 15;
			:>> paragraphs = "3.13";
		}
		requirement def Row16 :> ITMandatoryAction {
			doc /* Formal Dissent, NPD 1000.0 */
			:>> table = "Table C-1";
			:>> number = 16;
			:>> paragraphs = "3.14";
		}
		requirement def Row17 :> ITMandatoryAction {
			doc /* NASA Software Engineering Requirements, NPR 7150.2 */
			:>> table = "Table C-1";
			:>> number = 17;
			:>> paragraphs = "5.2a";
		}
		requirement def Row18 :> ITMandatoryAction {
			doc /* Incremental Development */
			:>> table = "Table C-1";
			:>> number = 18;
			:>> paragraphs = "5.2";
		}
	}

	package TableC4 {
		doc /* Table C-4. IT Pre-Formulation Phase */
		requirement def TDFormulation1 :> ITMandatoryAction {
			doc /* TD FAD */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Formulation";
			:>> number = 1;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.1.1b, 5.4.1.1.1b(1)";
		}
		requirement def TDFormulation2 :> ITMandatoryAction {
			doc /* Compliance Matrix */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Formulation";
			:>> number = 2;
			:>> productState = ITProductState::final;
			:>> paragraphs = "3.2c, 3.2d, 3.2e, 5.4.1.1.1b(2)";
		}
		requirement def TDFormulation3 :> ITMandatoryAction {
			doc /* KDP-TD Formulation Presentation */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Formulation";
			:>> number = 3;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.1.1.1b(3)";
		}
		requirement def TDFormulation4 :> ITMandatoryAction {
			doc /* TD Project Plan */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Formulation";
			:>> number = 4;
			:>> productState = ITProductState::preliminary;
			:>> paragraphs = "3.10, 5.4.1.1.1b(4)";
		}
		requirement def TDFormulation5 :> ITMandatoryAction {
			doc /* Conduct TD Formulation Review */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Formulation";
			:>> number = 5;
			:>> productState = ITProductState::final;
			:>> paragraphs = "2.2.1, 5.4.1.1.1c, 5.4.1.1.1d";
		}
		requirement def TDFormulation6 :> ITMandatoryAction {
			doc /* TD Project Plan */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Formulation";
			:>> number = 6;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.1.1.1e(1)";
		}
		requirement def TDFormulation7 :> ITMandatoryAction {
			doc /* KDP-TD Implementation Presentation */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Formulation";
			:>> number = 7;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.1.1.1e(2)";
		}
		requirement def TDFormulation8 :> ITMandatoryAction {
			doc /* Compliance Matrix */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Formulation";
			:>> number = 8;
			:>> productState = ITProductState::update;
			:>> paragraphs = "5.4.1.1.1e(3)";
		}
		requirement def TDFormulation9 :> ITMandatoryAction {
			doc /* Conduct KDP-TD Implementation */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Formulation";
			:>> number = 9;
			:>> productState = ITProductState::final;
			:>> paragraphs = "2.2.1, 5.4.1.1.1f";
		}
		requirement def TDImplementation1 :> ITMandatoryAction {
			doc /* Conduct Status Reviews (A-n) */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Implementation";
			:>> number = 1;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.1.1.2a, 5.4.1.1.2b";
		}
		requirement def TDImplementation2 :> ITMandatoryAction {
			doc /* TD Project Plan */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Implementation";
			:>> number = 2;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.1.1.2d(1)";
		}
		requirement def TDImplementation3 :> ITMandatoryAction {
			doc /* KDP-TD Transition Presentation */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Implementation";
			:>> number = 3;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.1.1.2d(2)";
		}
		requirement def TDImplementation4 :> ITMandatoryAction {
			doc /* TD Business Case */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Implementation";
			:>> number = 4;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.1.1.2d(3)";
		}
		requirement def TDImplementation5 :> ITMandatoryAction {
			doc /* Compliance Matrix */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Implementation";
			:>> number = 5;
			:>> productState = ITProductState::update;
			:>> paragraphs = "5.4.1.1.2d(4)";
		}
		requirement def TDImplementation6 :> ITMandatoryAction {
			doc /* Conduct KDP-TD Transition */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Implementation";
			:>> number = 6;
			:>> productState = ITProductState::final;
			:>> paragraphs = "2.2.1, 3.13.d, 5.4.1.1.2e";
		}
		requirement def TDTransition1 :> ITMandatoryAction {
			doc /* TD Closeout Report */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Transition";
			:>> number = 1;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.1.1.3a(2)(a)";
		}
		requirement def TDTransition2 :> ITMandatoryAction {
			doc /* Project FAD */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Transition";
			:>> number = 2;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.2f, 5.4d, 5.4e 5.4.f(2), 5.4.1.1.3a(1), 5.4.1.2b, 5.4.1.2c(1)";
		}
		requirement def TDTransition3 :> ITMandatoryAction {
			doc /* Compliance Matrix */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Transition";
			:>> number = 3;
			:>> productState = ITProductState::final;
			:>> paragraphs = "P.5b, 3.2e, 3.3a, 3.3b, 5.4.1.1.3a(1), 5.4.1.2b, 5.4.1.2c(2)";
		}
		requirement def TDTransition4 :> ITMandatoryAction {
			doc /* KDP-Formulation presentation */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Transition";
			:>> number = 4;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.2.g(1), 5.2.g(2) 5.4.1.2a, 5.4.1.2c(3)";
		}
		requirement def TDTransition5 :> ITMandatoryAction {
			doc /* Conduct KDP-Formulation Review */
			:>> table = "Table C-4";
			:>> group = "Concept Studies: TD Transition";
			:>> number = 5;
			:>> productState = ITProductState::final;
			:>> paragraphs = "2.2.1, 5.4.1.1.3a(2)(a)";
		}
	}

	package TableC5 {
		doc /* Table C-5. IT Formulation Phase */
		requirement def SRR1 :> ITMandatoryAction {
			doc /* Requirements Specification */
			:>> table = "Table C-5";
			:>> group = "Concept & Requirements: SRR";
			:>> number = 1;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.2.1c(1)";
		}
		requirement def SRR2 :> ITMandatoryAction {
			doc /* Requirements Traceability Matrix */
			:>> table = "Table C-5";
			:>> group = "Concept & Requirements: SRR";
			:>> number = 2;
			:>> productState = ITProductState::preliminary;
			:>> paragraphs = "5.4.2.1c(2)";
		}
		requirement def SRR3 :> ITMandatoryAction {
			doc /* SRR Presentation */
			:>> table = "Table C-5";
			:>> group = "Concept & Requirements: SRR";
			:>> number = 3;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.2.1c(3)";
		}
		requirement def SRR4 :> ITMandatoryAction {
			doc /* Enterprise Architecture Project Assessments (EAPA) */
			:>> table = "Table C-5";
			:>> group = "Concept & Requirements: SRR";
			:>> number = 4;
			:>> productState = ITProductState::final;
			:>> paragraphs = "3.4, 5.4.2.1c(4)";
		}
		requirement def SRR5 :> ITMandatoryAction {
			doc /* Project Plan */
			:>> table = "Table C-5";
			:>> group = "Concept & Requirements: SRR";
			:>> number = 5;
			:>> productState = ITProductState::preliminary;
			:>> paragraphs = "5.4.2.1c(5)";
		}
		requirement def SRR6 :> ITMandatoryAction {
			doc /* Project Communications Plan */
			:>> table = "Table C-5";
			:>> group = "Concept & Requirements: SRR";
			:>> number = 6;
			:>> productState = ITProductState::preliminary;
			:>> paragraphs = "5.4.2.1c(6)";
		}
		requirement def SRR7 :> ITMandatoryAction {
			doc /* IT System Security Plan */
			:>> table = "Table C-5";
			:>> group = "Concept & Requirements: SRR";
			:>> number = 7;
			:>> productState = ITProductState::preliminary;
			:>> paragraphs = "3.5, 5.4.2.1c(7)";
		}
		requirement def SRR8 :> ITMandatoryAction {
			doc /* Software Development/ Management Plan */
			:>> table = "Table C-5";
			:>> group = "Concept & Requirements: SRR";
			:>> number = 8;
			:>> productState = ITProductState::preliminary;
			:>> paragraphs = "5.4.2.1c(8)";
		}
		requirement def SRR9 :> ITMandatoryAction {
			doc /* Concept of Operations */
			:>> table = "Table C-5";
			:>> group = "Concept & Requirements: SRR";
			:>> number = 9;
			:>> productState = ITProductState::preliminary;
			:>> paragraphs = "5.4.2.1c(9)";
		}
		requirement def SRR10 :> ITMandatoryAction {
			doc /* Analysis of Alternatives (AoA) */
			:>> table = "Table C-5";
			:>> group = "Concept & Requirements: SRR";
			:>> number = 10;
			:>> productState = ITProductState::preliminary;
			:>> paragraphs = "5.4.2.1c(10)";
		}
		requirement def SRR11 :> ITMandatoryAction {
			doc /* Conduct SRR */
			:>> table = "Table C-5";
			:>> group = "Concept & Requirements: SRR";
			:>> number = 11;
			:>> productState = ITProductState::final;
			:>> paragraphs = "2.2.2b, 5.4.2.1b, 5.4.2.1c, 5.4.2.1d";
		}
		requirement def PDR1 :> ITMandatoryAction {
			doc /* Conduct IA */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 1;
			:>> productState = ITProductState::final;
			:>> paragraphs = "3.12, 5.4.4.2b, 5.4.4.2c";
		}
		requirement def PDR2 :> ITMandatoryAction {
			doc /* IA Support */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 2;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.2.2d";
		}
		requirement def PDR3 :> ITMandatoryAction {
			doc /* AoA */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 3;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.2.2c(1)";
		}
		requirement def PDR4 :> ITMandatoryAction {
			doc /* Design Specification (DS) */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 4;
			:>> productState = ITProductState::preliminary;
			:>> paragraphs = "5.4.2.2c(2)";
		}
		requirement def PDR5 :> ITMandatoryAction {
			doc /* Requirements Traceability Matrix */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 5;
			:>> productState = ITProductState::update;
			:>> paragraphs = "5.4.2.2c(3)";
		}
		requirement def PDR6 :> ITMandatoryAction {
			doc /* Interface Control Documents */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 6;
			:>> productState = ITProductState::preliminary;
			:>> paragraphs = "5.4.2.2c(4)";
		}
		requirement def PDR7 :> ITMandatoryAction {
			doc /* Software Development/ Management Plan */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 7;
			:>> productState = ITProductState::update;
			:>> paragraphs = "5.4.2.2c(5)";
		}
		requirement def PDR8 :> ITMandatoryAction {
			doc /* Project Plan */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 8;
			:>> productState = ITProductState::update;
			:>> paragraphs = "5.4.2.2c(6)";
		}
		requirement def PDR9 :> ITMandatoryAction {
			doc /* Project Communications Plan */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 9;
			:>> productState = ITProductState::update;
			:>> paragraphs = "5.4.2.2c(7)";
		}
		requirement def PDR10 :> ITMandatoryAction {
			doc /* IT System Security Plan */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 10;
			:>> productState = ITProductState::update;
			:>> paragraphs = "3.5, 5.4.2.2c(8)";
		}
		requirement def PDR11 :> ITMandatoryAction {
			doc /* Concept of Operations (ConOps) */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 11;
			:>> productState = ITProductState::update;
			:>> paragraphs = "5.4.2.2c(9)";
		}
		requirement def PDR12 :> ITMandatoryAction {
			doc /* Operations Concept (OpsCon) */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 12;
			:>> productState = ITProductState::preliminary;
			:>> paragraphs = "5.4.2.2c (10)";
		}
		requirement def PDR13 :> ITMandatoryAction {
			doc /* Test Plan */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 13;
			:>> productState = ITProductState::preliminary;
			:>> paragraphs = "5.4.2.2c(11)";
		}
		requirement def PDR14 :> ITMandatoryAction {
			doc /* Security Control Assessment */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 14;
			:>> productState = ITProductState::preliminary;
			:>> paragraphs = "3.5, 5.4.2.2c(12)";
		}
		requirement def PDR15 :> ITMandatoryAction {
			doc /* PDR Presentation */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 15;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.2.2c(13)";
		}
		requirement def PDR16 :> ITMandatoryAction {
			doc /* Conduct PDR */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 16;
			:>> productState = ITProductState::final;
			:>> paragraphs = "2.2.2b, 5.4.2.2e, 5.4.2.2f, 5.4.2.2g";
		}
		requirement def PDR17 :> ITMandatoryAction {
			doc /* IA Report (as part of KDP-Implementation) */
			:>> table = "Table C-5";
			:>> group = "Preliminary Design: PDR";
			:>> number = 17;
			:>> productState = ITProductState::final;
			:>> paragraphs = "3.12, 5.4.2.3c";
		}
		requirement def KDPImplementation1 :> ITMandatoryAction {
			doc /* KDP-Implementation Presentation */
			:>> table = "Table C-5";
			:>> group = "KDP-Implementation";
			:>> number = 1;
			:>> productState = ITProductState::final;
			:>> paragraphs = "5.4.2.3b(1)";
		}
		requirement def KDPImplementation2 :> ITMandatoryAction {
			doc /* Conduct KDP-Implementation */
			:>> table = "Table C-5";
			:>> group = "KDP-Implementation";
			:>> number = 2;
			:>> productState = ITProductState::final;
			:>> paragraphs = "2.2.1, 5.2g, 5.3b, 5.4f(2), 5.4.2.3";
		}
		requirement def KDPImplementation3 :> ITMandatoryAction {
			doc /* Project Plan */
			:>> table = "Table C-5";
			:>> group = "KDP-Implementation";
			:>> number = 3;
			:>> productState = ITProductState::update;
			:>> paragraphs = "5.2g, 5.4f(2), 5.4.2.3b(2)";
		}
		requirement def KDPImplementation4 :> ITMandatoryAction {
			doc /* Project Communications Plan */
			:>> table = "Table C-5";
			:>> group = "KDP-Implementation";
			:>> number = 4;
			:>> productState = ITProductState::update;
			:>> paragraphs = "5.4.2.3b(2)";
		}
	}

	package TableC9 {
		doc /* Table C-9. Any Phase */
		requirement def Rebaseline1 :> ITMandatoryAction {
			doc /* Re-baseline Review Presentation */
			:>> table = "Table C-9";
			:>> group = "Re-Baseline Review";
			:>> number = 1;
			:>> productState = ITProductState::final;
			:>> paragraphs = "3.3a(7), 5.3.1";
		}
		requirement def Rebaseline2 :> ITMandatoryAction {
			doc /* Re-baseline Review */
			:>> table = "Table C-9";
			:>> group = "Re-Baseline Review";
			:>> number = 2;
			:>> productState = ITProductState::final;
			:>> paragraphs = "3.3a(7), 5.3.1";
		}
		requirement def Termination1 :> ITMandatoryAction {
			doc /* Termination Review Presentation */
			:>> table = "Table C-9";
			:>> group = "Termination Review";
			:>> number = 1;
			:>> productState = ITProductState::final;
			:>> paragraphs = "3.13, 5.3.1f";
		}
		requirement def Termination2 :> ITMandatoryAction {
			doc /* Termination Review */
			:>> table = "Table C-9";
			:>> group = "Termination Review";
			:>> number = 2;
			:>> productState = ITProductState::final;
			:>> paragraphs = "3.13, 5.3.1f";
		}
	}

	metadata def <itComplies> ITCompliance {
		doc /* One entry of an Appendix C compliance matrix: `comply` the 'Compliance' column (C.8.4) and `justification` the 'Justification' column, 'to describe the rationale for tailoring, why and how the requirement will be tailored, justification for why the requirement is not applicable, and the name and date for the approving requirement owner' (C.8.5). `approval` holds that name and date: 'Service Line Deputy Directors or Project Managers must obtain written approval from the OCIO requirements owner to tailor any IT policy requirement' (C.3). */
		:> annotatedElement : SysML::RequirementUsage;
		attribute comply : ITComplianceKind;
		attribute justification : String[0..1];
		attribute approval : String[0..1];
	}

	calc def ITComplianceRegister :> DocumentQueries::Query {
		doc /* An Appendix C compliance matrix generated from the model, in the columns of Tables C-1 to C-9. */
		in root : KerML::Root::Element;
		in depth : Integer default 16;
		DocumentQueries::Project(
			source = DocumentQueries::WhereMetadata(source = DocumentQueries::Descendants(source = root, maxDepth = depth), 'metadata' = "NPR7120_7::ITCompliance"),
			columns = (
				DocumentQueries::Column(name = "Table", path = "table"),
				DocumentQueries::Column(name = "Group", path = "group"),
				DocumentQueries::Column(name = "#", path = "number"),
				DocumentQueries::Column(name = "Mandatory Action", path = "type.documentation"),
				DocumentQueries::Column(name = "Product State", path = "productState"),
				DocumentQueries::Column(name = "Req Para #", path = "paragraphs"),
				DocumentQueries::Column(name = "Compliance?", path = "NPR7120_7::ITCompliance::comply"),
				DocumentQueries::Column(name = "Justification", path = "NPR7120_7::ITCompliance::justification"),
				DocumentQueries::Column(name = "Approval", path = "NPR7120_7::ITCompliance::approval")
			)
		)
	}
}
