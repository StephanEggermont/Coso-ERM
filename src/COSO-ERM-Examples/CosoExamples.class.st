Class {
	#name : 'CosoExamples',
	#superclass : 'Object',
	#category : 'COSO-ERM-Examples',
	#package : 'COSO-ERM-Examples'
}

{ #category : 'sample content' }
CosoExamples class >> addGovernanceAndCultureTo: enterprise [
	| board committee |
	board := enterprise addGovernanceBody: (CosoGovernanceBody new
		name: 'Board of Directors'; kind: #board; meetingFrequency: 'Quarterly'; yourself).
	board addMember: (enterprise personWithRole: 'CEO'); addMember: (enterprise personWithRole: 'CFO').
	board addResponsibility: 'Approve strategy and risk appetite'.
	board addResponsibility: 'Oversee management of enterprise risk'.
	committee := enterprise addGovernanceBody: (CosoGovernanceBody new
		name: 'Executive Risk Committee'; kind: #committee; meetingFrequency: 'Monthly'; yourself).
	committee addMember: (enterprise personWithRole: 'CRO'); addMember: (enterprise personWithRole: 'COO'); addMember: (enterprise personWithRole: 'CIO').
	committee addResponsibility: 'Review the risk portfolio and KRIs'.
	committee addResponsibility: 'Escalate risks outside appetite to the board'.
	enterprise addCoreValue: (CosoCoreValue new name: 'Safety first'; description: 'Nobody gets hurt.'; addBehaviour: 'Stop work when conditions are unsafe'; addBehaviour: 'Report near misses within 24 hours'; yourself).
	enterprise addCoreValue: (CosoCoreValue new name: 'Integrity'; description: 'We do what we say.'; addBehaviour: 'Challenge claims that cannot be evidenced'; yourself).
	enterprise addCoreValue: (CosoCoreValue new name: 'Sustainability'; description: 'Decisions favour long-term value.'; yourself).
	enterprise addCultureAssessment: (CosoCultureAssessment new
		name: 'Culture pulse (previous year)'; currentPosition: 2; desiredPosition: 3;
		assessedOn: (self date: 365); evidence: 'Employee survey'; yourself).
	enterprise addCultureAssessment: (CosoCultureAssessment new
		name: 'Culture pulse (latest)'; currentPosition: 3; desiredPosition: 3;
		assessedOn: (self date: 30); evidence: 'Employee survey and exit interviews'; yourself).
	enterprise addContextFactor: (CosoContextFactor new name: 'EU grid-connection reform'; dimension: #legal; outlook: #threat; implications: 'Longer lead times for new capacity'; yourself).
	enterprise addContextFactor: (CosoContextFactor new name: 'Falling solar module prices'; dimension: #economic; outlook: #opportunity; implications: 'Improves project returns'; yourself).
	enterprise addContextFactor: (CosoContextFactor new name: 'Rising cyber threat activity'; dimension: #technological; outlook: #threat; implications: 'Higher exposure for billing and SCADA'; yourself).
	enterprise addContextFactor: (CosoContextFactor new name: 'Consumer demand for green tariffs'; dimension: #social; outlook: #opportunity; implications: 'Growth in retail segment'; yourself)
]

{ #category : 'helpers' }
CosoExamples class >> addIndicatorTo: aRisk name: aName unit: aUnit direction: aDirection warning: aWarning critical: aCritical readings: aCollection [
	| kri |
	kri := CosoKeyRiskIndicator new
		name: aName; unitOfMeasure: aUnit; direction: aDirection;
		warningThreshold: aWarning; criticalThreshold: aCritical;
		owner: aRisk owner; frequency: 'Monthly'; yourself.
	aCollection doWithIndex: [ :m :i |
		kri record: m on: (self date: (aCollection size - i) * 30) ].
	^ aRisk addIndicator: kri
]

{ #category : 'sample content' }
CosoExamples class >> addOrganizationTo: enterprise [
	| group |
	group := enterprise addUnit: (CosoOrganizationalUnit new name: 'Helios Group'; level: #entity; yourself) under: nil.
	enterprise addUnit: (CosoOrganizationalUnit new name: 'Generation'; level: #division; yourself) under: group.
	enterprise addUnit: (CosoOrganizationalUnit new name: 'Retail'; level: #division; yourself) under: group.
	enterprise addUnit: (CosoOrganizationalUnit new name: 'Information Technology'; level: #function; yourself) under: group.
	enterprise addUnit: (CosoOrganizationalUnit new name: 'Finance'; level: #function; yourself) under: group.
	enterprise addPerson: (CosoPerson new name: 'Alex Morgan'; role: 'CEO'; unit: group; yourself).
	enterprise addPerson: (CosoPerson new name: 'Priya Nair'; role: 'CFO'; unit: (enterprise unitNamed: 'Finance'); yourself).
	enterprise addPerson: (CosoPerson new name: 'Sam Okafor'; role: 'CRO'; unit: group; yourself).
	enterprise addPerson: (CosoPerson new name: 'Jordan Lee'; role: 'COO'; unit: (enterprise unitNamed: 'Generation'); yourself).
	enterprise addPerson: (CosoPerson new name: 'Elena Rossi'; role: 'CIO'; unit: (enterprise unitNamed: 'Information Technology'); yourself).
	enterprise addPerson: (CosoPerson new name: 'Chris Walker'; role: 'Head of Retail'; unit: (enterprise unitNamed: 'Retail'); yourself).
	group head: (enterprise personWithRole: 'CEO').
	(enterprise unitNamed: 'Generation') head: (enterprise personWithRole: 'COO').
	(enterprise unitNamed: 'Retail') head: (enterprise personWithRole: 'Head of Retail').
	(enterprise unitNamed: 'Information Technology') head: (enterprise personWithRole: 'CIO').
	(enterprise unitNamed: 'Finance') head: (enterprise personWithRole: 'CFO')
]

{ #category : 'sample content' }
CosoExamples class >> addPrincipleAssessmentsTo: enterprise [
	| maturities cro |
	cro := enterprise personWithRole: 'CRO'.
	maturities := #(3 3 2 2 2 3 3 2 3 3 3 3 3 2 2 3 1 3 2 3).
	enterprise framework principles doWithIndex: [ :principle :i |
		| impl |
		impl := enterprise
			implementPrinciple: principle
			maturity: (maturities at: i)
			owner: cro
			evidence: #().
		(maturities at: i) <= 2 ifTrue: [ impl gaps: 'Practice not yet consistently documented or evidenced.' ] ].
	(enterprise implementationFor: (enterprise framework principleNumbered: 1)) evidence add: (enterprise governanceBodyNamed: 'Board of Directors').
	(enterprise implementationFor: (enterprise framework principleNumbered: 7)) evidence add: enterprise riskAppetite.
	(enterprise implementationFor: (enterprise framework principleNumbered: 14)) evidence add: enterprise portfolioView.
	(enterprise implementationFor: (enterprise framework principleNumbered: 20)) evidence addAll: enterprise reports
]

{ #category : 'sample content' }
CosoExamples class >> addReviewAndReportingTo: enterprise [
	| change |
	change := enterprise addChange: (CosoSubstantialChange new
		name: 'New EU grid-connection rules'; kind: #external; detectedOn: (self date: 60);
		response: 'Re-plan interconnection roadmap'; status: #responding; yourself).
	change affectedObjectives add: (enterprise objectiveMatching: '125 MW').
	enterprise addReview: (CosoPerformanceReview new
		name: 'Quarterly performance and risk review'; reviewedOn: (self date: 15);
		reviewer: (enterprise governanceBodyNamed: 'Executive Risk Committee');
		scope: #quarterly; conclusion: 'Capacity target at risk; hedge ratio trending toward warning level.';
		findings: (OrderedCollection with: 'Permitting pipeline is the main constraint on growth' with: 'Hedge ratio declined three months in a row');
		objectivesReviewed: enterprise objectives asOrderedCollection;
		yourself).
	enterprise addImprovementAction: (CosoImprovementAction new
		name: 'Automate hedge ratio alerts'; source: 'Winter price spike'; owner: (enterprise personWithRole: 'CFO');
		dueDate: (Date today addDays: 30); status: #inProgress; priority: #high; yourself).
	enterprise addImprovementAction: (CosoImprovementAction new
		name: 'Run restore test of billing platform'; source: 'Control testing'; owner: (enterprise personWithRole: 'CIO');
		dueDate: (self date: 10); status: #open; priority: #high; yourself).
	enterprise addReport: (CosoReport new
		name: 'Quarterly board risk report'; kind: #board; audience: 'Board of Directors'; frequency: 'Quarterly';
		preparedBy: (enterprise personWithRole: 'CRO'); lastIssuedOn: (self date: 20);
		topics: (OrderedCollection with: #risk with: #culture with: #performance); yourself).
	enterprise addReport: (CosoReport new
		name: 'Monthly KRI pack'; kind: #management; audience: 'Executive Risk Committee'; frequency: 'Monthly';
		preparedBy: (enterprise personWithRole: 'CRO'); lastIssuedOn: (self date: 5);
		topics: (OrderedCollection with: #risk with: #performance); yourself).
	enterprise addReport: (CosoReport new
		name: 'Annual sustainability and risk disclosure'; kind: #external; audience: 'Investors and regulators'; frequency: 'Annual';
		preparedBy: (enterprise personWithRole: 'CFO'); lastIssuedOn: (self date: 200);
		topics: (OrderedCollection with: #risk with: #performance); yourself).
	enterprise addInformationSystem: (CosoInformationSystem new
		name: 'GRC platform'; purpose: 'Risk register, assessments and control testing';
		owner: (enterprise personWithRole: 'CRO');
		dataSources: (OrderedCollection with: 'Risk workshops' with: 'Control test results');
		supportedPrinciples: (OrderedCollection with: (enterprise framework principleNumbered: 10) with: (enterprise framework principleNumbered: 18));
		yourself).
	enterprise addInformationSystem: (CosoInformationSystem new
		name: 'Data warehouse and BI'; purpose: 'Performance and KRI dashboards';
		owner: (enterprise personWithRole: 'CIO');
		dataSources: (OrderedCollection with: 'SCADA' with: 'Billing' with: 'Trading');
		supportedPrinciples: (OrderedCollection with: (enterprise framework principleNumbered: 18) with: (enterprise framework principleNumbered: 20));
		yourself)
]

{ #category : 'helpers' }
CosoExamples class >> addRiskTo: enterprise id: anId name: aName category: aCategoryName ownerRole: aRole unitName: aUnitName objectives: fragments inherent: inherentPair residual: residualPair [
	| risk |
	risk := CosoRisk new
		id: anId; name: aName; status: #responding;
		category: (enterprise categoryNamed: aCategoryName);
		owner: (enterprise personWithRole: aRole);
		unit: (enterprise unitNamed: aUnitName);
		identifiedOn: (self date: 200);
		yourself.
	fragments do: [ :f | risk addObjective: (enterprise objectiveMatching: f) ].
	risk assess: #inherent likelihood: inherentPair first impact: inherentPair last rationale: 'Before responses'.
	risk assess: #residual likelihood: residualPair first impact: residualPair last rationale: 'With current responses'.
	^ enterprise addRisk: risk
]

{ #category : 'sample content' }
CosoExamples class >> addRisksTo: enterprise [
	| r1 r2 r3 r4 r5 r6 r7 r8 cro |
	cro := enterprise personWithRole: 'CRO'.
	r1 := self addRiskTo: enterprise id: 'R01' name: 'Permitting delays slow capacity build-out' category: 'Strategic' ownerRole: 'COO' unitName: 'Generation' objectives: #('125 MW') inherent: #(4 4) residual: #(3 3).
	r1 cause: 'new grid-connection rules'; riskEvent: 'permits are delayed beyond 12 months'; consequence: 'annual capacity targets are missed'.
	r1 addResponse: (self response: #reduce name: 'Early engagement programme with permitting authorities' status: #inProgress owner: r1 owner controls: { self control: 'Permit pipeline review' kind: #detective automation: #manual effectiveness: #partial }).
	r1 addResponse: (self response: #share name: 'Joint ventures with local developers' status: #planned owner: r1 owner controls: #()).
	self addIndicatorTo: r1 name: 'Permits pending over 12 months' unit: 'count' direction: #higherIsWorse warning: 3 critical: 6 readings: #(2 3 5).
	r2 := self addRiskTo: enterprise id: 'R02' name: 'Wholesale price volatility erodes margin' category: 'Financial' ownerRole: 'CFO' unitName: 'Finance' objectives: #('EBITDA') inherent: #(5 4) residual: #(4 3).
	r2 cause: 'unhedged retail load'; riskEvent: 'wholesale prices spike'; consequence: 'margin falls below tolerance'.
	r2 addResponse: (self response: #reduce name: 'Forward hedging programme' status: #implemented owner: r2 owner controls: { self control: 'Hedge ratio monitoring' kind: #detective automation: #automated effectiveness: #effective }).
	r2 addResponse: (self response: #share name: 'Long-term power purchase agreements' status: #inProgress owner: r2 owner controls: #()).
	self addIndicatorTo: r2 name: 'Hedge ratio' unit: '%' direction: #lowerIsWorse warning: 75 critical: 60 readings: #(82 78 72).
	r2 recordEvent: (CosoRiskEvent new name: 'Winter price spike'; occurredOn: (self date: 90); actualImpact: 'EUR 2.1m unhedged loss'; rootCause: 'Hedge ratio below policy for two weeks'; lessonsLearned: 'Add automatic alerting on hedge ratio'; yourself).
	r3 := self addRiskTo: enterprise id: 'R03' name: 'Turbine supply chain disruption' category: 'Operational' ownerRole: 'COO' unitName: 'Generation' objectives: #('125 MW' 'availability') inherent: #(4 4) residual: #(3 3).
	r3 addResponse: (self response: #reduce name: 'Dual-source critical components' status: #inProgress owner: r3 owner controls: { self control: 'Supplier scorecards' kind: #detective automation: #manual effectiveness: #partial }).
	r3 addResponse: (self response: #accept name: 'Hold strategic spare parts' status: #implemented owner: r3 owner controls: #()).
	self addIndicatorTo: r3 name: 'Supplier on-time delivery' unit: '%' direction: #lowerIsWorse warning: 90 critical: 80 readings: #(93 88 85).
	r4 := self addRiskTo: enterprise id: 'R04' name: 'Ransomware attack on billing platform' category: 'Technology' ownerRole: 'CIO' unitName: 'Information Technology' objectives: #('NPS' 'EBITDA') inherent: #(4 5) residual: #(2 5).
	r4 cause: 'phishing and unpatched systems'; riskEvent: 'ransomware encrypts billing systems'; consequence: 'billing halts and customers are affected'.
	r4 addResponse: (self response: #reduce name: 'Network segmentation and EDR rollout' status: #inProgress owner: r4 owner controls: { self control: 'MFA enforced for all staff' kind: #preventive automation: #automated effectiveness: #effective . self control: 'Quarterly restore tests' kind: #detective automation: #manual effectiveness: #untested }).
	r4 addResponse: (self response: #share name: 'Cyber insurance' status: #implemented owner: r4 owner controls: #()).
	self addIndicatorTo: r4 name: 'Phishing click rate' unit: '%' direction: #higherIsWorse warning: 5 critical: 10 readings: #(3.1 4.6 6.2).
	r4 recordEvent: (CosoRiskEvent new name: 'Phishing campaign blocked by EDR'; kind: #nearMiss; occurredOn: (self date: 20); actualImpact: 'None'; lessonsLearned: 'EDR detection worked as designed'; yourself).
	r5 := self addRiskTo: enterprise id: 'R05' name: 'Data protection breach or non-compliance' category: 'Compliance' ownerRole: 'CIO' unitName: 'Retail' objectives: #('NPS') inherent: #(3 5) residual: #(2 3).
	r5 addResponse: (self response: #reduce name: 'Privacy-by-design reviews' status: #inProgress owner: cro controls: { self control: 'DPIA for new processing' kind: #preventive automation: #manual effectiveness: #effective }).
	r6 := self addRiskTo: enterprise id: 'R06' name: 'Workplace safety incident at wind site' category: 'Operational' ownerRole: 'COO' unitName: 'Generation' objectives: #('injury' 'availability') inherent: #(3 5) residual: #(2 4).
	r6 addResponse: (self response: #avoid name: 'Automatic work lock-out in high winds' status: #implemented owner: r6 owner controls: { self control: 'Wind-speed lock-out' kind: #preventive automation: #automated effectiveness: #effective }).
	r6 addResponse: (self response: #reduce name: 'Working-at-height training' status: #implemented owner: r6 owner controls: #()).
	self addIndicatorTo: r6 name: 'LTIFR' unit: 'per million hours' direction: #higherIsWorse warning: 0.7 critical: 1.0 readings: #(0.5 0.6 0.6).
	r6 recordEvent: (CosoRiskEvent new name: 'Minor injury during blade maintenance'; occurredOn: (self date: 110); actualImpact: '3 lost days'; rootCause: 'Procedure not followed'; yourself).
	r7 := self addRiskTo: enterprise id: 'R07' name: 'Customer churn to low-cost competitors' category: 'Strategic' ownerRole: 'Head of Retail' unitName: 'Retail' objectives: #('NPS') inherent: #(4 3) residual: #(3 3).
	r7 addResponse: (self response: #pursue name: 'Launch green-tariff product line' status: #planned owner: r7 owner controls: #()).
	r8 := self addRiskTo: enterprise id: 'R08' name: 'Reputational damage from unsupported green claims' category: 'Reputational' ownerRole: 'Head of Retail' unitName: 'Retail' objectives: #('NPS') inherent: #(3 4) residual: #(2 2).
	r8 addResponse: (self response: #reduce name: 'Marketing claims substantiation review' status: #implemented owner: cro controls: { self control: 'Claims sign-off by legal' kind: #preventive automation: #manual effectiveness: #effective })
]

{ #category : 'sample content' }
CosoExamples class >> addStrategyTo: enterprise [
	| growth digital safe |
	#('Strategic' 'Operational' 'Financial' 'Compliance' 'Technology' 'Reputational') do: [ :n |
		enterprise addRiskCategory: (CosoRiskCategory new name: n; yourself) ].
	enterprise riskAppetite
		statement: 'We accept higher risk in growth initiatives and low risk in safety, compliance and reputation.';
		approvedBy: (enterprise governanceBodyNamed: 'Board of Directors');
		approvedOn: (self date: 150).
	#( #('Strategic' #high) #('Operational' #moderate) #('Financial' #moderate)
		#('Compliance' #low) #('Technology' #moderate) #('Reputational' #low) ) do: [ :pair |
			enterprise riskAppetite addCategoryAppetite: (CosoCategoryAppetite new
				category: (enterprise categoryNamed: pair first);
				acceptableLevel: pair last;
				yourself) ].
	growth := enterprise addStrategy: (CosoStrategy new
		name: 'Grow renewable generation capacity'; timeHorizon: '2026-2029';
		rationale: 'Core to our vision and supported by falling technology costs.'; yourself).
	growth addAlternative: (CosoStrategyAlternative new name: 'Organic build-out'; expectedReturn: 'Medium'; riskProfile: 'Moderate'; selected: true; yourself).
	growth addAlternative: (CosoStrategyAlternative new name: 'Acquire existing portfolio'; expectedReturn: 'Medium'; riskProfile: 'High (integration and valuation)'; yourself).
	growth addAlternative: (CosoStrategyAlternative new name: 'Joint ventures only'; expectedReturn: 'Low'; riskProfile: 'Low'; yourself).
	digital := enterprise addStrategy: (CosoStrategy new
		name: 'Digital-first retail experience'; timeHorizon: '2026-2028';
		rationale: 'Lower cost to serve and higher loyalty.'; yourself).
	safe := enterprise addStrategy: (CosoStrategy new
		name: 'Operate safely and efficiently'; timeHorizon: 'Ongoing'; yourself).
	growth addObjective: (CosoBusinessObjective new
		name: 'Add 125 MW of new capacity per year'; measure: 'Capacity added'; unitOfMeasure: 'MW';
		target: 125; toleranceLow: 100; actual: 92;
		owner: (enterprise personWithRole: 'COO'); unit: (enterprise unitNamed: 'Generation'); yourself).
	growth addObjective: (CosoBusinessObjective new
		name: 'Fleet availability of at least 96 percent'; objectiveType: #operations; measure: 'Availability'; unitOfMeasure: '%';
		target: 96; toleranceLow: 94; actual: 95.2;
		owner: (enterprise personWithRole: 'COO'); unit: (enterprise unitNamed: 'Generation'); yourself).
	digital addObjective: (CosoBusinessObjective new
		name: 'Customer NPS of at least 45'; measure: 'Net promoter score'; unitOfMeasure: 'points';
		target: 45; toleranceLow: 40; actual: 47;
		owner: (enterprise personWithRole: 'Head of Retail'); unit: (enterprise unitNamed: 'Retail'); yourself).
	digital addObjective: (CosoBusinessObjective new
		name: 'EBITDA margin of at least 18 percent'; objectiveType: #financial; measure: 'EBITDA margin'; unitOfMeasure: '%';
		target: 18; toleranceLow: 16; actual: 17.1;
		owner: (enterprise personWithRole: 'CFO'); unit: (enterprise unitNamed: 'Finance'); yourself).
	safe addObjective: (CosoBusinessObjective new
		name: 'Lost-time injury frequency below 0.8'; objectiveType: #operations; measure: 'LTIFR'; unitOfMeasure: 'per million hours';
		target: 0.5; toleranceHigh: 0.8; actual: 0.6;
		owner: (enterprise personWithRole: 'COO'); unit: (enterprise unitNamed: 'Generation'); yourself)
]

{ #category : 'helpers' }
CosoExamples class >> control: aName kind: aKind automation: anAutomation effectiveness: anEffectiveness [
	^ CosoControl new
		name: aName; kind: aKind; automation: anAutomation;
		effectiveness: anEffectiveness; lastTestedOn: (self date: 40);
		frequency: 'Continuous'; yourself
]

{ #category : 'helpers' }
CosoExamples class >> date: anInteger [
	^ Date today subtractDays: anInteger
]

{ #category : 'helpers' }
CosoExamples class >> response: aType name: aName status: aStatus owner: aPerson controls: aCollection [
	| response |
	response := CosoRiskResponse new
		type: aType; name: aName; status: aStatus; owner: aPerson; yourself.
	aCollection do: [ :c | response addControl: c ].
	^ response
]

{ #category : 'entry point' }
CosoExamples class >> sampleEnterprise [
	| enterprise |
	enterprise := CosoEnterprise new
		name: 'Helios Energy Group';
		description: 'Integrated renewable power producer and retail energy supplier (fictional).';
		mission: 'Deliver reliable, affordable clean energy to our customers.';
		vision: 'A fully renewable energy system by 2040.';
		yourself.
	self addOrganizationTo: enterprise.
	self addGovernanceAndCultureTo: enterprise.
	self addStrategyTo: enterprise.
	self addRisksTo: enterprise.
	self addReviewAndReportingTo: enterprise.
	self addPrincipleAssessmentsTo: enterprise.
	^ enterprise
]
