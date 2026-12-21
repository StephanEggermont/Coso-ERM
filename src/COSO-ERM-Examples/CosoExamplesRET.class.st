Class {
	#name : 'CosoExamplesRET',
	#superclass : 'Object',
	#instVars : [
		'enterprise',
		'programme',
		'catalog',
		'zoneMap'
	],
	#category : 'COSO-ERM-Examples',
	#package : 'COSO-ERM-Examples'
}

{ #category : 'entry points' }
CosoExamplesRET class >> programme [
	^ self ret cyberProgramme
]

{ #category : 'entry points' }
CosoExamplesRET class >> ret [
	^ self new build
]

{ #category : 'build - Wwke' }
CosoExamplesRET >> addPhysicalControlsToZones [
	#(trackside traction stations depot occ rollingStock) do: [ :k |
		(zoneMap at: k) addControl: (self c: #physProtection) ]
]

{ #category : 'build - zones assets conduits' }
CosoExamplesRET >> addTo: aZoneKey asset: anAsset justification: aStringOrNil compensating: someKeys [
	anAsset patchJustification: aStringOrNil.
	someKeys do: [ :k | anAsset compensatingControls add: (self c: k) ].
	anAsset hosting = #onPrem ifTrue: [ anAsset hosting: ((zoneMap at: aZoneKey) domain = #ot ifTrue: [ #field ] ifFalse: [ #onPrem ]) ].
	^ (zoneMap at: aZoneKey) addAsset: anAsset
]

{ #category : 'build - Wwke' }
CosoExamplesRET >> addWwkeMilestones [
	| designation |
	designation := self designationDate.
	enterprise addChange: (CosoSubstantialChange new
		name: 'Designation as critical entity under the Wwke (date assumed)'; kind: #external;
		detectedOn: designation;
		response: 'Risk and resilience assessment, duty-of-care measures, 24-hour incident notification';
		status: #responding; yourself).
	enterprise addImprovementAction: (CosoImprovementAction new
		name: 'Complete the Wwke risk and resilience assessment (9 months after designation)';
		source: 'Wwke art. 14'; owner: (self person: 'COO');
		dueDate: (designation addMonths: 9); status: #inProgress; priority: #high; yourself).
	enterprise addImprovementAction: (CosoImprovementAction new
		name: 'Have the Wwke duty-of-care resilience measures in place (10 months after designation)';
		source: 'Wwke art. 15'; owner: (self person: 'Head of Technical Services');
		dueDate: (designation addMonths: 10); status: #planned; priority: #high; yourself).
	enterprise addImprovementAction: (CosoImprovementAction new
		name: 'One incident classification and reporting process for Cbw and Wwke';
		source: 'Cbw and Wwke alignment'; owner: (self person: 'CISO');
		dueDate: (Date today addDays: 60); status: #inProgress; priority: #high; yourself).
	enterprise addReport: (CosoReport new
		name: 'Wwke significant-incident notifications'; kind: #regulatory;
		audience: 'Competent authority under the Wwke'; frequency: 'Per incident';
		preparedBy: (self person: 'CISO'); topics: (OrderedCollection with: #risk); yourself)
]

{ #category : 'build - zones assets conduits' }
CosoExamplesRET >> assertOtPatchRequirement [
	"The IenW rule allows OT patch deferral only when motivated and documented. Tie the requirement to the asset data."
	| requirement |
	requirement := programme requirements detect: [ :r | r reference = 'IenW OT patch deferral' ].
	requirement assertedStatus: (programme undocumentedExceptions isEmpty ifTrue: [ #compliant ] ifFalse: [ #gap ])
]

{ #category : 'build - zones assets conduits' }
CosoExamplesRET >> asset: aName kind: aKind hosting: aHosting [
	^ CosoAsset new name: aName; kind: aKind; hosting: aHosting; yourself
]

{ #category : 'build - zones assets conduits' }
CosoExamplesRET >> asset: aName kind: aKind lifecycle: aLifecycle patch: aPatch vulns: aNumber [
	^ CosoAsset new name: aName; kind: aKind; lifecycle: aLifecycle; patchPolicy: aPatch; knownVulnerabilities: aNumber; yourself
]

{ #category : 'build' }
CosoExamplesRET >> build [
	catalog := Dictionary new.
	zoneMap := Dictionary new.
	enterprise := CosoEnterprise new
		name: 'RET N.V. (illustrative scenario)';
		description: 'Municipally owned public transport operator in the Rotterdam region: metro, tram and bus. RET is a critical entity under the Wwke and thus an essential entity under the Cbw. Scenario data is invented for demonstration.';
		mission: 'Keep Rotterdam and the region moving safely, reliably and sustainably.';
		vision: 'Preferred, trusted and resilient mobility for the Rotterdam region.';
		yourself.
	self buildOrganisation.
	self buildGovernanceAndCulture.
	self buildControlCatalog.
	self buildStrategy.
	self buildRisks.
	self buildProgramme.
	self linkRisksToZones.
	self finishObjectivesAndIndicators.
	self buildReviewAndReporting.
	self buildPrincipleAssessments.
	^ enterprise
]

{ #category : 'build - zones assets conduits' }
CosoExamplesRET >> buildAssets [
	self addTo: #trackside asset: (self asset: 'Interlocking controllers (2009 generation)' kind: #plc lifecycle: #endOfSale patch: #notPatchable vulns: 3) justification: 'Safety-certified firmware; any change requires re-certification. Isolated zone with protocol-aware firewall and passive monitoring.' compensating: #(indFw otNdr).
	self addTo: #trackside asset: (self asset: 'Axle counter evaluators' kind: #fieldDevice lifecycle: #supported patch: #maintenanceWindowOnly vulns: 0) justification: 'Updated only in night possession windows.' compensating: #().
	self addTo: #traction asset: (self asset: 'Substation RTUs (IEC 60870-5-104)' kind: #rtu lifecycle: #endOfSale patch: #notPatchable vulns: 5) justification: nil compensating: #().
	self addTo: #traction asset: (self asset: 'Traction SCADA front-end server' kind: #server lifecycle: #endOfLife patch: #notPatchable vulns: 41) justification: nil compensating: #().
	self addTo: #stations asset: (self asset: 'Tunnel ventilation PLCs' kind: #plc lifecycle: #supported patch: #maintenanceWindowOnly vulns: 1) justification: 'Life-safety function; patched in planned maintenance with fall-back tested.' compensating: #(indFw).
	self addTo: #stations asset: (self asset: 'Building management server (BACnet)' kind: #server lifecycle: #endOfLife patch: #notPatchable vulns: 27) justification: 'Replacement in the station renovation programme; segmented behind the L3 firewall.' compensating: #(indFw otNdr).
	self addTo: #depot asset: (self asset: 'E-bus chargers (OCPP 1.6J)' kind: #fieldDevice lifecycle: #supported patch: #online vulns: 1) justification: nil compensating: #().
	self addTo: #depot asset: (self asset: 'Charging gateway' kind: #gateway lifecycle: #supported patch: #online vulns: 0) justification: nil compensating: #().
	self addTo: #occ asset: (self asset: 'OCC SCADA servers (Windows Server 2019)' kind: #server lifecycle: #supported patch: #maintenanceWindowOnly vulns: 12) justification: 'Vendor-qualified patch cycle, applied in planned maintenance windows.' compensating: #(allowlist).
	self addTo: #occ asset: (self asset: 'Operator HMIs (Windows 10 LTSC)' kind: #hmi lifecycle: #supported patch: #maintenanceWindowOnly vulns: 8) justification: 'Applied after vendor qualification; no internet access.' compensating: #(allowlist).
	self addTo: #occ asset: (self asset: 'Radio dispatch system' kind: #server lifecycle: #endOfSale patch: #maintenanceWindowOnly vulns: 6) justification: 'Vendor-only patches; replacement scheduled.' compensating: #(indFw).
	self addTo: #rollingStock asset: (self asset: 'TCMS gateways' kind: #gateway lifecycle: #supported patch: #maintenanceWindowOnly vulns: 2) justification: 'Updated during scheduled vehicle maintenance.' compensating: #().
	self addTo: #rollingStock asset: (self asset: 'Onboard CCTV recorders' kind: #fieldDevice lifecycle: #endOfSale patch: #notPatchable vulns: 9) justification: 'Replacement during fleet refurbishment.' compensating: #().
	self addTo: #rollingStock asset: (self asset: 'Depot Wi-Fi controllers' kind: #networkDevice lifecycle: #supported patch: #online vulns: 0) justification: nil compensating: #().
	self addTo: #otEng asset: (self asset: 'Signalling engineering workstations' kind: #engineeringWorkstation lifecycle: #supported patch: #maintenanceWindowOnly vulns: 4) justification: 'Patched after interlocking vendor release qualification.' compensating: #(allowlist).
	self addTo: #otEng asset: (self asset: 'Legacy HMI (Windows 7)' kind: #hmi lifecycle: #endOfLife patch: #notPatchable vulns: 87) justification: 'Required for 2009-generation interlocking maintenance; maintenance VLAN only; allowlisting enforced.' compensating: #(allowlist indFw).
	self addTo: #otEng asset: (self asset: 'OT historian' kind: #server lifecycle: #supported patch: #maintenanceWindowOnly vulns: 3) justification: 'Planned maintenance windows.' compensating: #().
	self addTo: #dmz asset: (self asset: 'Industrial firewall pair' kind: #firewall lifecycle: #supported patch: #online vulns: 0) justification: nil compensating: #().
	self addTo: #dmz asset: (self asset: 'Unidirectional gateway' kind: #gateway lifecycle: #supported patch: #online vulns: 0) justification: nil compensating: #().
	self addTo: #dmz asset: (self asset: 'PAM jump hosts and remote access broker' kind: #server lifecycle: #supported patch: #online vulns: 0) justification: nil compensating: #().
	self addTo: #dmz asset: (self asset: 'OT NDR sensors' kind: #sensor lifecycle: #supported patch: #online vulns: 0) justification: nil compensating: #().
	self addTo: #corpIt asset: (self asset: 'Corporate domain controllers' kind: #server lifecycle: #supported patch: #online vulns: 2) justification: nil compensating: #().
	self addTo: #corpIt asset: (self asset: 'Entra Connect server (Tier 0)' kind: #server lifecycle: #supported patch: #online vulns: 0) justification: nil compensating: #().
	self addTo: #corpIt asset: (self asset: 'Corporate endpoints' kind: #endpoint lifecycle: #supported patch: #online vulns: 15) justification: nil compensating: #().
	self addTo: #m365 asset: ((self asset: 'Entra ID tenant' kind: #identityProvider hosting: #m365) yourself) justification: nil compensating: #().
	self addTo: #m365 asset: ((self asset: 'Exchange Online' kind: #saas hosting: #m365) yourself) justification: nil compensating: #().
	self addTo: #m365 asset: ((self asset: 'SharePoint and Teams' kind: #saas hosting: #m365) yourself) justification: nil compensating: #().
	self addTo: #m365 asset: ((self asset: 'Intune and Defender XDR' kind: #saas hosting: #m365) yourself) justification: nil compensating: #().
	self addTo: #azCorp asset: ((self asset: 'Ticketing back end (AKS)' kind: #paas hosting: #azure) yourself) justification: nil compensating: #().
	self addTo: #azCorp asset: ((self asset: 'Passenger data stores (Azure SQL, storage)' kind: #paas hosting: #azure) yourself) justification: nil compensating: #().
	self addTo: #azCorp asset: ((self asset: 'Charging management (App Service)' kind: #paas hosting: #azure) yourself) justification: nil compensating: #().
	self addTo: #azOt asset: ((self asset: 'Event Hubs (OT telemetry)' kind: #paas hosting: #azure) yourself) justification: nil compensating: #().
	self addTo: #azOt asset: ((self asset: 'Azure Data Explorer analytics' kind: #paas hosting: #azure) yourself) justification: nil compensating: #().
	self addTo: #azPlatform asset: ((self asset: 'Sentinel workspace' kind: #saas hosting: #azure) yourself) justification: nil compensating: #().
	self addTo: #azPlatform asset: ((self asset: 'Key Vault and Managed HSM' kind: #paas hosting: #azure) yourself) justification: nil compensating: #().
	self addTo: #ticketing asset: ((self asset: 'Scheme operator interfaces' kind: #saas hosting: #external) yourself) justification: nil compensating: #().
	self addTo: #vendor asset: ((self asset: 'Vendor laptops and remote service tools' kind: #endpoint hosting: #external) yourself) justification: nil compensating: #()
]

{ #category : 'build - zones assets conduits' }
CosoExamplesRET >> buildConduits [
	self conduit: #corpIt to: #dmz protocols: #('HTTPS' 'RDP through PAM jump host') encrypted: true target: 3 achieved: 2 controls: #(indFw otDmz) direction: #bidirectional.
	self conduit: #dmz to: #occ protocols: #('OPC UA' 'Syslog') encrypted: true target: 3 achieved: 2 controls: #(indFw otLogging) direction: #bidirectional.
	self conduit: #dmz to: #otEng protocols: #('SMB patch staging' 'RDP') encrypted: true target: 3 achieved: 2 controls: #(indFw otPatch) direction: #bidirectional.
	self conduit: #occ to: #trackside protocols: #('Proprietary signalling protocol over dedicated fibre') encrypted: false target: 3 achieved: 1 controls: #(indFw otNdr) direction: #bidirectional.
	self conduit: #occ to: #traction protocols: #('IEC 60870-5-104') encrypted: false target: 3 achieved: 1 controls: #(indFw) direction: #bidirectional.
	self conduit: #occ to: #stations protocols: #('BACnet/IP' 'Modbus/TCP') encrypted: false target: 3 achieved: 1 controls: #(indFw) direction: #bidirectional.
	self conduit: #rollingStock to: #depot protocols: #('IEEE 802.11 depot Wi-Fi' 'MQTT over TLS') encrypted: true target: 3 achieved: 2 controls: #() direction: #bidirectional.
	self conduit: #depot to: #azCorp protocols: #('OCPP 1.6J over WebSocket (TLS)') encrypted: true target: 2 achieved: 2 controls: #(ocppSec) direction: #bidirectional.
	self conduit: #dmz to: #azOt protocols: #('AMQP over TLS through unidirectional gateway') encrypted: true target: 3 achieved: 3 controls: #(diode) direction: #oneWay.
	self conduit: #corpIt to: #m365 protocols: #('Entra Connect or Cloud Sync' 'HTTPS') encrypted: true target: nil achieved: nil controls: #(caBaseline pim) direction: #bidirectional.
	self conduit: #corpIt to: #azCorp protocols: #('ExpressRoute or site-to-site VPN') encrypted: true target: nil achieved: nil controls: #(azNet) direction: #bidirectional.
	self conduit: #azCorp to: #ticketing protocols: #('mTLS REST APIs') encrypted: true target: nil achieved: nil controls: #(azNet supplierDD) direction: #bidirectional.
	self conduit: #vendor to: #dmz protocols: #('IPsec to PAM broker' 'HTTPS') encrypted: true target: 3 achieved: 2 controls: #(vendorAccess otDmz) direction: #bidirectional.
	self conduit: #m365 to: #azPlatform protocols: #('Defender XDR connector to Sentinel') encrypted: true target: nil achieved: nil controls: #(sentinel) direction: #oneWay
]

{ #category : 'build - control catalog' }
CosoExamplesRET >> buildControlCatalog [
	self controlSpecs do: [ :spec |
		catalog at: spec first put: (CosoControl new
			name: spec second; kind: spec third; automation: spec fourth;
			effectiveness: spec fifth; owner: (self person: spec sixth);
			frequency: 'Continuous'; lastTestedOn: (CosoExamples date: 45); yourself) ]
]

{ #category : 'build - organisation and governance' }
CosoExamplesRET >> buildGovernanceAndCulture [
	| rvb rvc audit steering |
	rvb := enterprise addGovernanceBody: (CosoGovernanceBody new
		name: 'Raad van Bestuur (Management Board)'; kind: #board; meetingFrequency: 'Weekly'; yourself).
	rvb addMember: (self person: 'CEO'); addMember: (self person: 'CFO'); addMember: (self person: 'COO').
	rvb addResponsibility: 'Approve the cyber risk-management measures (Cbw art. 24)'.
	rvb addResponsibility: 'Maintain sufficient knowledge and complete cyber training'.
	rvc := enterprise addGovernanceBody: (CosoGovernanceBody new
		name: 'Raad van Commissarissen (Supervisory Board)'; kind: #board; meetingFrequency: 'Quarterly'; yourself).
	rvc addResponsibility: 'Oversee strategy, risk appetite and cyber resilience'.
	rvc addResponsibility: 'Receive the quarterly cyber risk report'.
	audit := enterprise addGovernanceBody: (CosoGovernanceBody new
		name: 'Audit and Risk Committee'; kind: #committee; meetingFrequency: 'Quarterly'; yourself).
	audit addMember: (self person: 'CFO'); addMember: (self person: 'CISO').
	audit addResponsibility: 'Review ISO 27001 audit results and Cbw readiness'.
	steering := enterprise addGovernanceBody: (CosoGovernanceBody new
		name: 'Cyber and Safety Steering Committee'; kind: #committee; meetingFrequency: 'Monthly'; yourself).
	steering addMember: (self person: 'CISO'); addMember: (self person: 'CIO'); addMember: (self person: 'OT Security Manager'); addMember: (self person: 'Head of Control Centre'); addMember: (self person: 'Head of Technical Services').
	steering addResponsibility: 'Own the IT/OT zone model and security level targets'.
	steering addResponsibility: 'Decide on OT patch deferrals and compensating controls'.
	enterprise addCoreValue: (CosoCoreValue new name: 'Safety'; description: 'Passenger and employee safety come first.'; addBehaviour: 'Treat cyber risk to control systems as a safety risk'; addBehaviour: 'Stop, report, fix'; yourself).
	enterprise addCoreValue: (CosoCoreValue new name: 'Reliability'; description: 'The city can count on us.'; addBehaviour: 'Test recovery, not just prevention'; yourself).
	enterprise addCoreValue: (CosoCoreValue new name: 'Integrity'; description: 'We are transparent with passengers and supervisors.'; yourself).
	enterprise addCultureAssessment: (CosoCultureAssessment new
		name: 'Cyber risk culture 2026 H1'; currentPosition: 2; desiredPosition: 3;
		assessedOn: (CosoExamples date: 200); evidence: 'Survey among OT, IT and operations staff'; yourself).
	enterprise addCultureAssessment: (CosoCultureAssessment new
		name: 'Cyber risk culture 2026 H2'; currentPosition: 3; desiredPosition: 3;
		assessedOn: (CosoExamples date: 20); evidence: 'Survey and phishing simulation results'; yourself).
	enterprise addContextFactor: (CosoContextFactor new name: 'Cbw and NIS2 in force since 15 August 2026'; dimension: #legal; outlook: #threat; implications: 'ILT supervision, board accountability, staged incident reporting'; yourself).
	enterprise addContextFactor: (CosoContextFactor new name: 'Wwke / CER: RET is a critical entity'; dimension: #legal; outlook: #threat; implications: 'Risk assessment 9 months and measures 10 months after designation, 24-hour incident notification, physical and personnel security, essential entity under the Cbw'; yourself).
	enterprise addContextFactor: (CosoContextFactor new name: 'State-linked hybrid threats against transport'; dimension: #political; outlook: #threat; implications: 'Higher likelihood of disruptive OT-targeted attacks'; yourself).
	enterprise addContextFactor: (CosoContextFactor new name: 'IT/OT convergence and cloud adoption'; dimension: #technological; outlook: #threat; implications: 'More connectivity paths into control systems and more shared identity'; yourself).
	enterprise addContextFactor: (CosoContextFactor new name: 'Zero-emission bus fleet and smart charging'; dimension: #environmental; outlook: #opportunity; implications: 'New OCPP and cloud-connected OT in depots'; yourself).
	enterprise addContextFactor: (CosoContextFactor new name: 'Shortage of OT security skills'; dimension: #social; outlook: #threat; implications: 'Dependence on vendors and managed service providers'; yourself)
]

{ #category : 'build - organisation and governance' }
CosoExamplesRET >> buildOrganisation [
	| group |
	group := enterprise addUnit: (CosoOrganizationalUnit new name: 'RET N.V.'; level: #entity; yourself) under: nil.
	#( 'Metro and Tram Operations' 'Bus Operations' 'Technical Services' 'Customer and Commercial' ) do: [ :n |
		enterprise addUnit: (CosoOrganizationalUnit new name: n; level: #division; yourself) under: group ].
	#( 'Control Centre (OCC)' 'IT and Digital' 'Security Office' 'Finance and Legal' ) do: [ :n |
		enterprise addUnit: (CosoOrganizationalUnit new name: n; level: #function; yourself) under: group ].
	#( #('Noor Hendriks' 'CEO' 'RET N.V.')
		#('Daan Mulder' 'CFO' 'Finance and Legal')
		#('Sanne Bos' 'COO' 'Metro and Tram Operations')
		#('Ravi Kapoor' 'CIO' 'IT and Digital')
		#('Lotte Kramer' 'CISO' 'Security Office')
		#('Milan Jovanovic' 'OT Security Manager' 'Technical Services')
		#('Femke Dekker' 'Head of Technical Services' 'Technical Services')
		#('Tariq Haddad' 'Head of Control Centre' 'Control Centre (OCC)')
		#('Eva Smit' 'Head of Customer and Commercial' 'Customer and Commercial')
		#('Joris Peeters' 'Head of Legal' 'Finance and Legal')
		#('Sofie Maas' 'Head of HR' 'Finance and Legal') ) do: [ :spec |
			enterprise addPerson: (CosoPerson new
				name: spec first; role: spec second; unit: (enterprise unitNamed: spec third); yourself) ].
	enterprise unitNamed: 'RET N.V.'.
	(enterprise unitNamed: 'RET N.V.') head: (self person: 'CEO').
	(enterprise unitNamed: 'Metro and Tram Operations') head: (self person: 'COO').
	(enterprise unitNamed: 'IT and Digital') head: (self person: 'CIO').
	(enterprise unitNamed: 'Security Office') head: (self person: 'CISO').
	(enterprise unitNamed: 'Technical Services') head: (self person: 'Head of Technical Services').
	(enterprise unitNamed: 'Control Centre (OCC)') head: (self person: 'Head of Control Centre').
	(enterprise unitNamed: 'Customer and Commercial') head: (self person: 'Head of Customer and Commercial').
	(enterprise unitNamed: 'Finance and Legal') head: (self person: 'CFO')
]

{ #category : 'build - review reporting principles' }
CosoExamplesRET >> buildPrincipleAssessments [
	| maturities |
	maturities := #(3 3 2 2 2 3 3 2 3 2 3 3 3 2 2 3 2 3 3 3).
	enterprise framework principles doWithIndex: [ :principle :i |
		| impl |
		impl := enterprise
			implementPrinciple: principle maturity: (maturities at: i)
			owner: (self person: 'CISO') evidence: #().
		(maturities at: i) <= 2 ifTrue: [ impl gaps: 'Not yet consistently evidenced across IT, cloud and OT.' ] ].
	(enterprise implementationFor: (enterprise framework principleNumbered: 1)) evidence add: (enterprise governanceBodyNamed: 'Raad van Commissarissen (Supervisory Board)').
	(enterprise implementationFor: (enterprise framework principleNumbered: 7)) evidence add: enterprise riskAppetite.
	(enterprise implementationFor: (enterprise framework principleNumbered: 10)) evidence add: programme.
	(enterprise implementationFor: (enterprise framework principleNumbered: 14)) evidence add: enterprise portfolioView.
	(enterprise implementationFor: (enterprise framework principleNumbered: 20)) evidence addAll: enterprise reports
]

{ #category : 'build - programme' }
CosoExamplesRET >> buildProgramme [
	programme := CosoCyberProgramme new
		name: 'RET cyber compliance and OT security programme';
		description: 'Maps NIS2, Cbw, Wwke, IEC 62443, ISO 27001 and BIO2 requirements onto shared controls, and models IT, cloud and OT as IEC 62443 zones and conduits.';
		yourself.
	enterprise cyberProgramme: programme.
	self buildRegulations.
	self buildRequirements.
	self buildZones.
	self addPhysicalControlsToZones.
	self buildAssets.
	self buildConduits.
	self assertOtPatchRequirement
]

{ #category : 'build - programme' }
CosoExamplesRET >> buildRegulations [
	| spec |
	spec := {
		{ 'NIS2' . #directive . 'European Commission and national competent authorities' . 'Directive (EU) 2022/2555' . #mandatory . 'Transposed in the Netherlands by the Cbw. Art. 20 (governance), 21 (measures) and 23 (reporting) drive the controls.' } .
		{ 'Cbw' . #law . 'ILT (transport supervisor); NCSC as CSIRT and registration point' . 'Stb. 2026, 187 with Cyberbeveiligingsbesluit (Stb. 2026, 189) and Cyberbeveiligingsregeling IenW' . #mandatory . 'RET is a critical entity under the Wwke and therefore an essential entity under the Cbw by operation of law: proactive supervision, fines up to EUR 10 million or 2 percent of turnover, board accountability. No prescribed framework; IEC 62443 or ISO 27001 may be used if the duties are covered.' } .
		{ 'Wwke' . #law . 'Designating ministry and sector competent authority (to be confirmed for public transport)' . 'Stb. 2026, 188 with Besluit weerbaarheid kritieke entiteiten (Stb. 2026, 190); implements CER Directive (EU) 2022/2557' . #mandatory . 'RET is a critical entity. Designation date ASSUMED 15 Aug 2026: risk assessment due 9 months and duty-of-care measures 10 months after designation. All-hazards physical resilience, personnel security and 24-hour incident notification.' } .
	{ 'IEC 62443' . #standard . 'IEC / ISA' . 'IEC 62443 series (2-1, 2-3, 2-4, 3-2, 3-3, 4-1, 4-2)' . #voluntary . 'Chosen OT security framework: zones and conduits, security levels, supplier requirements.' } .
		{ 'ISO 27001' . #standard . 'ISO/IEC' . 'ISO/IEC 27001:2022 with ISO/IEC 27002:2022 Annex A controls' . #voluntary . 'ISMS covering corporate IT and cloud; scope to be extended to OT.' } .
		{ 'BIO2' . #baseline . 'BZK / CIP' . 'BIO2 v1.3 (Stcrt. 2026, 7416), based on ISO 27001 and ISO 27002:2022' . #contractual . 'Mandatory under the Cbw for the sector Overheid. For a municipally owned company it applies where the shareholder or concession expects it (to be confirmed).' } }.
	spec do: [ :s |
		programme addRegulation: (CosoRegulation new
			name: s first; kind: s second; authority: s third; version: s fourth;
			applicability: s fifth; applicabilityNote: (s at: 6); yourself) ].
	(programme regulationNamed: 'Cbw') inForceSince: (Date year: 2026 month: 8 day: 15).
	(programme regulationNamed: 'Cbw') addReportingObligation: (CosoReportingObligation new
		name: 'Significant incident reporting (NIS2 Art. 23, Cbw)';
		trigger: 'Significant incident, including a realistic chance of significant impact. Public transport (IenW regulation): outage of 4 hours or more and 100,000 or more passengers affected; planned maintenance excluded.';
		recipients: 'Sector CSIRT (NCSC) and competent authority ILT through the joint reporting point';
		thresholdHours: 4; thresholdPassengers: 100000;
		steps: (OrderedCollection new
			add: 'Early warning' -> 24;
			add: 'Incident notification' -> 72;
			add: 'Final report (about one month)' -> 720;
			yourself);
		yourself).
	(programme regulationNamed: 'Wwke') inForceSince: (Date year: 2026 month: 8 day: 15).
	(programme regulationNamed: 'Wwke') addReportingObligation: (CosoReportingObligation new
		name: 'Significant incident notification (Wwke / CER)';
		trigger: 'Incident that significantly disrupts or could significantly disrupt the essential service, whether cyber or physical.';
		recipients: 'Competent authority under the Wwke (to be confirmed for public transport)';
		steps: (OrderedCollection new
			add: 'Initial notification' -> 24;
			add: 'Detailed report (about one month)' -> 720;
			yourself);
		yourself)
]

{ #category : 'build - programme' }
CosoExamplesRET >> buildRequirements [
	self requirementSpecs do: [ :s |
		| requirement |
		requirement := CosoRequirement new
			name: s third; reference: s second; theme: s fourth;
			owner: (self person: 'CISO'); yourself.
		(s at: 5) do: [ :key | requirement addControl: (self c: key) ].
		s size > 5 ifTrue: [ requirement assertedStatus: (s at: 6) ].
		(programme regulationNamed: s first) addRequirement: requirement ]
]

{ #category : 'build - review reporting principles' }
CosoExamplesRET >> buildReviewAndReporting [
	| change |
	change := enterprise addChange: (CosoSubstantialChange new
		name: 'Cbw and Wwke in force since 15 August 2026'; kind: #external;
		detectedOn: (Date year: 2026 month: 8 day: 15);
		response: 'Entity registration, board approval of measures, reporting clock, ILT engagement'; status: #responding; yourself).
	change affectedObjectives add: (enterprise objectiveMatching: 'readiness').
	enterprise addChange: (CosoSubstantialChange new
		name: 'Migration of corporate workloads to Azure landing zone'; kind: #internal;
		detectedOn: (CosoExamples date: 300); response: 'Guardrails, private endpoints, Sentinel onboarding'; status: #closed; yourself).
	enterprise addChange: (CosoSubstantialChange new
		name: 'Depot charging infrastructure for the zero-emission fleet'; kind: #internal;
		detectedOn: (CosoExamples date: 240); response: 'OCPP security profile 3 and zone SL-T 2 for depots'; status: #responding; yourself).
	enterprise addReview: (CosoPerformanceReview new
		name: 'Post-incident review: AiTM phishing'; reviewedOn: (CosoExamples date: 40);
		reviewer: (enterprise governanceBodyNamed: 'Cyber and Safety Steering Committee'); scope: #incident;
		conclusion: 'Detection worked; legacy MFA methods were the root cause.';
		findings: (OrderedCollection with: 'SMS MFA still permitted for some staff' with: 'Token protection not yet enforced for all apps');
		objectivesReviewed: (OrderedCollection with: (enterprise objectiveMatching: 'disruption'));
		yourself).
	enterprise addReview: (CosoPerformanceReview new
		name: 'Quarterly cyber and OT performance review'; reviewedOn: (CosoExamples date: 12);
		reviewer: (enterprise governanceBodyNamed: 'Audit and Risk Committee'); scope: #quarterly;
		conclusion: 'MTTD for OT and SL gaps in legacy zones are the main off-tolerance items.';
		findings: (OrderedCollection with: 'Traction power and station systems below SL-T' with: 'Two OT assets lack documented patch exceptions');
		objectivesReviewed: enterprise objectives asOrderedCollection; yourself).
	enterprise addImprovementAction: (CosoImprovementAction new name: 'Document or remediate the two undocumented OT patch exceptions'; source: 'Quarterly review'; owner: (self person: 'OT Security Manager'); dueDate: (Date today addDays: 21); status: #inProgress; priority: #high; yourself).
	enterprise addImprovementAction: (CosoImprovementAction new name: 'Retire SMS and voice MFA for all staff'; source: 'AiTM post-incident review'; owner: (self person: 'CISO'); dueDate: (CosoExamples date: 5); status: #inProgress; priority: #high; yourself).
	enterprise addImprovementAction: (CosoImprovementAction new name: 'Board cyber training for all members (Cbw art. 24)'; source: 'Cbw readiness'; owner: (self person: 'CEO'); dueDate: (Date year: 2027 month: 6 day: 30); status: #planned; priority: #medium; yourself).
	enterprise addImprovementAction: (CosoImprovementAction new name: 'Introduce encrypted protocol gateways on OCC-to-field conduits'; source: 'IEC 62443 gap analysis'; owner: (self person: 'Head of Technical Services'); dueDate: (Date today addDays: 400); status: #planned; priority: #medium; yourself).
	self addWwkeMilestones.
	enterprise addReport: (CosoReport new name: 'Quarterly cyber risk report to the Supervisory Board'; kind: #board; audience: 'Raad van Commissarissen'; frequency: 'Quarterly'; preparedBy: (self person: 'CISO'); lastIssuedOn: (CosoExamples date: 25); topics: (OrderedCollection with: #risk with: #culture with: #performance); yourself).
	enterprise addReport: (CosoReport new name: 'Monthly OT security dashboard'; kind: #management; audience: 'Cyber and Safety Steering Committee'; frequency: 'Monthly'; preparedBy: (self person: 'OT Security Manager'); lastIssuedOn: (CosoExamples date: 8); topics: (OrderedCollection with: #risk with: #performance); yourself).
	enterprise addReport: (CosoReport new name: 'Cbw significant-incident notifications'; kind: #regulatory; audience: 'ILT and NCSC (CSIRT)'; frequency: 'Per incident'; preparedBy: (self person: 'CISO'); topics: (OrderedCollection with: #risk); yourself).
	enterprise addInformationSystem: (CosoInformationSystem new name: 'Microsoft Sentinel and Defender XDR'; purpose: 'Unified detection and response across M365, Entra, Azure and OT'; owner: (self person: 'CISO'); dataSources: (OrderedCollection with: 'Entra sign-in logs' with: 'Defender XDR' with: 'Azure activity logs' with: 'OT NDR alerts'); supportedPrinciples: (OrderedCollection with: (enterprise framework principleNumbered: 10) with: (enterprise framework principleNumbered: 18)); yourself).
	enterprise addInformationSystem: (CosoInformationSystem new name: 'OT asset inventory and NDR platform'; purpose: 'Passive discovery, vulnerability and anomaly detection for OT'; owner: (self person: 'OT Security Manager'); dataSources: (OrderedCollection with: 'SPAN and TAP traffic' with: 'Engineering project files'); supportedPrinciples: (OrderedCollection with: (enterprise framework principleNumbered: 10) with: (enterprise framework principleNumbered: 11)); yourself).
	enterprise addInformationSystem: (CosoInformationSystem new name: 'GRC and compliance register'; purpose: 'Risk register, control testing and framework mappings'; owner: (self person: 'CISO'); dataSources: (OrderedCollection with: 'Control test results' with: 'Audit findings'); supportedPrinciples: (OrderedCollection with: (enterprise framework principleNumbered: 20)); yourself)
]

{ #category : 'build - strategy and risks' }
CosoExamplesRET >> buildRisks [
	| r |
	r := CosoExamples addRiskTo: enterprise id: 'R01' name: 'Train control manipulated via compromised engineering workstation' category: 'Operational Technology' ownerRole: 'Head of Technical Services' unitName: 'Technical Services' objectives: #('safety incident' 'disruption') inherent: #(3 5) residual: #(2 5).
	r cause: 'engineering workstations that bridge maintenance and corporate networks'; riskEvent: 'an attacker alters interlocking or train control configuration'; consequence: 'unsafe states, service stoppage and loss of public trust'.
	r addResponse: (CosoExamples response: #reduce name: 'Harden engineering workstations: allowlisting, removable media control, no internet' status: #inProgress owner: r owner controls: (self controlsFor: #(allowlist otAd))).
	r addResponse: (CosoExamples response: #reduce name: 'Enforce L3.5 DMZ and PAM jump hosts for all maintenance' status: #implemented owner: r owner controls: (self controlsFor: #(otDmz vendorAccess))).
	r recordEvent: (CosoRiskEvent new name: 'Penetration test found default credentials on an HMI'; kind: #nearMiss; occurredOn: (CosoExamples date: 75); actualImpact: 'None (found by tester)'; lessonsLearned: 'Add credential audit to commissioning checklist'; yourself).
	r := CosoExamples addRiskTo: enterprise id: 'R02' name: 'Ransomware spreads from corporate IT into OT and the control centre' category: 'Operational Technology' ownerRole: 'CISO' unitName: 'Security Office' objectives: #('disruption' 'punctuality') inherent: #(4 5) residual: #(3 5).
	r cause: 'shared identity, flat paths and remote tooling between IT and OT'; riskEvent: 'ransomware reaches OCC SCADA servers'; consequence: 'outage of 4 hours or more with over 100,000 passengers affected, triggering Cbw reporting'.
	r addResponse: (CosoExamples response: #reduce name: 'Separate OT forest and enforce segmentation at L3 and L3.5' status: #inProgress owner: r owner controls: (self controlsFor: #(otAd indFw otDmz nac))).
	r addResponse: (CosoExamples response: #reduce name: 'Detect lateral movement with OT NDR and Sentinel' status: #inProgress owner: r owner controls: (self controlsFor: #(otNdr sentinel mde mdi))).
	r addResponse: (CosoExamples response: #reduce name: 'Immutable backups and tested OT restore' status: #inProgress owner: (self person: 'CIO') controls: (self controlsFor: #(immutable otBackup crisisOob))).
	r recordEvent: (CosoRiskEvent new name: 'Malware on corporate laptop contained before the DMZ'; kind: #nearMiss; occurredOn: (CosoExamples date: 35); actualImpact: 'None'; lessonsLearned: 'EDR and DMZ boundary worked as designed'; yourself).
	r := CosoExamples addRiskTo: enterprise id: 'R03' name: 'Vendor remote maintenance access is abused' category: 'Third party' ownerRole: 'OT Security Manager' unitName: 'Technical Services' objectives: #('disruption' 'safety incident') inherent: #(4 4) residual: #(3 3).
	r addResponse: (CosoExamples response: #reduce name: 'Broker all vendor sessions through PAM with approval and recording' status: #inProgress owner: r owner controls: (self controlsFor: #(vendorAccess otDmz caPhishResistant))).
	r addResponse: (CosoExamples response: #share name: 'Contractual security and incident clauses for service providers (62443-2-4)' status: #planned owner: (self person: 'CISO') controls: (self controlsFor: #(supplierDD otSupplierReq))).
	r recordEvent: (CosoRiskEvent new name: 'Vendor technician connected an unapproved laptop in a depot'; occurredOn: (CosoExamples date: 120); actualImpact: 'Contained, no malware found'; rootCause: 'No technical port control in the depot'; yourself).
	r := CosoExamples addRiskTo: enterprise id: 'R04' name: 'Unpatchable legacy OT assets are exploited' category: 'Operational Technology' ownerRole: 'OT Security Manager' unitName: 'Technical Services' objectives: #('disruption' 'target security level') inherent: #(4 4) residual: #(4 3).
	r cause: 'end-of-life components certified with the safety case and patchable only in maintenance windows'; riskEvent: 'a known vulnerability is exploited via an adjacent zone'; consequence: 'loss of supervision or control of traction power or stations'.
	r addResponse: (CosoExamples response: #reduce name: 'Risk-based OT patching with documented deferrals and compensating controls' status: #inProgress owner: r owner controls: (self controlsFor: #(otPatch allowlist indFw otNdr))).
	r addResponse: (CosoExamples response: #avoid name: 'Replace end-of-life components in the renewal programme' status: #planned owner: (self person: 'Head of Technical Services') controls: #()).
	r := CosoExamples addRiskTo: enterprise id: 'R05' name: 'Microsoft 365 account takeover through adversary-in-the-middle phishing' category: 'Technology (IT and Cloud)' ownerRole: 'CIO' unitName: 'IT and Digital' objectives: #('disruption') inherent: #(5 4) residual: #(3 3).
	r cause: 'token theft that bypasses legacy MFA'; riskEvent: 'an attacker takes over mailboxes and registers malicious OAuth apps'; consequence: 'data exfiltration and a foothold for lateral movement'.
	r addResponse: (CosoExamples response: #reduce name: 'Phishing-resistant MFA, token protection and device compliance' status: #inProgress owner: (self person: 'CISO') controls: (self controlsFor: #(caPhishResistant caBaseline idProtection intune))).
	r addResponse: (CosoExamples response: #reduce name: 'Defender XDR for email, endpoint and identity with automated response' status: #implemented owner: r owner controls: (self controlsFor: #(mdo mde mdi))).
	r recordEvent: (CosoRiskEvent new name: 'AiTM phishing campaign: two accounts compromised and contained'; occurredOn: (CosoExamples date: 55); actualImpact: 'Two mailboxes, no lateral movement'; rootCause: 'SMS-based MFA still allowed for some users'; lessonsLearned: 'Retire SMS and voice MFA'; yourself).
	r := CosoExamples addRiskTo: enterprise id: 'R06' name: 'Azure misconfiguration exposes passenger or telemetry data' category: 'Technology (IT and Cloud)' ownerRole: 'CIO' unitName: 'IT and Digital' objectives: #('OVpay' 'readiness') inherent: #(4 4) residual: #(2 3).
	r addResponse: (CosoExamples response: #reduce name: 'Landing-zone guardrails with Azure Policy, private endpoints and CSPM' status: #implemented owner: r owner controls: (self controlsFor: #(azPolicy defCloud azNet kv iac))).
	r := CosoExamples addRiskTo: enterprise id: 'R07' name: 'Hybrid identity compromise gives control of Entra ID and on-premises AD' category: 'Technology (IT and Cloud)' ownerRole: 'CISO' unitName: 'Security Office' objectives: #('disruption' 'OVpay') inherent: #(3 5) residual: #(2 5).
	r addResponse: (CosoExamples response: #reduce name: 'Protect Tier 0: Entra Connect, domain controllers and AD CS; PIM for all roles' status: #inProgress owner: r owner controls: (self controlsFor: #(ad pim mdi))).
	r := CosoExamples addRiskTo: enterprise id: 'R08' name: 'Ticketing or OVpay back end outage or compromise' category: 'Third party' ownerRole: 'Head of Customer and Commercial' unitName: 'Customer and Commercial' objectives: #('OVpay') inherent: #(3 4) residual: #(3 3).
	r addResponse: (CosoExamples response: #share name: 'Contractual availability, audit rights and tested exit with scheme partners' status: #inProgress owner: r owner controls: (self controlsFor: #(supplierDD))).
	r addResponse: (CosoExamples response: #reduce name: 'WAF, mTLS and Sentinel monitoring on ticketing APIs' status: #implemented owner: (self person: 'CIO') controls: (self controlsFor: #(azNet sentinel))).
	r := CosoExamples addRiskTo: enterprise id: 'R09' name: 'Passenger information, CCTV and PA systems manipulated' category: 'Reputational' ownerRole: 'Head of Customer and Commercial' unitName: 'Customer and Commercial' objectives: #('punctuality') inherent: #(3 4) residual: #(2 3).
	r addResponse: (CosoExamples response: #reduce name: 'Isolate station information systems and monitor content integrity' status: #planned owner: (self person: 'OT Security Manager') controls: (self controlsFor: #(indFw otNdr))).
	r := CosoExamples addRiskTo: enterprise id: 'R10' name: 'Supplier lacks a secure development lifecycle for long-lived components' category: 'Third party' ownerRole: 'Head of Technical Services' unitName: 'Technical Services' objectives: #('target security level') inherent: #(3 4) residual: #(3 3).
	r addResponse: (CosoExamples response: #share name: 'Require IEC 62443-4-1 and 4-2 evidence in tenders and contracts' status: #planned owner: r owner controls: (self controlsFor: #(otSupplierReq supplierDD))).
	r := CosoExamples addRiskTo: enterprise id: 'R11' name: 'Privileged account misuse in cloud and OT' category: 'Technology (IT and Cloud)' ownerRole: 'CISO' unitName: 'Security Office' objectives: #('detect') inherent: #(3 4) residual: #(2 3).
	r addResponse: (CosoExamples response: #reduce name: 'JIT privilege, session recording and anomaly detection' status: #inProgress owner: r owner controls: (self controlsFor: #(pim vendorAccess otLogging sentinel))).
	r := CosoExamples addRiskTo: enterprise id: 'R12' name: 'Late or incomplete Cbw/NIS2/Wwke incident reporting' category: 'Compliance' ownerRole: 'Head of Legal' unitName: 'Finance and Legal' objectives: #('readiness') inherent: #(3 4) residual: #(2 4).
	r cause: 'unclear significance criteria and fragmented incident data'; riskEvent: 'the 24-hour Cbw early warning, the 24-hour Wwke notification or the 72-hour Cbw notification is missed'; consequence: 'ILT enforcement, fines and board accountability'.
	r addResponse: (CosoExamples response: #reduce name: 'Single incident classification playbook (Cbw 4h / 100,000 passenger criteria, Wwke criteria) with a combined reporting clock' status: #inProgress owner: (self person: 'CISO') controls: (self controlsFor: #(crisisOob sentinel boardTraining))).
	r := CosoExamples addRiskTo: enterprise id: 'R13' name: 'Loss of Azure region or tenant without tested recovery' category: 'Technology (IT and Cloud)' ownerRole: 'CIO' unitName: 'IT and Digital' objectives: #('OVpay' 'disruption') inherent: #(2 5) residual: #(2 4).
	r addResponse: (CosoExamples response: #reduce name: 'Immutable backups, Site Recovery and an annual regional-failure exercise' status: #inProgress owner: r owner controls: (self controlsFor: #(azBackup immutable crisisOob))).
	r := CosoExamples addRiskTo: enterprise id: 'R14' name: 'Physical intrusion into trackside, substation or tunnel rooms gives access to OT networks' category: 'Operational Technology' ownerRole: 'Head of Technical Services' unitName: 'Technical Services' objectives: #('safety incident' 'disruption') inherent: #(4 4) residual: #(3 4).
	r cause: 'unattended technical rooms with accessible network ports'; riskEvent: 'an intruder connects a device or sabotages equipment'; consequence: 'loss of control or supervision and a notifiable incident under both Cbw and Wwke'.
	r addResponse: (CosoExamples response: #reduce name: 'Harden technical rooms: access control, tamper alarms, disabled unused ports' status: #inProgress owner: r owner controls: (self controlsFor: #(physProtection indFw otNdr))).
	r addResponse: (CosoExamples response: #reduce name: 'Screening and access discipline for staff and contractors' status: #inProgress owner: (self person: 'Head of HR') controls: (self controlsFor: #(personnelScreening))).
	r := CosoExamples addRiskTo: enterprise id: 'R15' name: 'Loss of grid power or telecom connectivity disrupts traction, control centre and radio' category: 'Operational' ownerRole: 'COO' unitName: 'Metro and Tram Operations' objectives: #('punctuality' 'disruption') inherent: #(3 5) residual: #(2 4).
	r cause: 'dependency on energy and telecom providers (cross-sector dependency)'; riskEvent: 'prolonged outage of external supply'; consequence: 'degraded or stopped service across the network'.
	r addResponse: (CosoExamples response: #reduce name: 'Redundant supply, backup power and alternative control centre' status: #inProgress owner: (self person: 'Head of Technical Services') controls: (self controlsFor: #(altPower emergencyPlans resilienceRa))).
	r addResponse: (CosoExamples response: #share name: 'Service-level agreements and joint exercises with energy and telecom providers' status: #planned owner: r owner controls: (self controlsFor: #(supplierDD)))
]

{ #category : 'build - strategy and risks' }
CosoExamplesRET >> buildStrategy [
	| reliable digital cyber green |
	#( 'Strategic' 'Operational' 'Financial' 'Compliance' 'Technology (IT and Cloud)' 'Operational Technology' 'Third party' 'Reputational' ) do: [ :n |
		enterprise addRiskCategory: (CosoRiskCategory new name: n; yourself) ].
	enterprise riskAppetite
		statement: 'Low appetite for risks to passenger safety, OT availability, compliance and reputation; higher appetite for strategic change.';
		approvedBy: (enterprise governanceBodyNamed: 'Raad van Commissarissen (Supervisory Board)');
		approvedOn: (CosoExamples date: 150).
	#( #('Strategic' #high) #('Operational' #moderate) #('Financial' #moderate) #('Compliance' #low)
		#('Technology (IT and Cloud)' #moderate) #('Operational Technology' #low)
		#('Third party' #moderate) #('Reputational' #low) ) do: [ :pair |
			enterprise riskAppetite addCategoryAppetite: (CosoCategoryAppetite new
				category: (enterprise categoryNamed: pair first); acceptableLevel: pair last; yourself) ].
	reliable := enterprise addStrategy: (CosoStrategy new name: 'Safe and reliable service'; timeHorizon: 'Ongoing'; yourself).
	digital := enterprise addStrategy: (CosoStrategy new name: 'Digital customer experience'; timeHorizon: '2026-2028'; rationale: 'Account-based ticketing and real-time information.'; yourself).
	cyber := enterprise addStrategy: (CosoStrategy new name: 'Cyber-resilient operations (IT and OT)'; timeHorizon: '2026-2028'; rationale: 'Meet Cbw duties and protect train and depot control systems.'; yourself).
	green := enterprise addStrategy: (CosoStrategy new name: 'Zero-emission fleet and infrastructure'; timeHorizon: '2026-2030'; yourself).
	cyber addAlternative: (CosoStrategyAlternative new name: 'Rip-and-replace legacy OT'; expectedReturn: 'High'; riskProfile: 'High (cost, safety re-certification)'; yourself).
	cyber addAlternative: (CosoStrategyAlternative new name: 'Segment and monitor, replace at end of life'; expectedReturn: 'Medium'; riskProfile: 'Moderate'; selected: true; yourself).
	cyber addAlternative: (CosoStrategyAlternative new name: 'Accept current posture'; expectedReturn: 'Low'; riskProfile: 'Very high (regulatory, safety)'; yourself).
	reliable addObjective: (CosoBusinessObjective new name: 'Metro and tram punctuality of at least 92 percent'; objectiveType: #operations; measure: 'Punctuality'; unitOfMeasure: '%'; target: 92; toleranceLow: 88; actual: 90.5; owner: (self person: 'COO'); unit: (enterprise unitNamed: 'Metro and Tram Operations'); yourself).
	reliable addObjective: (CosoBusinessObjective new name: 'No safety incident caused by compromised control systems'; objectiveType: #operations; measure: 'Cyber-caused safety incidents'; unitOfMeasure: 'count'; target: 0; toleranceHigh: 0; actual: 0; owner: (self person: 'Head of Technical Services'); unit: (enterprise unitNamed: 'Technical Services'); yourself).
	digital addObjective: (CosoBusinessObjective new name: 'Ticketing and OVpay availability of at least 99.9 percent'; objectiveType: #operations; measure: 'Availability'; unitOfMeasure: '%'; target: 99.9; toleranceLow: 99.5; actual: 99.7; owner: (self person: 'Head of Customer and Commercial'); unit: (enterprise unitNamed: 'Customer and Commercial'); yourself).
	cyber addObjective: (CosoBusinessObjective new name: 'No cyber-related service disruption of 4 hours or more'; objectiveType: #compliance; measure: 'Disruptions at or above ILT threshold'; unitOfMeasure: 'count'; target: 0; toleranceHigh: 0; actual: 0; owner: (self person: 'CISO'); unit: (enterprise unitNamed: 'Security Office'); yourself).
	cyber addObjective: (CosoBusinessObjective new name: 'Cbw, NIS2 and Wwke requirement readiness of at least 90 percent'; objectiveType: #compliance; measure: 'Readiness'; unitOfMeasure: '%'; target: 90; toleranceLow: 80; owner: (self person: 'CISO'); unit: (enterprise unitNamed: 'Security Office'); yourself).
	cyber addObjective: (CosoBusinessObjective new name: 'All IEC 62443 zones at target security level'; objectiveType: #operations; measure: 'Zones at SL-T'; unitOfMeasure: '%'; target: 100; toleranceLow: 80; owner: (self person: 'OT Security Manager'); unit: (enterprise unitNamed: 'Technical Services'); yourself).
	cyber addObjective: (CosoBusinessObjective new name: 'Mean time to detect OT anomalies under 8 hours'; objectiveType: #operations; measure: 'MTTD (OT)'; unitOfMeasure: 'hours'; target: 4; toleranceHigh: 8; actual: 14; owner: (self person: 'OT Security Manager'); unit: (enterprise unitNamed: 'Security Office'); yourself).
	green addObjective: (CosoBusinessObjective new name: 'Zero-emission share of the bus fleet of at least 50 percent'; objectiveType: #strategic; measure: 'Zero-emission share'; unitOfMeasure: '%'; target: 50; toleranceLow: 40; actual: 38; owner: (self person: 'COO'); unit: (enterprise unitNamed: 'Bus Operations'); yourself)
]

{ #category : 'build - zones assets conduits' }
CosoExamplesRET >> buildZones [
	self zone: #trackside name: 'Trackside signalling' level: 1 domain: #ot target: 3 fr: #(2 2 2 1 3 1 2) criticality: 5 description: 'Interlockings, axle counters and point machine controllers. Safety-certified; changes need re-certification.' controls: #(indFw otBackup).
	self zone: #traction name: 'Traction power SCADA' level: 1 domain: #ot target: 3 fr: #(2 2 1 1 2 1 2) criticality: 5 description: 'Substation RTUs and SCADA front end speaking IEC 60870-5-104.' controls: #(indFw).
	self zone: #stations name: 'Stations and tunnel systems' level: 2 domain: #ot target: 3 fr: #(1 1 1 1 2 1 1) criticality: 4 description: 'Tunnel ventilation, fire detection, lifts and building management (BACnet, Modbus). Life-safety relevant.' controls: #().
	self zone: #depot name: 'Depots and e-bus charging' level: 2 domain: #ot target: 2 fr: #(2 2 2 3 2 2 2) criticality: 3 description: 'Charging infrastructure (OCPP), depot access control and wash plants.' controls: #(ocppSec).
	self zone: #occ name: 'Control centre SCADA and radio' level: 3 domain: #ot target: 3 fr: #(3 2 3 2 3 2 3) criticality: 5 description: 'OCC SCADA servers, operator HMIs and radio dispatch.' controls: #(indFw otNdr otLogging).
	self zone: #rollingStock name: 'Rolling stock networks' level: 1 domain: #ot target: 3 fr: #(2 2 2 2 2 1 2) criticality: 5 description: 'Onboard TCMS, passenger information and CCTV; depot Wi-Fi offload.' controls: #().
	self zone: #otEng name: 'OT engineering and maintenance' level: 3 domain: #ot target: 3 fr: #(3 3 2 2 3 2 2) criticality: 4 description: 'Engineering workstations, historian and patch staging.' controls: #(allowlist otAd).
	self zone: #dmz name: 'Industrial DMZ' level: 3.5 domain: #dmz target: 3 fr: #(3 3 3 3 3 3 3) criticality: 5 description: 'The only path between IT/cloud/vendors and OT: PAM jump hosts, historian replica, patch relay, log collectors.' controls: #(otDmz indFw diode vendorAccess otNdr).
	self zone: #corpIt name: 'Corporate IT (on-premises)' level: 4 domain: #it target: nil fr: nil criticality: 4 description: 'Datacentres, Active Directory, endpoints and core network.' controls: #(nac ad mde vulnMgmt).
	self zone: #m365 name: 'Microsoft 365 and Entra ID' level: 5 domain: #cloud target: nil fr: nil criticality: 4 description: 'Tenant with Exchange Online, SharePoint, Teams, Intune and Defender XDR; identity provider for staff.' controls: #(caPhishResistant caBaseline pim idProtection mdo purview intune).
	self zone: #azCorp name: 'Azure corporate workloads' level: 5 domain: #cloud target: nil fr: nil criticality: 4 description: 'Landing-zone subscriptions: ticketing back end, passenger app and charging management (West Europe).' controls: #(azPolicy azNet kv iac azBackup).
	self zone: #azOt name: 'Azure OT analytics' level: 5 domain: #cloud target: nil fr: nil criticality: 3 description: 'Receives one-way telemetry from the DMZ for predictive maintenance; no path back into OT.' controls: #(azPolicy kv).
	self zone: #azPlatform name: 'Azure platform and security' level: 5 domain: #cloud target: nil fr: nil criticality: 5 description: 'Sentinel and Log Analytics, Key Vault, Defender for Cloud, management groups and policy.' controls: #(sentinel defCloud kv azPolicy).
	self zone: #ticketing name: 'Ticketing and OVpay partners' level: 5 domain: #external target: nil fr: nil criticality: 4 description: 'Third-party and scheme-operator systems for account-based ticketing.' controls: #(supplierDD).
	self zone: #vendor name: 'Vendor and contractor remote access' level: 5 domain: #external target: nil fr: nil criticality: 4 description: 'Signalling, rolling stock and charger suppliers performing remote maintenance.' controls: #(vendorAccess supplierDD)
]

{ #category : 'build' }
CosoExamplesRET >> c: aKey [
	^ catalog at: aKey
]

{ #category : 'build - zones assets conduits' }
CosoExamplesRET >> conduit: aFromKey to: aToKey protocols: someProtocols encrypted: aBoolean target: aTarget achieved: anAchieved controls: someKeys direction: aDirection [
	| conduit |
	conduit := CosoConduit new
		fromZone: (zoneMap at: aFromKey); toZone: (zoneMap at: aToKey);
		encrypted: aBoolean; slTarget: aTarget; slAchieved: anAchieved;
		direction: aDirection; yourself.
	conduit protocols addAll: someProtocols.
	someKeys do: [ :k | conduit controls add: (self c: k) ].
	conduit name: conduit displayName.
	^ programme addConduit: conduit
]

{ #category : 'build - control catalog' }
CosoExamplesRET >> controlSpecs [
	^ {
	{ #caPhishResistant . 'Conditional Access: phishing-resistant MFA (FIDO2, Windows Hello) for admins and OT-access roles' . #preventive . #automated . #effective . 'CISO' } .
	{ #caBaseline . 'Conditional Access baseline: compliant device, block legacy auth, token protection, CAE' . #preventive . #automated . #partial . 'CISO' } .
	{ #pim . 'Entra PIM: just-in-time privileged roles, monitored break-glass accounts, no standing Global Admin' . #preventive . #automated . #effective . 'CISO' } .
	{ #idProtection . 'Entra ID Protection: risk-based sign-in and user-risk policies' . #detective . #automated . #effective . 'CISO' } .
	{ #mdo . 'Defender for Office 365 (Safe Links, Safe Attachments, ZAP) and DMARC p=reject' . #preventive . #automated . #effective . 'CIO' } .
	{ #mde . 'Defender for Endpoint EDR with attack surface reduction rules on corporate endpoints' . #detective . #automated . #effective . 'CIO' } .
	{ #mdi . 'Defender for Identity sensors on domain controllers (identity threat detection)' . #detective . #automated . #partial . 'CISO' } .
	{ #intune . 'Intune device compliance and Windows LAPS' . #preventive . #automated . #partial . 'CIO' } .
	{ #purview . 'Purview sensitivity labels and DLP for Exchange, SharePoint and Teams' . #preventive . #automated . #partial . 'CIO' } .
	{ #sentinel . 'Microsoft Sentinel SIEM with M365, Entra, Azure and OT detections plus 24x7 MDR' . #detective . #automated . #partial . 'CISO' } .
	{ #azPolicy . 'Azure Policy guardrails: deny public storage, require private endpoints, allowed regions' . #preventive . #automated . #effective . 'CIO' } .
	{ #defCloud . 'Defender for Cloud (CSPM and workload protection) with regulatory compliance dashboards' . #detective . #automated . #partial . 'CISO' } .
	{ #kv . 'Key Vault with RBAC and purge protection, managed identities, no secrets in code' . #preventive . #automated . #effective . 'CIO' } .
	{ #azBackup . 'Azure Backup immutable vaults and Site Recovery for critical workloads' . #corrective . #automated . #partial . 'CIO' } .
	{ #azNet . 'Hub-and-spoke network with Azure Firewall, NSGs, WAF and DDoS protection' . #preventive . #automated . #effective . 'CIO' } .
	{ #iac . 'Infrastructure as code with policy-as-code scanning and workload identity federation in CI/CD' . #preventive . #automated . #effective . 'CIO' } .
	{ #nac . '802.1X network access control and segmentation of the corporate network' . #preventive . #automated . #partial . 'CIO' } .
	{ #ad . 'Active Directory tiering, Entra Connect as Tier 0, hardened AD CS, password protection' . #preventive . #manual . #partial . 'CISO' } .
	{ #vulnMgmt . 'Risk-based vulnerability management with remediation SLAs for IT and cloud' . #detective . #automated . #effective . 'CISO' } .
	{ #immutable . '3-2-1-1-0 backups with immutable offline copy and quarterly restore test' . #corrective . #automated . #partial . 'CIO' } .
	{ #awareness . 'Awareness programme with phishing simulation and role-based training including OT staff' . #preventive . #manual . #effective . 'CISO' } .
	{ #boardTraining . 'Management board cyber training and formal approval of measures (Cbw art. 24)' . #preventive . #manual . #partial . 'CISO' } .
	{ #supplierDD . 'Supplier security due diligence and contract clauses (audit rights, incident notice, exit)' . #preventive . #manual . #partial . 'CISO' } .
	{ #crisisOob . 'Crisis runbooks with out-of-band communications not dependent on Microsoft 365; tabletop twice a year' . #corrective . #manual . #partial . 'CISO' } .
	{ #isms . 'ISO 27001 ISMS: risk assessment, Statement of Applicability, internal audit, management review' . #preventive . #manual . #partial . 'CISO' } .
	{ #assetInv . 'Asset inventory (CMDB) including OT assets from passive discovery' . #detective . #automated . #partial . 'OT Security Manager' } .
	{ #zcModel . 'Zone and conduit model with SL-T per IEC 62443-3-2, owned by the OT security architect' . #preventive . #manual . #partial . 'OT Security Manager' } .
	{ #indFw . 'Industrial firewalls with protocol-aware inspection at zone boundaries (L3 and L3.5)' . #preventive . #automated . #partial . 'OT Security Manager' } .
	{ #diode . 'Unidirectional gateway for historian-to-Azure telemetry; no cloud-to-OT control path' . #preventive . #automated . #effective . 'OT Security Manager' } .
	{ #otNdr . 'Passive OT network monitoring (NDR) on TAP/SPAN, integrated with Sentinel' . #detective . #automated . #partial . 'OT Security Manager' } .
	{ #otDmz . 'Industrial DMZ (L3.5) with PAM jump hosts for all IT and vendor access to OT' . #preventive . #automated . #effective . 'OT Security Manager' } .
	{ #vendorAccess . 'Vendor remote access: just-in-time approval, MFA, session recording' . #preventive . #manual . #partial . 'OT Security Manager' } .
	{ #otPatch . 'Risk-based OT patch management (IEC 62443-2-3) with documented deferrals and compensating controls' . #corrective . #manual . #partial . 'OT Security Manager' } .
	{ #allowlist . 'Application allowlisting and removable media control on HMIs and engineering workstations' . #preventive . #automated . #partial . 'OT Security Manager' } .
	{ #otBackup . 'Offline golden images and PLC/RTU logic backups with restore tests per site' . #corrective . #manual . #partial . 'OT Security Manager' } .
	{ #otAd . 'Separate OT Active Directory forest without trust to corporate; tiered administration' . #preventive . #manual . #partial . 'OT Security Manager' } .
	{ #otSupplierReq . 'Procurement clauses: IEC 62443-4-1 SDL, 4-2 component certification, 2-4 for service providers' . #preventive . #manual . #untested . 'OT Security Manager' } .
	{ #ocppSec . 'OCPP security profile 3 (mutual TLS) for e-bus charging back ends' . #preventive . #automated . #partial . 'OT Security Manager' } .
	{ #otLogging . 'OT log collection through DMZ collectors with time synchronisation' . #detective . #automated . #partial . 'OT Security Manager' } .
	{ #resilienceRa . 'Critical-entity risk and resilience assessment including dependencies on energy, telecom and municipal services' . #preventive . #manual . #partial . 'COO' } .
	{ #physProtection . 'Physical protection of stations, depots, tunnels, substations and technical rooms: perimeter, access control, intrusion detection, CCTV' . #preventive . #manual . #partial . 'Head of Technical Services' } .
	{ #emergencyPlans . 'Emergency and crisis plans with alert routines and joint exercises with emergency services' . #corrective . #manual . #partial . 'COO' } .
	{ #altPower . 'Redundant power and communications for OCC, traction and tunnel safety systems; alternative control centre' . #corrective . #manual . #partial . 'Head of Technical Services' } .
	{ #personnelScreening . 'Screening of staff and contractors in critical roles; roles and responsibilities policy' . #preventive . #manual . #partial . 'Head of HR' } }
]

{ #category : 'build' }
CosoExamplesRET >> controlsFor: aCollectionOfKeys [
	^ aCollectionOfKeys collect: [ :k | self c: k ]
]

{ #category : 'build - Wwke' }
CosoExamplesRET >> designationDate [
	"ASSUMPTION: replace with the date on RET designation notice. The 9 and 10 month deadlines run from it."
	^ Date year: 2026 month: 8 day: 15
]

{ #category : 'build - linking' }
CosoExamplesRET >> finishObjectivesAndIndicators [
	(enterprise objectiveMatching: 'readiness') actual: (programme readinessPercentOf: #('NIS2' 'Cbw' 'Wwke')).
	(enterprise objectiveMatching: 'target security level') actual: ((programme iacsZones select: [ :z | z gap <= 0 ]) size / programme iacsZones size * 100) rounded.
	CosoExamples
		addIndicatorTo: (enterprise riskWithId: 'R04')
		name: 'OT assets with undocumented patch exception' unit: 'count'
		direction: #higherIsWorse warning: 1 critical: 5
		readings: { 9 . 5 . programme undocumentedExceptions size }.
	CosoExamples addIndicatorTo: (enterprise riskWithId: 'R02') name: 'Mean time to detect OT anomalies' unit: 'hours' direction: #higherIsWorse warning: 8 critical: 24 readings: #(20 16 14).
	CosoExamples addIndicatorTo: (enterprise riskWithId: 'R03') name: 'Vendor sessions without approval or recording' unit: 'count' direction: #higherIsWorse warning: 1 critical: 3 readings: #(4 2 1).
	CosoExamples addIndicatorTo: (enterprise riskWithId: 'R05') name: 'Privileged users with phishing-resistant MFA' unit: '%' direction: #lowerIsWorse warning: 90 critical: 70 readings: #(60 85 95).
	CosoExamples addIndicatorTo: (enterprise riskWithId: 'R06') name: 'Azure resources non-compliant with policy' unit: '%' direction: #higherIsWorse warning: 5 critical: 10 readings: #(14 9 6).
	CosoExamples addIndicatorTo: (enterprise riskWithId: 'R12') name: 'Hours to decide incident significance' unit: 'hours' direction: #higherIsWorse warning: 6 critical: 12 readings: #(10 7 5).
	CosoExamples addIndicatorTo: (enterprise riskWithId: 'R13') name: 'Age of last successful restore test' unit: 'days' direction: #higherIsWorse warning: 90 critical: 180 readings: #(200 150 100)
]

{ #category : 'build - linking' }
CosoExamplesRET >> linkRisksToZones [
	#( #('R01' #(trackside otEng dmz)) #('R02' #(corpIt dmz occ otEng)) #('R03' #(vendor dmz otEng depot))
		#('R04' #(traction stations trackside otEng occ)) #('R05' #(m365 corpIt)) #('R06' #(azCorp azOt azPlatform))
		#('R07' #(corpIt m365 azPlatform)) #('R08' #(azCorp ticketing)) #('R09' #(stations rollingStock))
		#('R10' #(trackside traction occ rollingStock)) #('R11' #(m365 azPlatform dmz)) #('R12' #(azPlatform))
		#('R13' #(azCorp azPlatform m365)) #('R14' #(trackside traction stations occ depot)) #('R15' #(traction occ stations rollingStock)) ) do: [ :pair |
			programme
				linkRisk: (enterprise riskWithId: pair first)
				toZones: (pair last collect: [ :k | zoneMap at: k ]) ]
]

{ #category : 'build' }
CosoExamplesRET >> person: aRole [
	^ enterprise personWithRole: aRole
]

{ #category : 'build - programme' }
CosoExamplesRET >> requirementSpecs [
	^ {
	{ 'NIS2' . 'Art. 20' . 'Management body approves and oversees measures and is trained' . #governance . #(boardTraining isms) } .
	{ 'NIS2' . 'Art. 21(2)(a)' . 'Risk analysis and information system security policies' . #riskManagement . #(isms zcModel assetInv) } .
	{ 'NIS2' . 'Art. 21(2)(b)' . 'Incident handling' . #incidentHandling . #(sentinel otNdr crisisOob) } .
	{ 'NIS2' . 'Art. 21(2)(c)' . 'Business continuity, backup, disaster recovery and crisis management' . #continuity . #(immutable azBackup otBackup crisisOob) } .
	{ 'NIS2' . 'Art. 21(2)(d)' . 'Supply chain security' . #supplyChain . #(supplierDD otSupplierReq vendorAccess) } .
	{ 'NIS2' . 'Art. 21(2)(e)' . 'Secure acquisition, development, maintenance and vulnerability handling' . #secureDevelopment . #(vulnMgmt otPatch iac azPolicy otSupplierReq) } .
	{ 'NIS2' . 'Art. 21(2)(f)' . 'Assessing the effectiveness of risk-management measures' . #governance . #(isms defCloud) } .
	{ 'NIS2' . 'Art. 21(2)(g)' . 'Cyber hygiene and training' . #awareness . #(awareness mdo intune) } .
	{ 'NIS2' . 'Art. 21(2)(h)' . 'Cryptography and encryption' . #cryptography . #(kv ocppSec) } .
	{ 'NIS2' . 'Art. 21(2)(i)' . 'HR security, access control and asset management' . #accessControl . #(pim ad assetInv otAd) } .
	{ 'NIS2' . 'Art. 21(2)(j)' . 'MFA, secured and emergency communications' . #accessControl . #(caPhishResistant caBaseline crisisOob) } .
	{ 'NIS2' . 'Art. 23' . 'Incident reporting: early warning, notification, final report' . #incidentHandling . #(crisisOob sentinel) } .
	{ 'Cbw' . 'Art. 24(1)' . 'Board approves the security measures' . #governance . #(boardTraining) } .
	{ 'Cbw' . 'Art. 24(2)' . 'Each board member has the knowledge and completes training' . #governance . #(boardTraining) } .
	{ 'Cbw' . 'Registration' . 'Entity registered with the NCSC' . #governance . #() . #compliant } .
	{ 'Cbw' . 'Cbb duty of care' . 'Minimum measure categories: incidents, continuity, backup, crisis, supply chain, access, authentication, awareness' . #riskManagement . #(isms sentinel immutable supplierDD pim caPhishResistant awareness crisisOob) } .
	{ 'Cbw' . 'Cbb reporting' . 'Staged significant-incident reporting to CSIRT and ILT' . #incidentHandling . #(crisisOob sentinel) } .
	{ 'Cbw' . 'IenW monitoring' . 'Document monitoring, measurement, analysis and evaluation in the management system' . #governance . #(isms sentinel) } .
	{ 'Cbw' . 'IenW continuity' . 'Continuity and backup including recovery time and point, backup integrity and retention' . #continuity . #(immutable azBackup otBackup) } .
	{ 'Cbw' . 'IenW secure maintenance' . 'Security testing, patch management, vulnerability scans and network segmentation' . #secureDevelopment . #(vulnMgmt otPatch indFw nac otDmz) } .
	{ 'Cbw' . 'IenW privileged access' . 'Access policy covers privileged and system administrator accounts' . #accessControl . #(pim ad vendorAccess) } .
	{ 'Cbw' . 'IenW OT patch deferral' . 'OT patches may be deferred to planned maintenance if motivated and documented' . #otSecurity . #(otPatch) } .
	{ 'Wwke' . 'Art. 14' . 'Risk and resilience assessment of natural and human-made risks including cross-sector dependencies, within 9 months of designation' . #riskManagement . #(resilienceRa isms) } .
	{ 'Wwke' . 'Art. 15 (prevent)' . 'Prevent incidents: physical protection of sites and critical infrastructure, perimeter, detection and access control' . #physical . #(physProtection) } .
	{ 'Wwke' . 'Art. 15 (respond)' . 'Respond to, resist and mitigate incidents: crisis plans, alert routines, cooperation with emergency services' . #incidentHandling . #(emergencyPlans crisisOob) } .
	{ 'Wwke' . 'Art. 15 (recover)' . 'Recover from incidents: business continuity and alternative infrastructure' . #continuity . #(altPower otBackup immutable) } .
	{ 'Wwke' . 'Art. 15 (personnel)' . 'Personnel security: roles and responsibilities, screening of staff and contractors, training and awareness' . #personnel . #(personnelScreening awareness) } .
	{ 'Wwke' . 'Art. 15 (governance)' . 'Policy on roles, authorities and responsibilities for resilience' . #governance . #(boardTraining isms) } .
	{ 'Wwke' . 'Incident reporting' . 'Notify significant incidents to the competent authority within 24 hours and follow up with a detailed report' . #incidentHandling . #(crisisOob sentinel) } .
	{ 'Wwke' . 'Cbw alignment' . 'One incident classification and reporting process for the Cbw and Wwke duties' . #incidentHandling . #(crisisOob sentinel) } .
	{ 'IEC 62443' . '2-1' . 'IACS cybersecurity management system established' . #governance . #(isms assetInv) } .
	{ 'IEC 62443' . '2-3' . 'Patch management in the IACS environment' . #secureDevelopment . #(otPatch) } .
	{ 'IEC 62443' . '2-4' . 'Service provider security capabilities' . #supplyChain . #(otSupplierReq vendorAccess) } .
	{ 'IEC 62443' . '3-2 ZCR 1-3' . 'Partition into zones and conduits and assign target security level' . #network . #(zcModel) } .
	{ 'IEC 62443' . '3-2 ZCR 2 and 5' . 'Detailed cyber risk assessment per zone and conduit' . #riskManagement . #(zcModel isms) } .
	{ 'IEC 62443' . '3-3 FR1 IAC' . 'Identification and authentication control (SR 1.1, 1.3)' . #accessControl . #(otAd vendorAccess otDmz) } .
	{ 'IEC 62443' . '3-3 FR2 UC' . 'Use control (SR 2.1 authorization, SR 2.8 auditable events)' . #accessControl . #(otAd otLogging allowlist) } .
	{ 'IEC 62443' . '3-3 FR3 SI' . 'System integrity (SR 3.2 malicious code, SR 3.4 software integrity)' . #otSecurity . #(allowlist otNdr) } .
	{ 'IEC 62443' . '3-3 FR4 DC' . 'Data confidentiality and use of cryptography (SR 4.1, 4.3)' . #cryptography . #(ocppSec) } .
	{ 'IEC 62443' . '3-3 FR5 RDF' . 'Restricted data flow (SR 5.1 segmentation, SR 5.2 boundary protection)' . #network . #(indFw otDmz diode zcModel) } .
	{ 'IEC 62443' . '3-3 FR6 TRE' . 'Timely response to events (SR 6.1 audit logs, SR 6.2 monitoring)' . #monitoring . #(otNdr otLogging sentinel) } .
	{ 'IEC 62443' . '3-3 FR7 RA' . 'Resource availability (SR 7.3 backup, SR 7.4 recovery)' . #continuity . #(otBackup) } .
	{ 'IEC 62443' . '4-1' . 'Supplier secure product development lifecycle' . #supplyChain . #(otSupplierReq) } .
	{ 'IEC 62443' . '4-2' . 'Component technical security requirements (SL-C)' . #supplyChain . #(otSupplierReq) } .
	{ 'ISO 27001' . 'Cl. 4-5' . 'Context, leadership and information security policy' . #governance . #(isms boardTraining) } .
	{ 'ISO 27001' . 'Cl. 6.1' . 'Risk assessment, treatment and Statement of Applicability' . #riskManagement . #(isms) } .
	{ 'ISO 27001' . 'Cl. 9.2-9.3' . 'Internal audit and management review' . #governance . #(isms defCloud) } .
	{ 'ISO 27001' . 'A.5.9' . 'Inventory of information and other associated assets' . #assetManagement . #(assetInv) } .
	{ 'ISO 27001' . 'A.5.15-5.18' . 'Access control and identity management' . #accessControl . #(pim ad otAd) } .
	{ 'ISO 27001' . 'A.5.19-5.22' . 'Supplier relationships and ICT supply chain' . #supplyChain . #(supplierDD) } .
	{ 'ISO 27001' . 'A.5.23' . 'Information security for use of cloud services' . #cloud . #(azPolicy defCloud supplierDD kv) } .
	{ 'ISO 27001' . 'A.5.24-5.26' . 'Incident management planning and response' . #incidentHandling . #(sentinel crisisOob) } .
	{ 'ISO 27001' . 'A.5.30' . 'ICT readiness for business continuity' . #continuity . #(immutable azBackup otBackup) } .
	{ 'ISO 27001' . 'A.6.3' . 'Awareness, education and training' . #awareness . #(awareness) } .
	{ 'ISO 27001' . 'A.8.2 and A.8.5' . 'Privileged access rights and secure authentication' . #accessControl . #(pim caPhishResistant caBaseline vendorAccess) } .
	{ 'ISO 27001' . 'A.8.7' . 'Protection against malware' . #endpoint . #(mde mdo allowlist) } .
	{ 'ISO 27001' . 'A.8.8' . 'Management of technical vulnerabilities' . #secureDevelopment . #(vulnMgmt otPatch) } .
	{ 'ISO 27001' . 'A.8.9' . 'Configuration management' . #configuration . #(iac azPolicy intune) } .
	{ 'ISO 27001' . 'A.8.13' . 'Information backup' . #continuity . #(immutable azBackup otBackup) } .
	{ 'ISO 27001' . 'A.8.15-8.16' . 'Logging and monitoring activities' . #monitoring . #(sentinel otLogging otNdr) } .
	{ 'ISO 27001' . 'A.8.20-8.22' . 'Network security and segregation of networks' . #network . #(nac azNet indFw otDmz) } .
	{ 'ISO 27001' . 'A.8.24' . 'Use of cryptography' . #cryptography . #(kv ocppSec) } .
	{ 'ISO 27001' . 'A.8.25-8.28' . 'Secure development life cycle' . #secureDevelopment . #(iac otSupplierReq) } .
	{ 'BIO2' . 'Part 1 framework' . 'ISMS structured per ISO 27001, risk-based (replaces the BBN levels)' . #governance . #(isms) } .
	{ 'BIO2' . 'Part 2 measures' . 'Government measures as minimum implementation of ISO 27002 controls; risk may require more' . #riskManagement . #(isms defCloud) } .
	{ 'BIO2' . 'Network and systems' . 'Security of network and information systems, digital and physical' . #network . #(nac indFw azNet) } .
	{ 'BIO2' . 'Up-to-date systems' . 'Keep systems current and remediate vulnerabilities in time' . #secureDevelopment . #(vulnMgmt otPatch) } .
	{ 'BIO2' . 'Audit plan' . 'Annual audit plan with system-specific audit types' . #governance . #(isms) } .
	{ 'BIO2' . 'P and C cycle' . 'Report on information security within the planning and control cycle' . #governance . #(isms) } }
]

{ #category : 'build - zones assets conduits' }
CosoExamplesRET >> zone: aKey name: aName level: aLevel domain: aDomain target: aTarget fr: anArrayOrNil criticality: aCriticality description: aString controls: someKeys [
	| zone |
	zone := CosoNetworkZone new
		name: aName; purdueLevel: aLevel; domain: aDomain; slTarget: aTarget;
		criticality: aCriticality; description: aString;
		owner: (self person: (aDomain = #ot ifTrue: [ 'OT Security Manager' ] ifFalse: [ 'CIO' ]));
		yourself.
	anArrayOrNil ifNotNil: [ :a | zone frVector: a ].
	someKeys do: [ :k | zone addControl: (self c: k) ].
	zoneMap at: aKey put: zone.
	^ programme addZone: zone
]
