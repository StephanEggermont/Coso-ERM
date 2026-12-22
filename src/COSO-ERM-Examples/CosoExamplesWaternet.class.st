Class {
	#name : 'CosoExamplesWaternet',
	#superclass : 'Object',
	#instVars : [
		'separation',
		'catalog',
		'zoneMap',
		'zoneOrder',
		'staff',
		'gd',
		'meldkamer',
		'entities',
		'copies'
	],
	#category : 'COSO-ERM-Examples',
	#package : 'COSO-ERM-Examples'
}

{ #category : 'entry points' }
CosoExamplesWaternet class >> separation [
	^ self new build
]

{ #category : 'build - enterprise' }
CosoExamplesWaternet >> addContextTo: anEnterprise key: aKey [
	#( #('Cbw and Wwke in force since 15 August 2026' #legal #threat 'Sector supervision, board accountability and staged incident reporting')
		#('Geopolitical and criminal threats to water infrastructure' #political #threat 'OT-targeted attacks on drinking water and water control')
		#('Climate: drought, heat and extreme rainfall' #environmental #threat 'Higher demand on OT availability during events')
		#('Digitalisation of water management (sensors, cloud analytics)' #technological #opportunity 'More connectivity into OT') ) do: [ :f |
			anEnterprise addContextFactor: (CosoContextFactor new
				name: f first; dimension: f second; outlook: f third; implications: f fourth; yourself) ].
	aKey = #combined ifFalse: [
		anEnterprise addContextFactor: (CosoContextFactor new
			name: 'Legal separation of Waternet from 1 January 2026'; dimension: #legal; outlook: #threat;
			implications: 'New entities need own governance, registrations, ISMS and service agreements for shared services'; yourself) ].
	aKey = #waternet ifTrue: [
		anEnterprise addContextFactor: (CosoContextFactor new
			name: 'Planned independent drinking water company'; dimension: #legal; outlook: #threat;
			implications: 'Designation, registration and contracts follow the service; sewerage and bridges and locks move to the municipality'; yourself) ]
]

{ #category : 'build - enterprise' }
CosoExamplesWaternet >> addGovernanceTo: anEnterprise key: aKey [
	(self governanceSpecs at: aKey) do: [ :g |
		| body |
		body := anEnterprise addGovernanceBody: (CosoGovernanceBody new
			name: g first; kind: g second; meetingFrequency: g third; yourself).
		g fourth do: [ :role | body addMember: (self personIn: anEnterprise role: role) ] ]
]

{ #category : 'build - programme' }
CosoExamplesWaternet >> addPrinciplesTo: anEnterprise key: aKey [
	| maturities |
	maturities := (Dictionary newFrom: {
		#combined -> #(3 3 3 2 2 3 3 2 3 3 3 3 3 2 2 3 2 3 3 3) .
		#waternet -> #(3 3 2 2 2 3 3 2 3 3 3 3 3 2 2 3 2 3 2 3) .
		#agv -> #(2 3 2 2 2 3 3 2 3 2 3 3 3 2 2 2 2 2 2 2) }) at: aKey.
	anEnterprise framework principles doWithIndex: [ :principle :i |
		anEnterprise
			implementPrinciple: principle maturity: (maturities at: i)
			owner: (self personIn: anEnterprise role: 'CISO') evidence: #() ]
]

{ #category : 'build - programme' }
CosoExamplesWaternet >> addProgrammeTo: anEnterprise key: aKey [
	| programme entity |
	entity := entities at: aKey.
	programme := CosoCyberProgramme new
		name: entity shortName, ' cyber programme';
		description: 'Requirements per regime mapped onto shared controls; zones, conduits and assets of the entity and the shared services it depends on.';
		yourself.
	anEnterprise cyberProgramme: programme.
	self addRegulationsTo: programme entity: entity key: aKey.
	self addRequirementsTo: programme key: aKey.
	copies := Dictionary new.
	(self zoneKeysFor: aKey) do: [ :k | copies at: k put: (programme addZone: (self zoneCopy: (zoneMap at: k))) ].
	self conduitRows do: [ :r |
		((copies includesKey: r first) and: [ copies includesKey: r second ]) ifTrue: [
			| conduit |
			conduit := CosoConduit new
				fromZone: (copies at: r first); toZone: (copies at: r second);
				encrypted: (r at: 4); slTarget: (r at: 5); slAchieved: (r at: 6);
				direction: (r at: 8); yourself.
			conduit protocols addAll: (r at: 3).
			(r at: 7) do: [ :k | conduit controls add: (catalog at: k) ].
			conduit name: conduit displayName.
			programme addConduit: conduit ] ]
]

{ #category : 'build - programme' }
CosoExamplesWaternet >> addRegulationsTo: aProgramme entity: anEntity key: aKey [
	| base cbw |
	base := self regulationBase.
	anEntity regimes do: [ :n |
		| spec reg |
		spec := base at: n.
		reg := CosoRegulation new
			name: n; kind: spec first; authority: spec second; version: spec third;
			applicability: spec fourth; applicabilityNote: spec fifth; yourself.
		n = 'BIO2' ifTrue: [ reg applicability: (aKey = #agv ifTrue: [ #mandatory ] ifFalse: [ #contractual ]) ].
		n = 'Cbw' ifTrue: [
			reg inForceSince: (Date year: 2026 month: 8 day: 15).
			reg applicabilityNote: reg applicabilityNote, (anEntity criticalEntity == true
				ifTrue: [ ' Critical entity under the Wwke, hence essential entity by operation of law.' ]
				ifFalse: [ ' Waterschappen are designated as essential entities in the Cbw.' ]) ].
		n = 'Wwke' ifTrue: [ reg inForceSince: (Date year: 2026 month: 8 day: 15) ].
		aProgramme addRegulation: reg ].
	cbw := aProgramme regulations detect: [ :r | r name = 'Cbw' ] ifNone: [ nil ].
	cbw ifNotNil: [
		cbw addReportingObligation: (CosoReportingObligation new
			name: 'Significant incident reporting (NIS2 Art. 23, Cbw)';
			trigger: 'Significant incident under the Cbw and the IenW regulation; thresholds for the water sectors to be confirmed.';
			recipients: 'Sector CSIRT and competent authority through the joint reporting point (to be confirmed per entity)';
			steps: (OrderedCollection new add: 'Early warning' -> 24; add: 'Incident notification' -> 72; add: 'Final report (about one month)' -> 720; yourself);
			yourself) ].
	(aProgramme regulations detect: [ :r | r name = 'Wwke' ] ifNone: [ nil ]) ifNotNil: [ :wwke |
		wwke addReportingObligation: (CosoReportingObligation new
			name: 'Significant incident notification (Wwke / CER)';
			trigger: 'Incident that significantly disrupts or could significantly disrupt the essential service, cyber or physical.';
			recipients: 'Competent authority under the Wwke (to be confirmed)';
			steps: (OrderedCollection new add: 'Initial notification' -> 24; add: 'Detailed report (about one month)' -> 720; yourself);
			yourself) ]
]

{ #category : 'build - programme' }
CosoExamplesWaternet >> addRequirementsTo: aProgramme key: aKey [
	| extras cbw |
	extras := self splitExtraControls.
	CosoExamplesRET new requirementSpecs do: [ :s |
		| reg |
		reg := aProgramme regulations detect: [ :r | r name = s first ] ifNone: [ nil ].
		(reg notNil and: [ (s first = 'Cbw' and: [ s second beginsWith: 'IenW' ]) not ]) ifTrue: [
			| requirement keys |
			requirement := CosoRequirement new
				name: s third; reference: s second; theme: s fourth; yourself.
			keys := (s at: 5) collect: [ :k | k = #ocppSec ifTrue: [ #otCrypto ] ifFalse: [ k ] ].
			aKey = #combined ifFalse: [ keys := keys , (extras at: s second ifAbsent: [ #() ]) ].
			keys do: [ :k | requirement addControl: (catalog at: k) ].
			s size > 5 ifTrue: [ requirement assertedStatus: (s at: 6) ].
			reg addRequirement: requirement ] ].
	cbw := aProgramme regulations detect: [ :r | r name = 'Cbw' ] ifNone: [ nil ].
	cbw ifNotNil: [
		| requirement |
		requirement := CosoRequirement new
			name: 'Sector-specific duty-of-care provisions of the IenW regulation for drinking water, waste water and waterschappen, to be mapped line by line';
			reference: 'IenW (water sectors)'; theme: #riskManagement; yourself.
		#(isms vulnMgmt otPatch indFw otDmz pim immutable) do: [ :k | requirement addControl: (catalog at: k) ].
		cbw addRequirement: requirement ]
]

{ #category : 'build - enterprise' }
CosoExamplesWaternet >> addRiskRow: r to: anEnterprise key: aKey [
	| risk owner controls |
	owner := self personIn: anEnterprise role: (r at: 5).
	risk := CosoRisk new
		id: (r at: 2); name: (r at: 3);
		category: (anEnterprise categoryNamed: (r at: 4));
		owner: owner; unit: owner unit; status: #responding;
		identifiedOn: (CosoExamples date: 200);
		cause: (r at: 9); riskEvent: (r at: 10); consequence: (r at: 11);
		yourself.
	(r at: 6) do: [ :fragment |
		(anEnterprise objectives detect: [ :o | o name includesSubstring: fragment ] ifNone: [ nil ])
			ifNotNil: [ :o | risk addObjective: o ] ].
	risk assess: #inherent likelihood: (r at: 7) first impact: (r at: 7) last rationale: 'Before responses'.
	risk assess: #residual likelihood: (r at: 8) first impact: (r at: 8) last rationale: 'With current responses'.
	controls := ((r at: 12) , (aKey = #combined ifTrue: [ #() ] ifFalse: [ r at: 13 ])) collect: [ :k | catalog at: k ].
	risk addResponse: (CosoExamples response: #reduce name: (r at: 14) status: #inProgress owner: owner controls: controls).
	(r at: 15) do: [ :zk |
		(copies at: zk ifAbsent: [ nil ]) ifNotNil: [ :z | z addRisk: risk ] ].
	anEnterprise addRisk: risk
]

{ #category : 'build - enterprise' }
CosoExamplesWaternet >> addRisksTo: anEnterprise key: aKey [
	| tags |
	tags := self tagsFor: aKey.
	(self riskRowsA , self riskRowsB) do: [ :r |
		(r first includesAny: tags) ifTrue: [ self addRiskRow: r to: anEnterprise key: aKey ] ]
]

{ #category : 'build - programme' }
CosoExamplesWaternet >> addSeparationActionsTo: anEnterprise key: aKey [
	| actions |
	aKey = #combined ifTrue: [ ^ self ].
	anEnterprise addChange: (CosoSubstantialChange new
		name: 'Legal separation of Waternet on 1 January 2026'; kind: #internal;
		detectedOn: (Date year: 2026 month: 1 day: 1);
		response: 'Own governance, own cyber duties, service agreements for shared services'; status: #responding; yourself).
	aKey = #waternet ifTrue: [
		anEnterprise addChange: (CosoSubstantialChange new
			name: 'Planned: independent drinking water company; sewerage and bridges and locks return to Gemeente Amsterdam';
			kind: #internal; response: 'Governance study, successor designation and registration, contracts and staff transfer'; status: #assessed; yourself) ].
	actions := aKey = #waternet
		ifTrue: [ #( #('Service agreement with security schedule for ICT and control room delivered to AGV' 45 #high)
			#('Reporting RACI for incidents in shared systems (Cbw and Wwke)' 30 #high)
			#('Board approval of cyber measures by the three directors (Cbw art. 24)' 60 #high)
			#('Plan transfer of designation, registration and ISMS scope to the future drinking water company' 180 #medium)
			#('Access agreement and screening for staff employed by AGV working in shared services' 40 #high) ) ]
		ifFalse: [ #( #('Register AGV as Cbw entity and set up reporting contacts (CSIRT route to be confirmed)' 30 #high)
			#('Board approval of cyber measures by the dagelijks bestuur (Cbw art. 24)' 60 #high)
			#('Own ISMS and CISO independent of the ICT provider' 90 #medium)
			#('Exit plan and shadow capability for ICT services delivered by Waternet' 150 #medium)
			#('Confirm Wwke designation status for treatment and water-system tasks' 45 #medium) ) ].
	actions do: [ :a |
		anEnterprise addImprovementAction: (CosoImprovementAction new
			name: a first; source: 'Legal separation'; owner: (self personIn: anEnterprise role: 'CISO');
			dueDate: (Date today addDays: a second); status: #inProgress; priority: a third; yourself) ]
]

{ #category : 'build - enterprise' }
CosoExamplesWaternet >> addStrategyAndObjectivesTo: anEnterprise key: aKey [
	| tags |
	tags := self tagsFor: aKey.
	#('Strategic' 'Operational' 'Financial' 'Compliance' 'Technology (IT and Cloud)' 'Operational Technology' 'Third party' 'Reputational') do: [ :n |
		anEnterprise addRiskCategory: (CosoRiskCategory new name: n; yourself) ].
	anEnterprise riskAppetite statement: 'Low appetite for risks to public health, water safety, OT availability and compliance.'.
	(self appetiteSpecs at: aKey) do: [ :pair |
		anEnterprise riskAppetite addCategoryAppetite: (CosoCategoryAppetite new
			category: (anEnterprise categoryNamed: pair first); acceptableLevel: pair last; yourself) ].
	self objectiveRows do: [ :r |
		(r first includesAny: tags) ifTrue: [
			| strategy |
			strategy := anEnterprise strategies
				detect: [ :s | s name = r second ]
				ifNone: [ anEnterprise addStrategy: (CosoStrategy new name: r second; yourself) ].
			strategy addObjective: (CosoBusinessObjective new
				name: r third; measure: r fourth; unitOfMeasure: r fifth;
				target: (r at: 6); toleranceLow: (r at: 7); toleranceHigh: (r at: 8); actual: (r at: 9);
				owner: (self personIn: anEnterprise role: (r at: 10)); yourself) ] ]
]

{ #category : 'build - enterprise' }
CosoExamplesWaternet >> addUnitsAndPeopleTo: anEnterprise key: aKey [
	| unitMap root |
	unitMap := Dictionary new.
	(self unitSpecs at: aKey) do: [ :u |
		| unit |
		unit := CosoOrganizationalUnit new name: u first; level: u second; yourself.
		unitMap at: u first put: unit.
		anEnterprise addUnit: unit under: (u third ifNotNil: [ :p | unitMap at: p ]) ].
	root := anEnterprise units first.
	aKey = #agv ifFalse: [
		root children add: gd.
		anEnterprise units add: gd; add: meldkamer ].
	(self peopleSpecs at: aKey) do: [ :p |
		anEnterprise addPerson: (CosoPerson new
			name: p first; role: p second; unit: (unitMap at: p third ifAbsent: [ gd ]); yourself) ].
	staff do: [ :s |
		(aKey = #combined or: [ s second = aKey ]) ifTrue: [ anEnterprise addPerson: s first ] ].
	root head: anEnterprise people first
]

{ #category : 'build - enterprise tables' }
CosoExamplesWaternet >> appetiteSpecs [
	^ Dictionary newFrom: {
		#combined -> #( #('Strategic' #moderate) #('Operational' #low) #('Financial' #moderate) #('Compliance' #low) #('Technology (IT and Cloud)' #moderate) #('Operational Technology' #low) #('Third party' #moderate) #('Reputational' #low) ) .
		#waternet -> #( #('Strategic' #moderate) #('Operational' #low) #('Financial' #moderate) #('Compliance' #low) #('Technology (IT and Cloud)' #moderate) #('Operational Technology' #low) #('Third party' #moderate) #('Reputational' #low) ) .
		#agv -> #( #('Strategic' #moderate) #('Operational' #moderate) #('Financial' #moderate) #('Compliance' #low) #('Technology (IT and Cloud)' #moderate) #('Operational Technology' #low) #('Third party' #low) #('Reputational' #low) ) }
]

{ #category : 'build - zones and assets' }
CosoExamplesWaternet >> assetRows [
	^ {
	{ #dwTreat . 'Treatment plant PLCs' . #plc . #supported . #maintenanceWindowOnly . 4 . 'Vendor-qualified updates during planned shutdowns.' . #(indFw) } .
	{ #dwTreat . 'Dosing and disinfection controllers' . #plc . #endOfSale . #notPatchable . 2 . 'Safety-certified; replacement planned.' . #(indFw sisFallback) } .
	{ #dwDist . 'Remote pumping station RTUs' . #rtu . #endOfSale . #notPatchable . 9 . nil . #() } .
	{ #dwDist . 'Reservoir level telemetry' . #fieldDevice . #supported . #maintenanceWindowOnly . 1 . 'Updated during inspections.' . #() } .
	{ #dwAwd . 'Infiltration pump controllers' . #plc . #supported . #maintenanceWindowOnly . 2 . 'Seasonal maintenance windows.' . #() } .
	{ #sewer . 'Sewer pumping station RTUs' . #rtu . #endOfLife . #notPatchable . 21 . nil . #() } .
	{ #bridges . 'Bridge and lock control PLCs' . #plc . #supported . #maintenanceWindowOnly . 3 . 'Updated after safety re-validation.' . #(sisFallback) } .
	{ #wwtp . 'Wastewater plant SCADA servers' . #server . #supported . #maintenanceWindowOnly . 11 . 'Planned plant maintenance.' . #(allowlist) } .
	{ #waterSys . 'Remote pumping station and weir RTUs' . #rtu . #endOfSale . #notPatchable . 14 . nil . #() } .
	{ #waterSys . 'Cellular and radio gateways' . #gateway . #supported . #online . 1 . nil . #() } .
	{ #flood . 'Dike and water-level sensors (LTE-M)' . #fieldDevice . #supported . #online . 0 . nil . #() } .
	{ #ctrlRoom . 'Control room SCADA servers' . #server . #supported . #maintenanceWindowOnly . 6 . 'Vendor-qualified patching.' . #(allowlist) } .
	{ #ctrlRoom . 'Operator HMIs' . #hmi . #endOfLife . #notPatchable . 33 . 'Legacy HMI needed for an old RTU protocol; isolated with allowlisting.' . #(allowlist indFw) } .
	{ #otEng . 'Shared engineering workstations' . #engineeringWorkstation . #supported . #maintenanceWindowOnly . 5 . 'Qualified patch cycle.' . #(allowlist) } .
	{ #dmz . 'Industrial firewalls' . #firewall . #supported . #online . 0 . nil . #() } .
	{ #dmz . 'PAM jump hosts' . #server . #supported . #online . 0 . nil . #() } .
	{ #dmz . 'OT NDR sensors' . #sensor . #supported . #online . 0 . nil . #() } .
	{ #corpIt . 'Domain controllers' . #server . #supported . #online . 2 . nil . #() } .
	{ #corpIt . 'Entra Connect server (Tier 0)' . #server . #supported . #online . 0 . nil . #() } .
	{ #m365 . 'Entra ID and Microsoft 365 tenant' . #identityProvider . #supported . #online . 0 . nil . #() . #m365 } .
	{ #azure . 'Azure subscriptions (platform and workloads)' . #paas . #supported . #online . 0 . nil . #() . #azure } .
	{ #billing . 'Billing and levies application' . #server . #supported . #maintenanceWindowOnly . 7 . 'Updated outside financial closing windows.' . #() } .
	{ #vendor . 'Vendor laptops and remote service tools' . #endpoint . #supported . #online . 0 . nil . #() . #external } }
]

{ #category : 'build' }
CosoExamplesWaternet >> build [
	catalog := Dictionary new.
	zoneMap := Dictionary new.
	zoneOrder := OrderedCollection new.
	entities := Dictionary new.
	self buildCatalog.
	self buildSharedStaff.
	self buildSharedZones.
	self buildSharedAssets.
	self buildEntities.
	#(combined waternet agv) do: [ :k | self buildEnterpriseFor: k ].
	self buildConfigurations.
	^ separation
]

{ #category : 'build - controls and shared staff' }
CosoExamplesWaternet >> buildCatalog [
	| specs |
	specs := CosoExamplesRET new controlSpecs reject: [ :s | s first = #ocppSec ].
	specs , self waterControlSpecs do: [ :s |
		catalog at: s first put: (CosoControl new
			name: s second; kind: s third; automation: s fourth; effectiveness: s fifth;
			frequency: 'Continuous'; lastTestedOn: (CosoExamples date: 45); yourself) ]
]

{ #category : 'build - configurations' }
CosoExamplesWaternet >> buildConfigurations [
	| c0 c1 c2 combined waternet agv dw amsterdam allLines |
	combined := entities at: #combined.
	waternet := entities at: #waternet.
	agv := entities at: #agv.
	dw := entities at: #dwCompany.
	amsterdam := entities at: #amsterdam.
	allLines := #(drinkwater riolering bruggenSluizen waterschap).
	separation := CosoSeparationProgramme new
		name: 'Waternet separation programme';
		description: 'Integrated Waternet, the legal split of 1 Jan 2026 with shared services under service agreements, and the planned target.';
		yourself.
	c0 := CosoOrgConfiguration new name: 'C0 Integrated Waternet (2006 - 31 Dec 2025)'; effectiveFrom: (Date year: 2006 month: 1 day: 1); status: #historical; yourself.
	c1 := CosoOrgConfiguration new name: 'C1 Legally separated, shared services under SLA'; effectiveFrom: (Date year: 2026 month: 1 day: 1); status: #current; yourself.
	c2 := CosoOrgConfiguration new name: 'C2 Target: independent drinking water company'; status: #planned; yourself.
	c0 addEntity: combined.
	allLines do: [ :l | c0 mapLine: l to: combined ].
	c1 addEntity: waternet; addEntity: agv.
	#(drinkwater riolering bruggenSluizen) do: [ :l | c1 mapLine: l to: waternet ].
	c1 mapLine: #waterschap to: agv.
	c2 addEntity: dw; addEntity: amsterdam; addEntity: agv.
	c2 mapLine: #drinkwater to: dw.
	c2 mapLine: #riolering to: amsterdam.
	c2 mapLine: #bruggenSluizen to: amsterdam.
	c2 mapLine: #waterschap to: agv.
	self singleLineZones do: [ :assoc |
		| zone line |
		zone := zoneMap at: assoc key.
		line := assoc value.
		c0 allocate: zone owner: combined lines: { line } arrangement: #internal note: 'Run by the integrated organisation'.
		c1 allocate: zone owner: (c1 entityFor: line) lines: { line } arrangement: #internal note: nil.
		c2 allocate: zone owner: (c2 entityFor: line) lines: { line }
			arrangement: (line = #waterschap ifTrue: [ #internal ] ifFalse: [ #transfer ])
			note: (line = #waterschap ifTrue: [ nil ] ifFalse: [ 'Moves with the service to the successor entity' ]) ].
	self sharedRows do: [ :r |
		| subject |
		subject := self subjectFor: r first key: r second.
		c0 allocate: subject owner: combined lines: allLines arrangement: #internal note: 'Shared across all four business lines within one organisation'.
		c1 allocate: subject owner: waternet lines: allLines arrangement: (r at: 3) note: (r at: 4).
		c2 allocate: subject owner: nil lines: allLines arrangement: (r at: 5) note: (r at: 6) ].
	staff do: [ :s |
		c0 allocate: s first owner: combined lines: (s at: 3) arrangement: #internal note: 'Placed in Gemeenschappelijke diensten'.
		c1 allocate: s first owner: (entities at: (s at: 2)) lines: (s at: 3) arrangement: (s at: 4) note: (s at: 5).
		c2 allocate: s first owner: nil lines: (s at: 3) arrangement: #undecided note: 'Employer depends on the allocation of the shared services' ].
	separation addConfiguration: c0; addConfiguration: c1; addConfiguration: c2
]

{ #category : 'build - enterprise' }
CosoExamplesWaternet >> buildEnterpriseFor: aKey [
	| enterprise entity |
	entity := entities at: aKey.
	enterprise := CosoEnterprise new
		name: entity name;
		description: entity notes;
		mission: 'Provide safe, reliable water services for the region.';
		vision: 'A water-resilient region.';
		yourself.
	entity enterprise: enterprise.
	self addUnitsAndPeopleTo: enterprise key: aKey.
	self addGovernanceTo: enterprise key: aKey.
	self addContextTo: enterprise key: aKey.
	self addProgrammeTo: enterprise key: aKey.
	self addStrategyAndObjectivesTo: enterprise key: aKey.
	self addRisksTo: enterprise key: aKey.
	self finishEnterprise: enterprise key: aKey.
	self addSeparationActionsTo: enterprise key: aKey.
	self addPrinciplesTo: enterprise key: aKey
]

{ #category : 'build - entities' }
CosoExamplesWaternet >> buildEntities [
	| all some |
	all := #('NIS2' 'Cbw' 'Wwke' 'IEC 62443' 'ISO 27001' 'BIO2').
	some := #('NIS2' 'Cbw' 'IEC 62443' 'ISO 27001' 'BIO2').
	self newEntity: #combined name: 'Stichting Waternet (integrated until 31 Dec 2025)' short: 'Waternet (integrated)' form: #stichting sector: #drinkwater critical: true
		supervisor: 'To be confirmed (sector supervisor and CSIRT per the NCSC referral tree)' regimes: all
		notes: 'Retrospective baseline: the Cbw and Wwke only came into force on 15 Aug 2026, after the legal split. Shows the regime as if the integrated organisation had been in scope. Executed tasks for Gemeente Amsterdam and Waterschap AGV (about 60 and 40 percent).'.
	self newEntity: #waternet name: 'Waternet (Amsterdam municipal tasks, since 1 Jan 2026)' short: 'Waternet' form: #stichting sector: #drinkwater critical: true
		supervisor: 'To be confirmed (sector supervisor and CSIRT per the NCSC referral tree)' regimes: all
		notes: 'Remains temporarily responsible for drinking water, sewerage and bridges and locks. Still delivers ICT services and the control room to the waterschap under service agreements. Three equal directors.'.
	self newEntity: #agv name: 'Waterschap Amstel, Gooi en Vecht' short: 'AGV' form: #waterschap sector: #overheid critical: nil
		supervisor: 'To be confirmed under the IenW regulation; CSIRT CERT-WM for waterschappen per the NCSC referral tree' regimes: some
		notes: 'Waterschappen are essential entities under the Cbw. Wwke designation status to be confirmed. Own organisation since 1 Jan 2026, dependent on Waternet for ICT and the control room.'.
	self newEntity: #dwCompany name: 'Independent drinking water company (planned)' short: 'Drinkwaterbedrijf' form: #toBeDecided sector: #drinkwater critical: nil
		supervisor: 'To be confirmed' regimes: all
		notes: 'Planned next phase after a governance study. Expected to need its own designation or transfer of the Wwke designation, Cbw registration, board approval and ISMS scope; to be confirmed with the authorities.'.
	self newEntity: #amsterdam name: 'Gemeente Amsterdam (sewerage, bridges and locks; planned)' short: 'Gemeente Amsterdam' form: #gemeente sector: #overheid critical: nil
		supervisor: 'To be confirmed' regimes: some
		notes: 'Sewerage and water management tasks are planned to return to the municipality. Municipalities are essential entities in sector Overheid; BIO2 applies.'
]

{ #category : 'build - zones and assets' }
CosoExamplesWaternet >> buildSharedAssets [
	self assetRows do: [ :r |
		| zone asset |
		zone := zoneMap at: r first.
		asset := CosoAsset new
			name: (r at: 2); kind: (r at: 3); lifecycle: (r at: 4); patchPolicy: (r at: 5);
			knownVulnerabilities: (r at: 6); patchJustification: (r at: 7); yourself.
		(r at: 8) do: [ :k | asset compensatingControls add: (catalog at: k) ].
		asset hosting: ((r size > 8)
			ifTrue: [ r at: 9 ]
			ifFalse: [ (#(ot dmz) includes: zone domain) ifTrue: [ #field ] ifFalse: [ #onPrem ] ]).
		zone addAsset: asset ]
]

{ #category : 'build - controls and shared staff' }
CosoExamplesWaternet >> buildSharedStaff [
	gd := CosoOrganizationalUnit new name: 'Gemeenschappelijke diensten'; level: #function; yourself.
	meldkamer := CosoOrganizationalUnit new name: 'Meldkamer'; level: #function; yourself.
	gd addChild: meldkamer.
	staff := OrderedCollection new.
	#( #('Rutger Visser' 'IT Architect' #waternet #(drinkwater riolering bruggenSluizen waterschap) #seconded 'Designs the shared platforms')
		#('Sanne Mulder' 'Cloud Engineer' #agv #(drinkwater riolering bruggenSluizen waterschap) #noAgreement 'Employed by AGV; privileged in the shared tenant and Azure; no access agreement')
		#('Joost Bakker' 'OT Network Engineer' #waternet #(drinkwater riolering bruggenSluizen) #internal 'Works on Waternet OT networks only')
		#('Fatima El Idrissi' 'SCADA Engineer' #agv #(waterschap drinkwater) #noAgreement 'Employed by AGV; maintains SCADA of a drinking-water site')
		#('Lars Janssen' 'Identity and Access Engineer' #waternet #(drinkwater riolering bruggenSluizen waterschap) #seconded 'Runs identity for all lines')
		#('Noor Smits' 'SOC Analyst' #agv #(drinkwater riolering bruggenSluizen waterschap) #seconded 'Monitors all lines from the shared SOC')
		#('Bram Peters' 'Database Administrator' #waternet #(drinkwater riolering waterschap) #seconded 'Administers billing and levy databases')
		#('Iris Vermeer' 'Service Desk Lead' #agv #(drinkwater riolering bruggenSluizen waterschap) #seconded 'Leads the shared service desk') ) do: [ :s |
			| person |
			person := CosoPerson new name: s first; role: s second; unit: gd; yourself.
			staff add: { person . s third . s fourth . s fifth . s sixth } ]
]

{ #category : 'build - zones and assets' }
CosoExamplesWaternet >> buildSharedZones [
	self zoneRows do: [ :r |
		| zone |
		zone := CosoNetworkZone new
			name: (r at: 2); purdueLevel: (r at: 3); domain: (r at: 4); slTarget: (r at: 5);
			criticality: (r at: 7); description: (r at: 8); yourself.
		(r at: 6) ifNotNil: [ :fr | zone frVector: fr ].
		(r at: 9) do: [ :k | zone addControl: (catalog at: k) ].
		zoneMap at: (r at: 1) put: zone.
		zoneOrder add: (r at: 1) ]
]

{ #category : 'accessing' }
CosoExamplesWaternet >> catalog [
	^ catalog
]

{ #category : 'accessing' }
CosoExamplesWaternet >> catalog: anObject [
	catalog := anObject
]

{ #category : 'build - zones and assets' }
CosoExamplesWaternet >> conduitRows [
	^ {
	{ #corpIt . #dmz . #('HTTPS' 'RDP through PAM jump host') . true . 3 . 2 . #(indFw otDmz) . #bidirectional } .
	{ #dmz . #ctrlRoom . #('OPC UA' 'Syslog') . true . 3 . 2 . #(indFw otLogging) . #bidirectional } .
	{ #dmz . #otEng . #('SMB patch staging' 'RDP') . true . 3 . 2 . #(indFw otPatch) . #bidirectional } .
	{ #ctrlRoom . #dwTreat . #('Modbus/TCP' 'EtherNet/IP') . false . 3 . 1 . #(indFw otNdr) . #bidirectional } .
	{ #ctrlRoom . #dwDist . #('DNP3 or IEC 60870-5-104 over private APN') . false . 3 . 1 . #(otCrypto) . #bidirectional } .
	{ #ctrlRoom . #dwAwd . #('IEC 60870-5-104 over leased line') . false . 3 . 1 . #() . #bidirectional } .
	{ #ctrlRoom . #sewer . #('Telemetry over cellular') . false . 2 . 1 . #(otCrypto) . #bidirectional } .
	{ #ctrlRoom . #bridges . #('Proprietary bridge control protocol') . false . 3 . 1 . #(indFw) . #bidirectional } .
	{ #ctrlRoom . #wwtp . #('OPC UA' 'Modbus/TCP') . true . 3 . 2 . #(indFw) . #bidirectional } .
	{ #ctrlRoom . #waterSys . #('IEC 60870-5-104 over radio and cellular') . false . 3 . 1 . #(otCrypto) . #bidirectional } .
	{ #ctrlRoom . #flood . #('MQTT over LTE-M') . true . 2 . 2 . #(otCrypto) . #bidirectional } .
	{ #vendor . #dmz . #('IPsec to PAM broker' 'HTTPS') . true . 3 . 2 . #(vendorAccess otDmz) . #bidirectional } .
	{ #corpIt . #m365 . #('Entra Connect or Cloud Sync' 'HTTPS') . true . nil . nil . #(caBaseline pim) . #bidirectional } .
	{ #corpIt . #azure . #('ExpressRoute or site-to-site VPN') . true . nil . nil . #(azNet) . #bidirectional } .
	{ #corpIt . #billing . #('HTTPS' 'SQL') . true . nil . nil . #(nac) . #bidirectional } .
	{ #dwAwd . #wrk . #('Leased line to WRK') . false . 3 . 1 . #() . #bidirectional } }
]

{ #category : 'accessing' }
CosoExamplesWaternet >> copies [
	^ copies
]

{ #category : 'accessing' }
CosoExamplesWaternet >> copies: anObject [
	copies := anObject
]

{ #category : 'accessing' }
CosoExamplesWaternet >> entities [
	^ entities
]

{ #category : 'accessing' }
CosoExamplesWaternet >> entities: anObject [
	entities := anObject
]

{ #category : 'build - enterprise' }
CosoExamplesWaternet >> finishEnterprise: anEnterprise key: aKey [
	| programme entity |
	entity := entities at: aKey.
	programme := anEnterprise cyberProgramme.
	(anEnterprise objectives detect: [ :o | o name includesSubstring: 'readiness' ] ifNone: [ nil ])
		ifNotNil: [ :o | o actual: entity readinessPercent ].
	(anEnterprise objectives detect: [ :o | o name includesSubstring: 'target security level' ] ifNone: [ nil ])
		ifNotNil: [ :o | o actual: ((programme iacsZones select: [ :z | z gap <= 0 ]) size / programme iacsZones size * 100) rounded ].
	(anEnterprise risks detect: [ :r | r id = 'R07' or: [ r id = 'R08' ] ] ifNone: [ nil ]) ifNotNil: [ :r |
		CosoExamples addIndicatorTo: r name: 'OT assets without documented patch exception' unit: 'count'
			direction: #higherIsWorse warning: 1 critical: 5
			readings: { 8 . 5 . programme undocumentedExceptions size } ].
	(anEnterprise risks detect: [ :r | r id = 'R04' ] ifNone: [ nil ]) ifNotNil: [ :r |
		CosoExamples addIndicatorTo: r name: 'Cross-entity privileged accounts without access agreement' unit: 'count'
			direction: #higherIsWorse warning: 1 critical: 3 readings: #(4 3 2) ].
	(anEnterprise risks detect: [ :r | r id = 'R13' ] ifNone: [ nil ]) ifNotNil: [ :r |
		CosoExamples addIndicatorTo: r name: 'Shared-system incidents with unclear reporting entity' unit: 'count'
			direction: #higherIsWorse warning: 1 critical: 2 readings: #(2 1 1) ]
]

{ #category : 'accessing' }
CosoExamplesWaternet >> gd [
	^ gd
]

{ #category : 'accessing' }
CosoExamplesWaternet >> gd: anObject [
	gd := anObject
]

{ #category : 'build - enterprise tables' }
CosoExamplesWaternet >> governanceSpecs [
	^ Dictionary newFrom: {
		#combined -> { { 'Bestuur Stichting Waternet (principals represented)' . #board . 'Monthly' . #('Director Drinking Water' 'Director Sewerage' 'Director Water Authority') } . { 'Security Steering Committee' . #committee . 'Monthly' . #('CISO' 'CIO' 'OT Security Manager' 'Head of Control Room') } } .
		#waternet -> { { 'Raad van Bestuur (three equal directors)' . #board . 'Weekly' . #('Director Drinking Water' 'Director Sewerage' 'Director Water Management') } . { 'Security Steering Committee' . #committee . 'Monthly' . #('CISO' 'CIO' 'OT Security Manager' 'Head of Control Room') } } .
		#agv -> { { 'Dagelijks bestuur' . #board . 'Weekly' . #('Director Water Authority') } . { 'Security Steering Committee' . #committee . 'Monthly' . #('CISO' 'OT Security Manager' 'IT Service Manager') } } }
]

{ #category : 'accessing' }
CosoExamplesWaternet >> meldkamer [
	^ meldkamer
]

{ #category : 'accessing' }
CosoExamplesWaternet >> meldkamer: anObject [
	meldkamer := anObject
]

{ #category : 'build - entities' }
CosoExamplesWaternet >> newEntity: aKey name: aName short: aShort form: aForm sector: aSector critical: aCritical supervisor: aSupervisor regimes: someRegimes notes: aString [
	| e |
	e := CosoLegalEntity new
		name: aName; shortName: aShort; legalForm: aForm; sector: aSector;
		criticalEntity: aCritical; supervisor: aSupervisor; notes: aString; yourself.
	e regimes addAll: someRegimes.
	entities at: aKey put: e.
	^ e
]

{ #category : 'build - enterprise tables' }
CosoExamplesWaternet >> objectiveRows [
	^ {
	{ #(dw) . 'Safe and reliable drinking water' . 'No drinking water quality incident caused by control systems' . 'Cyber-caused quality incidents' . 'count' . 0 . nil . 0 . 0 . 'Director Drinking Water' } .
	{ #(dw) . 'Safe and reliable drinking water' . 'No cyber-related supply interruption' . 'Cyber-caused supply interruptions' . 'count' . 0 . nil . 0 . 0 . 'Director Drinking Water' } .
	{ #(sew) . 'Reliable sewerage and water management' . 'No cyber-caused sewage overflow' . 'Cyber-caused overflows' . 'count' . 0 . nil . 0 . 0 . 'Director Sewerage' } .
	{ #(wm) . 'Reliable sewerage and water management' . 'Movable bridges and locks operated without unsafe control events' . 'Unsafe control events' . 'count' . 0 . nil . 0 . 0 . 'Director Water Management' } .
	{ #(agv) . 'Safe water system and flood protection' . 'Keep water-level compliance within target bands during events' . 'Water-level compliance' . '%' . 99 . 97 . nil . 98.2 . 'Director Water Authority' } .
	{ #(shared provider client) . 'Cyber-resilient operations' . 'Requirement readiness of at least 90 percent for all mandatory regimes' . 'Readiness' . '%' . 90 . 80 . nil . nil . 'CISO' } .
	{ #(shared provider client) . 'Cyber-resilient operations' . 'All IEC 62443 zones at target security level' . 'Zones at SL-T' . '%' . 100 . 80 . nil . nil . 'OT Security Manager' } .
	{ #(shared provider) . 'Cyber-resilient operations' . 'ICT and control-room services meet the security schedule' . 'Services meeting the schedule' . '%' . 100 . 95 . nil . 92 . 'CIO' } .
	{ #(client) . 'Cyber-resilient operations' . 'All ICT dependencies covered by a service agreement with security schedule' . 'Dependencies covered' . '%' . 100 . 100 . nil . 75 . 'CISO' } }
]

{ #category : 'build - enterprise tables' }
CosoExamplesWaternet >> peopleSpecs [
	^ Dictionary newFrom: {
		#combined -> { { 'Marit Willems' . 'Director Drinking Water' . 'Drinkwater' } . { 'Pim van Rijn' . 'Director Sewerage' . 'Riolering' } . { 'Hanneke Koster' . 'Director Water Management' . 'Waterbeheer (bruggen en sluizen)' } . { 'Sjoerd Brandt' . 'Director Water Authority' . 'Waterschapstaken (AGV)' } . { 'Eline Dijkstra' . 'CIO' . 'Gemeenschappelijke diensten' } . { 'Mark Hofman' . 'CISO' . 'Gemeenschappelijke diensten' } . { 'Jeroen Maas' . 'OT Security Manager' . 'Gemeenschappelijke diensten' } . { 'Anouk Peters' . 'Head of Control Room' . 'Meldkamer' } . { 'Wouter Brouwer' . 'CFO' . 'Gemeenschappelijke diensten' } . { 'Kim de Wit' . 'Head of Drinking Water Production' . 'Drinkwater' } } .
		#waternet -> { { 'Marit Willems' . 'Director Drinking Water' . 'Drinkwater' } . { 'Pim van Rijn' . 'Director Sewerage' . 'Riolering' } . { 'Hanneke Koster' . 'Director Water Management' . 'Waterbeheer (bruggen en sluizen)' } . { 'Eline Dijkstra' . 'CIO' . 'Gemeenschappelijke diensten' } . { 'Mark Hofman' . 'CISO' . 'Gemeenschappelijke diensten' } . { 'Jeroen Maas' . 'OT Security Manager' . 'Gemeenschappelijke diensten' } . { 'Anouk Peters' . 'Head of Control Room' . 'Meldkamer' } . { 'Wouter Brouwer' . 'CFO' . 'Gemeenschappelijke diensten' } . { 'Kim de Wit' . 'Head of Drinking Water Production' . 'Drinkwater' } } .
		#agv -> { { 'Sjoerd Brandt' . 'Director Water Authority' . 'Watersysteem en waterkeringen' } . { 'Ilse van Dam' . 'CISO' . 'IT-regie en informatiebeveiliging' } . { 'Daan Prins' . 'OT Security Manager' . 'Watersysteem en waterkeringen' } . { 'Roel Hoekstra' . 'IT Service Manager' . 'IT-regie en informatiebeveiliging' } . { 'Lotte Verhoeven' . 'CFO' . 'Waterschap AGV' } } }
]

{ #category : 'build' }
CosoExamplesWaternet >> personIn: anEnterprise role: aRole [
	^ anEnterprise people detect: [ :p | p role = aRole ] ifNone: [ anEnterprise people first ]
]

{ #category : 'build - programme' }
CosoExamplesWaternet >> regulationBase [
	^ Dictionary newFrom: {
		'NIS2' -> { #directive . 'European Commission and national competent authorities' . 'Directive (EU) 2022/2555' . #mandatory . 'Transposed in the Netherlands by the Cbw. Sectors drinking water, waste water and public administration are in scope.' } .
		'Cbw' -> { #law . 'Sector supervisor and CSIRT per the NCSC referral tree (to be confirmed per entity)' . 'Stb. 2026, 187 with Cyberbeveiligingsbesluit (Stb. 2026, 189) and Cyberbeveiligingsregeling IenW (Stcrt. 2026, 24093)' . #mandatory . 'In force since 15 Aug 2026. Drinking water, waste water and waterschappen fall under the IenW regulation; board approval and training duties apply per entity.' } .
		'Wwke' -> { #law . 'Designating ministry and competent authority (to be confirmed)' . 'Stb. 2026, 188 with Besluit weerbaarheid kritieke entiteiten (Stb. 2026, 190); CER Directive (EU) 2022/2557' . #mandatory . 'Critical entity: automatically essential under the Cbw. Risk assessment 9 months and duty-of-care measures 10 months after designation; 24-hour incident notification; personnel and physical security.' } .
		'IEC 62443' -> { #standard . 'IEC / ISA' . 'IEC 62443 series' . #voluntary . 'OT security framework for treatment plants, pumping stations, bridges and locks.' } .
		'ISO 27001' -> { #standard . 'ISO/IEC' . 'ISO/IEC 27001:2022 with ISO/IEC 27002:2022' . #voluntary . 'Common management system. Whether it is mandated depends on the sector regulation of each entity (to be confirmed).' } .
		'BIO2' -> { #baseline . 'BZK / CIP' . 'BIO2 v1.3 (Stcrt. 2026, 7416)' . #contractual . 'Government baseline based on ISO 27001 and ISO 27002:2022. For a stichting it applies through its principals; for a waterschap or municipality it applies as government (how it is invoked for waterschappen to be confirmed). The CSIR guideline is often used for OT.' } }
]

{ #category : 'build - risk tables' }
CosoExamplesWaternet >> riskRowsA [
	^ {
	{ #(shared provider) . 'R02' . 'Ransomware from shared IT reaches SCADA and the control room' . 'Operational Technology' . 'CISO' . #('supply interruption' 'readiness') . #(4 5) . #(3 5) . 'shared identity and network paths between IT and OT' . 'ransomware encrypts control room servers' . 'loss of supervision across drinking water, sewerage and waterschap structures' . #(otAd indFw otDmz mde otNdr immutable) . #(splitSoc reportingRaci) . 'Separate OT forest, enforce L3 and L3.5 segmentation, tested OT restore' . #(corpIt dmz ctrlRoom otEng) } .
	{ #(client) . 'R02c' . 'Ransomware at the ICT provider disrupts AGV systems and supervision' . 'Third party' . 'CISO' . #('water-level' 'service agreement') . #(4 5) . #(3 4) . 'dependency on Waternet for ICT and the control room' . 'ransomware or an outage at the provider' . 'AGV loses ICT and supervision during an event' . #(supplierDD immutable) . #(tsaSla splitSoc) . 'Security schedule, shadow monitoring and an exit plan for provider services' . #(corpIt ctrlRoom dmz) } .
	{ #(shared provider client) . 'R03' . 'Shared Entra ID and Active Directory compromised' . 'Technology (IT and Cloud)' . 'CISO' . #('readiness' 'security schedule') . #(3 5) . #(2 5) . 'one identity plane for several business lines or entities' . 'an attacker obtains tenant admin or domain admin' . 'access to all business lines including drinking water systems' . #(ad pim mdi caPhishResistant idProtection) . #(identitySeparation) . 'Protect Tier 0, PIM everywhere, plan identity separation per entity' . #(corpIt m365 azure) } .
	{ #(provider client) . 'R04' . 'Staff employed by one entity hold privileged access in another entity systems' . 'Compliance' . 'CISO' . #('readiness' 'security schedule' 'service agreement') . #(3 4) . #(3 3) . 'staff placed in Gemeenschappelijke diensten while employed by different legal entities' . 'privileged access without agreement, screening or accountability' . 'insider risk, failed personnel-security duty and unclear liability' . #(pim vendorAccess awareness) . #(personnelCrossScreening tsaSla) . 'Access agreement, screening and PIM approval for cross-entity staff' . #(corpIt m365 azure ctrlRoom) } .
	{ #(provider client) . 'R05' . 'ICT separation fails: cut-over breaks identity, network, billing or remote access' . 'Strategic' . 'CISO' . #('supply interruption' 'water-level' 'security schedule' 'service agreement') . #(4 4) . #(3 4) . 'carve-out of tenant, directory, network and data between entities' . 'a cut-over error or a hidden dependency' . 'outage of billing, SCADA remote access or Microsoft 365 for one or both entities' . #(immutable azBackup crisisOob) . #(identitySeparation dataSeparation tsaSla) . 'Dependency map, staged migration with rollback, joint crisis readiness' . #(corpIt m365 azure billing ctrlRoom dmz) } .
	{ #(shared provider) . 'R12' . 'Billing and levies platform compromised or unavailable' . 'Financial' . 'CFO' . #('security schedule') . #(3 4) . #(3 3) . 'ageing platform shared by several tasks' . 'ransomware or failure during invoicing and levy runs' . 'revenue and levy collection delayed, reputational damage' . #(vulnMgmt immutable mde) . #(tsaSla) . 'Harden, back up and isolate the platform; decide its allocation' . #(billing corpIt) } .
	{ #(client) . 'R12c' . 'AGV levy collection depends on a platform it does not control' . 'Financial' . 'CFO' . #('service agreement') . #(3 4) . #(3 3) . 'levy systems hosted and operated by the ICT provider' . 'platform outage or compromise' . 'delays in levy collection' . #(supplierDD immutable) . #(tsaSla) . 'Service agreement with security schedule and tested recovery' . #(billing) } .
	{ #(shared provider) . 'R14' . 'Cloud misconfiguration exposes customer, asset or dike data' . 'Technology (IT and Cloud)' . 'CIO' . #('readiness' 'quality incident') . #(4 4) . #(2 3) . 'fast cloud adoption and shared subscriptions' . 'public storage or an over-privileged identity' . 'data exposure for several business lines' . #(azPolicy defCloud kv iac azNet) . #(dataSeparation) . 'Landing-zone guardrails, posture management and per-entity data separation' . #(azure m365) } .
	{ #(shared provider client) . 'R13' . 'Incident reporting duties (Cbw, Wwke) missed or duplicated' . 'Compliance' . 'CISO' . #('readiness') . #(3 4) . #(2 4) . 'several regimes with 24-hour duties and shared systems' . 'unclear who notifies which authority' . 'enforcement, fines and board accountability' . #(crisisOob sentinel) . #(reportingRaci) . 'One classification playbook and a combined reporting clock' . #(azure ctrlRoom) } }
]

{ #category : 'build - risk tables' }
CosoExamplesWaternet >> riskRowsB [
	^ {
	{ #(dw) . 'R01' . 'Drinking water quality compromised by manipulated treatment or dosing controls' . 'Operational Technology' . 'Director Drinking Water' . #('quality incident' 'supply interruption') . #(3 5) . #(2 5) . 'IT/OT connectivity and legacy PLCs in treatment plants' . 'an attacker alters dosing or disinfection set-points' . 'public health impact, loss of trust and a notifiable incident' . #(indFw sisFallback otDmz allowlist otNdr) . #() . 'Independent safety layers and manual fallback, segmentation of treatment PLCs, monitoring' . #(dwTreat ctrlRoom dmz) } .
	{ #(dw sew wm) . 'R07' . 'Unpatchable legacy PLCs and RTUs at remote sites exploited' . 'Operational Technology' . 'OT Security Manager' . #('supply interruption' 'sewage' 'target security level') . #(4 4) . #(4 3) . 'end-of-life RTUs patchable only in maintenance windows' . 'a known vulnerability is exploited over cellular or leased lines' . 'loss of telemetry or control of pumping and distribution' . #(otPatch indFw otNdr remoteSites otCrypto) . #() . 'Risk-based OT patching with documented deferrals and compensating controls; replace at end of life' . #(dwDist dwAwd sewer) } .
	{ #(agv) . 'R08' . 'Remote pumping stations, weirs and locks compromised via radio or cellular links' . 'Operational Technology' . 'OT Security Manager' . #('water-level' 'target security level') . #(4 5) . #(3 5) . 'legacy RTUs and weak link authentication at remote structures' . 'an attacker issues commands or blocks telemetry during an event' . 'wrong water levels, flooding risk and loss of public safety' . #(otPatch indFw remoteSites otCrypto otNdr) . #() . 'Authenticated links, remote-site hardening and manual fallback procedures' . #(waterSys flood ctrlRoom) } .
	{ #(wm) . 'R09' . 'Bridge or lock remote control manipulated' . 'Operational Technology' . 'Director Water Management' . #('bridges and locks') . #(3 5) . #(2 5) . 'remote operation over shared networks' . 'unsafe movement of a bridge or lock' . 'injury, collision and public disruption' . #(sisFallback indFw otNdr remoteSites) . #() . 'Independent safety interlocks, segmented control network and monitoring' . #(bridges ctrlRoom) } .
	{ #(sew) . 'R10' . 'Sewage pumping and overflow control disrupted' . 'Operational Technology' . 'Director Sewerage' . #('sewage') . #(3 4) . #(2 4) . 'unpatched RTUs and weak remote access' . 'pumps stopped or overflow control disabled' . 'spills and flooding in streets' . #(indFw remoteSites otNdr) . #() . 'Segmentation, monitoring and manual fallback for critical pumping stations' . #(sewer ctrlRoom) } .
	{ #(agv) . 'R11' . 'Flood defence monitoring or storm surge support unavailable during an event' . 'Operational' . 'Director Water Authority' . #('water-level') . #(3 5) . #(2 4) . 'sensor and communication single points of failure' . 'loss of monitoring or communication in a storm' . 'degraded situational awareness' . #(altPower otCrypto otBackup) . #() . 'Redundant links and power; manual monitoring procedures' . #(flood waterSys ctrlRoom) } .
	{ #(shared provider) . 'R06' . 'Shared control room loses power, network or staff during an incident' . 'Operational' . 'Head of Control Room' . #('supply interruption' 'water-level' 'security schedule') . #(3 5) . #(2 4) . 'one 24/7 control room supervising several business lines' . 'loss of the control room or its staff' . 'degraded supervision for several business lines' . #(altPower otBackup crisisOob) . #(tsaSla reportingRaci) . 'Alternative control room, tested failover and agreed service levels' . #(ctrlRoom dmz) } .
	{ #(client) . 'R06c' . 'AGV supervision depends on the Waternet control room' . 'Third party' . 'IT Service Manager' . #('water-level' 'service agreement') . #(3 5) . #(3 4) . 'meldkamer provided by Waternet under a service agreement' . 'control room unavailable or prioritised elsewhere' . 'AGV cannot supervise water structures during an event' . #(supplierDD crisisOob) . #(tsaSla) . 'Agreed priority, fallback supervision and exit plan' . #(ctrlRoom) } .
	{ #(dw) . 'R15' . 'Dependency on the WRK transport pipeline and partners' . 'Third party' . 'Head of Drinking Water Production' . #('supply interruption') . #(3 4) . #(2 4) . 'shared transport infrastructure with PWN' . 'partner outage or cyber incident' . 'reduced supply or inability to meet demand' . #(supplierDD crisisOob altPower) . #() . 'Joint exercises and incident protocol with WRK and PWN' . #(dwAwd wrk) } }
]

{ #category : 'accessing' }
CosoExamplesWaternet >> separation [
	^ separation
]

{ #category : 'accessing' }
CosoExamplesWaternet >> separation: anObject [
	separation := anObject
]

{ #category : 'build - configurations' }
CosoExamplesWaternet >> sharedRows [
	^ {
	{ #zone . #corpIt . #sla . 'ICT services to AGV under service agreement' . #undecided . 'Owner and delivery model to be decided' } .
	{ #zone . #m365 . #sla . 'Single tenant; AGV staff are members' . #duplicate . 'Separate tenant per entity' } .
	{ #zone . #azure . #sla . 'Shared subscriptions and platform' . #duplicate . 'Separate subscriptions per entity' } .
	{ #zone . #billing . #sla . 'Billing and levy platform operated for several lines' . #undecided . 'Allocation to be decided' } .
	{ #zone . #ctrlRoom . #sla . 'Meldkamer service delivered to the waterschap' . #undecided . 'Allocation to be decided' } .
	{ #zone . #otEng . #noAgreement . 'Engineering workstations used by both sides without a formal agreement' . #duplicate . 'Separate engineering environments' } .
	{ #zone . #dmz . #sla . 'Industrial DMZ used for all lines' . #duplicate . 'Separate DMZ per entity' } .
	{ #zone . #vendor . #noAgreement . 'Vendors of both sides use the same remote access broker without agreement' . #duplicate . 'Separate vendor access per entity' } .
	{ #control . #sentinel . #sla . 'Shared SOC and SIEM' . #duplicate . 'Per-entity workspaces' } .
	{ #control . #pim . #sla . 'Shared privileged access management' . #duplicate . 'Per-entity PIM' } .
	{ #control . #caPhishResistant . #sla . 'Shared Conditional Access' . #duplicate . 'Per-tenant policies' } .
	{ #control . #mde . #sla . 'Shared endpoint protection' . #duplicate . 'Per-entity tenants' } .
	{ #control . #immutable . #sla . 'Shared backup service' . #duplicate . 'Per-entity backup vaults' } .
	{ #control . #crisisOob . #noAgreement . 'Crisis communications and runbooks shared without agreement' . #duplicate . 'Per-entity crisis structure with joint protocol' } .
	{ #control . #isms . #duplicate . 'Each entity runs its own ISMS' . #duplicate . 'Each entity runs its own ISMS' } .
	{ #control . #vulnMgmt . #sla . 'Shared vulnerability management' . #duplicate . 'Per-entity scope' } .
	{ #control . #otNdr . #sla . 'OT monitoring operated by Waternet OT team' . #undecided . 'Allocation to be decided' } .
	{ #control . #vendorAccess . #noAgreement . 'Vendor access rules shared without agreement' . #duplicate . 'Per-entity rules' } .
	{ #unit . #gd . #sla . 'Gemeenschappelijke diensten delivers ICT to AGV' . #undecided . 'Allocation to be decided' } .
	{ #unit . #meldkamer . #sla . 'Control room service for AGV' . #undecided . 'Allocation to be decided' } }
]

{ #category : 'build - configurations' }
CosoExamplesWaternet >> singleLineZones [
	^ { #dwTreat -> #drinkwater . #dwDist -> #drinkwater . #dwAwd -> #drinkwater . #wrk -> #drinkwater .
		#sewer -> #riolering . #bridges -> #bruggenSluizen .
		#wwtp -> #waterschap . #waterSys -> #waterschap . #flood -> #waterschap }
]

{ #category : 'build - programme' }
CosoExamplesWaternet >> splitExtraControls [
	^ Dictionary newFrom: {
		'Art. 21(2)(d)' -> #(tsaSla personnelCrossScreening) .
		'Art. 21(2)(i)' -> #(identitySeparation personnelCrossScreening) .
		'Art. 23' -> #(reportingRaci splitSoc) .
		'Cbb reporting' -> #(reportingRaci) .
		'Incident reporting' -> #(reportingRaci) .
		'Cbw alignment' -> #(reportingRaci) .
		'A.5.19-5.22' -> #(tsaSla) .
		'A.5.15-5.18' -> #(identitySeparation) .
		'A.8.20-8.22' -> #(identitySeparation dataSeparation) .
		'Art. 15 (personnel)' -> #(personnelCrossScreening) .
		'3-3 FR1 IAC' -> #(identitySeparation) }
]

{ #category : 'accessing' }
CosoExamplesWaternet >> staff [
	^ staff
]

{ #category : 'accessing' }
CosoExamplesWaternet >> staff: anObject [
	staff := anObject
]

{ #category : 'build - configurations' }
CosoExamplesWaternet >> subjectFor: aKind key: aKey [
	aKind = #zone ifTrue: [ ^ zoneMap at: aKey ].
	aKind = #control ifTrue: [ ^ catalog at: aKey ].
	^ aKey = #gd ifTrue: [ gd ] ifFalse: [ meldkamer ]
]

{ #category : 'build' }
CosoExamplesWaternet >> tagsFor: aKey [
	^ (Dictionary newFrom: {
		#combined -> #(dw sew wm agv shared) .
		#waternet -> #(dw sew wm provider) .
		#agv -> #(agv client) }) at: aKey
]

{ #category : 'build - enterprise tables' }
CosoExamplesWaternet >> unitSpecs [
	^ Dictionary newFrom: {
		#combined -> { { 'Stichting Waternet' . #entity . nil } . { 'Drinkwater' . #division . 'Stichting Waternet' } . { 'Riolering' . #division . 'Stichting Waternet' } . { 'Waterbeheer (bruggen en sluizen)' . #division . 'Stichting Waternet' } . { 'Waterschapstaken (AGV)' . #division . 'Stichting Waternet' } } .
		#waternet -> { { 'Waternet' . #entity . nil } . { 'Drinkwater' . #division . 'Waternet' } . { 'Riolering' . #division . 'Waternet' } . { 'Waterbeheer (bruggen en sluizen)' . #division . 'Waternet' } } .
		#agv -> { { 'Waterschap AGV' . #entity . nil } . { 'Watersysteem en waterkeringen' . #division . 'Waterschap AGV' } . { 'Zuivering' . #division . 'Waterschap AGV' } . { 'IT-regie en informatiebeveiliging' . #function . 'Waterschap AGV' } } }
]

{ #category : 'build - controls and shared staff' }
CosoExamplesWaternet >> waterControlSpecs [
	^ {
	{ #otCrypto . 'Encrypted and authenticated telemetry between remote sites and the control room (TLS or IPsec over private APN or leased line)' . #preventive . #automated . #partial } .
	{ #remoteSites . 'Hardened remote sites (pumping stations, bridge and lock cabinets): locked cabinets, tamper alarms, private APN, no default credentials' . #preventive . #manual . #partial } .
	{ #sisFallback . 'Independent safety instrumented systems and manual fallback for dosing, disinfection and bridge or lock movement' . #preventive . #automated . #effective } .
	{ #tsaSla . 'ICT and control-room service agreement with security schedule: incident notice, audit rights, access rules, exit' . #preventive . #manual . #partial } .
	{ #identitySeparation . 'Separate directory and tenant per legal entity with cross-tenant access policy' . #preventive . #manual . #untested } .
	{ #dataSeparation . 'Classification and logical separation of drinking-water and waterschap data (labels, subscriptions, access reviews)' . #preventive . #automated . #partial } .
	{ #splitSoc . 'Per-entity SIEM workspaces and a joint incident process for shared systems' . #detective . #automated . #untested } .
	{ #reportingRaci . 'Reporting RACI: which entity notifies the supervisors and CSIRT for incidents in shared systems' . #corrective . #manual . #partial } .
	{ #personnelCrossScreening . 'Screening and access agreement for staff employed by one entity but working in another entity systems' . #preventive . #manual . #untested } }
]

{ #category : 'build - zones and assets' }
CosoExamplesWaternet >> zoneCopy: aZone [
	| c |
	c := CosoNetworkZone new
		name: aZone name; description: aZone description; purdueLevel: aZone purdueLevel;
		domain: aZone domain; slTarget: aZone slTarget; frAchieved: aZone frAchieved;
		criticality: aZone criticality; yourself.
	aZone assets do: [ :a | c assets add: a ].
	aZone controls do: [ :k | c addControl: k ].
	^ c
]

{ #category : 'build - zones and assets' }
CosoExamplesWaternet >> zoneKeysFor: aKey [
	aKey = #combined ifTrue: [ ^ zoneOrder ].
	aKey = #waternet ifTrue: [ ^ zoneOrder reject: [ :k | #(wwtp waterSys flood) includes: k ] ].
	^ #(wwtp waterSys flood ctrlRoom otEng dmz corpIt m365 azure billing vendor)
]

{ #category : 'accessing' }
CosoExamplesWaternet >> zoneMap [
	^ zoneMap
]

{ #category : 'accessing' }
CosoExamplesWaternet >> zoneMap: anObject [
	zoneMap := anObject
]

{ #category : 'accessing' }
CosoExamplesWaternet >> zoneOrder [
	^ zoneOrder
]

{ #category : 'accessing' }
CosoExamplesWaternet >> zoneOrder: anObject [
	zoneOrder := anObject
]

{ #category : 'build - zones and assets' }
CosoExamplesWaternet >> zoneRows [
	^ {
	{ #dwTreat . 'Drinking water treatment' . 2 . #ot . 3 . #(2 2 2 2 3 2 2) . 5 . 'Treatment PLCs and SCADA for filtration, disinfection and dosing; safety layers independent of control.' . #(indFw sisFallback allowlist) } .
	{ #dwDist . 'Distribution, pumping and reservoirs' . 1 . #ot . 3 . #(2 2 1 1 2 1 2) . 5 . 'Remote pumping stations and reservoirs over private cellular and leased lines.' . #(indFw remoteSites otCrypto) } .
	{ #dwAwd . 'Dune infiltration, abstraction and WRK link' . 1 . #ot . 3 . #(2 2 2 1 2 1 2) . 5 . 'Infiltration and abstraction in the dunes and the shared transport link with PWN.' . #(indFw remoteSites) } .
	{ #sewer . 'Sewerage pumping and overflow control' . 1 . #ot . 2 . #(2 2 1 1 2 1 2) . 3 . 'Remote sewer pumping stations and overflow structures.' . #(remoteSites) } .
	{ #bridges . 'Bridges and locks control' . 1 . #ot . 3 . #(2 2 2 2 2 1 2) . 4 . 'Remote operation of movable bridges and locks; safety interlocks must stay independent.' . #(indFw sisFallback remoteSites) } .
	{ #wwtp . 'Wastewater treatment plants (waterschap)' . 2 . #ot . 3 . #(2 2 2 2 3 2 2) . 4 . 'Plant SCADA and PLCs for wastewater treatment.' . #(indFw allowlist) } .
	{ #waterSys . 'Water system structures (waterschap)' . 1 . #ot . 3 . #(2 1 1 1 2 1 2) . 5 . 'Pumping stations, weirs and locks controlling water levels over radio and cellular.' . #(remoteSites otCrypto) } .
	{ #flood . 'Flood defence monitoring (waterschap)' . 1 . #ot . 2 . #(2 2 1 2 2 1 2) . 4 . 'Dike sensors and water-level gauges.' . #(otCrypto) } .
	{ #ctrlRoom . 'Control room (meldkamer) SCADA' . 3 . #ot . 3 . #(3 2 3 2 3 2 3) . 5 . 'One 24/7 control room supervising several business lines.' . #(indFw otNdr otLogging altPower) } .
	{ #otEng . 'OT engineering and maintenance' . 3 . #ot . 3 . #(3 3 2 2 3 2 2) . 4 . 'Shared engineering workstations and historian.' . #(allowlist otAd) } .
	{ #dmz . 'Industrial DMZ' . 3.5 . #dmz . 3 . #(3 3 3 3 3 3 3) . 5 . 'Only path between IT, vendors and OT.' . #(otDmz indFw diode vendorAccess otNdr) } .
	{ #corpIt . 'Corporate IT (Gemeenschappelijke diensten)' . 4 . #it . nil . nil . 4 . 'Datacentres, Active Directory, endpoints and core network used by several business lines.' . #(nac ad mde vulnMgmt) } .
	{ #m365 . 'Microsoft 365 and Entra ID' . 5 . #cloud . nil . nil . 4 . 'One tenant for staff of several business lines.' . #(caPhishResistant caBaseline pim idProtection mdo purview intune) } .
	{ #azure . 'Azure platform and workloads' . 5 . #cloud . nil . nil . 4 . 'Shared landing zone for customer, asset and levy workloads.' . #(azPolicy azNet kv iac azBackup sentinel defCloud) } .
	{ #billing . 'Billing and levies platform' . 4 . #it . nil . nil . 4 . 'Customer billing, sewerage levy and water-system levy collection.' . #(vulnMgmt immutable) } .
	{ #vendor . 'Vendor and contractor remote access' . 5 . #external . nil . nil . 4 . 'Suppliers performing remote maintenance for several business lines.' . #(vendorAccess supplierDD) } .
	{ #wrk . 'WRK and partner transport link' . 5 . #external . nil . nil . 4 . 'Shared transport pipeline with PWN; third-party dependency.' . #(supplierDD) } }
]
