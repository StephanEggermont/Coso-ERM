Class {
	#name : 'CosoCyberProgramme',
	#superclass : 'CosoObject',
	#instVars : [
		'enterprise',
		'regulations',
		'zones',
		'conduits'
	],
	#category : 'COSO-ERM-Architecture',
	#package : 'COSO-ERM-Architecture'
}

{ #category : 'model' }
CosoCyberProgramme >> addConduit: aConduit [
	^ conduits add: aConduit
]

{ #category : 'model' }
CosoCyberProgramme >> addRegulation: aRegulation [
	^ regulations add: aRegulation
]

{ #category : 'model' }
CosoCyberProgramme >> addZone: aZone [
	^ zones add: aZone
]

{ #category : 'derived' }
CosoCyberProgramme >> assets [
	^ zones flatCollect: [ :z | z assets ]
]

{ #category : 'reporting clock' }
CosoCyberProgramme >> combinedDeadlinesFrom: aDateAndTime [
	^ (regulations flatCollect: [ :r | r reportingObligations ]) flatCollect: [ :o |
		(o deadlinesFrom: aDateAndTime) collect: [ :a | { o regulation name . a key . a value } ] ]
]

{ #category : 'accessing' }
CosoCyberProgramme >> conduits [
	^ conduits
]

{ #category : 'accessing' }
CosoCyberProgramme >> conduits: anObject [
	conduits := anObject
]

{ #category : 'derived' }
CosoCyberProgramme >> conduitsBelowTarget [
	^ conduits select: [ :c | c gap notNil and: [ c gap > 0 ] ]
]

{ #category : 'derived' }
CosoCyberProgramme >> controls [
	^ self uniqueOf: (self requirements flatCollect: [ :r | r controls ])
]

{ #category : 'accessing' }
CosoCyberProgramme >> enterprise [
	^ enterprise
]

{ #category : 'accessing' }
CosoCyberProgramme >> enterprise: anObject [
	enterprise := anObject
]

{ #category : 'views' }
CosoCyberProgramme >> gtAssetsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Assets';
		priority: 9;
		items: [ self assets asSortedCollection: [ :a :b | a knownVulnerabilities >= b knownVulnerabilities ] ];
		column: 'Asset' text: [ :a | a name ];
		column: 'Zone' text: [ :a | a zone name ] width: 200;
		column: 'Hosting' text: [ :a | self formatValue: a hosting ] width: 80;
		column: 'Lifecycle' text: [ :a | a statusText ] width: 100;
		column: 'Patch policy' text: [ :a | self formatValue: a patchPolicy ] width: 160;
		column: 'Vulns' text: [ :a | a knownVulnerabilities printString ] width: 60
]

{ #category : 'views' }
CosoCyberProgramme >> gtConduitMapFor: aView [
	<gtView>
	^ aView mondrian
		title: 'Zones and conduits';
		priority: 6;
		painting: [ :m |
			m nodes
				stencil: [ :z | CosoUi mapNodeFor: z ];
				with: zones.
			m edges connect: conduits from: #fromZone to: #toZone.
			m layout force ]
]

{ #category : 'views' }
CosoCyberProgramme >> gtConduitsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Conduits';
		priority: 8;
		items: [ conduits ];
		column: 'Conduit' text: [ :c | c displayName ] width: 380;
		column: 'Protocols' text: [ :c | ', ' join: c protocols ];
		column: 'Encrypted' text: [ :c | self formatValue: c encrypted ] width: 80;
		column: 'IT/OT edge' text: [ :c | self formatValue: c crossesOtBoundary ] width: 80;
		column: 'SL' text: [ :c | c statusText ] width: 120
]

{ #category : 'views' }
CosoCyberProgramme >> gtCrosswalkFor: aView [
	<gtView>
	| view |
	view := aView columnedList.
	view
		title: 'Control crosswalk';
		priority: 4;
		items: [ self controls asSortedCollection: [ :a :b |
			(self requirementsSatisfiedBy: a) size >= (self requirementsSatisfiedBy: b) size ] ];
		column: 'Control' text: [ :c | c name ];
		column: 'Effect.' text: [ :c | c statusText ] width: 90;
		column: 'Reqs' text: [ :c | (self requirementsSatisfiedBy: c) size printString ] width: 50.
	regulations do: [ :reg |
		view column: reg name text: [ :c |
			(reg requirements count: [ :r | r controls includes: c ]) printString ] width: 90 ].
	^ view
]

{ #category : 'views' }
CosoCyberProgramme >> gtPatchExceptionsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'OT patch exceptions';
		priority: 10;
		items: [ self patchExceptions asSortedCollection: [ :a :b | a exceptionState >= b exceptionState ] ];
		column: 'Asset' text: [ :a | a name ] width: 300;
		column: 'Zone' text: [ :a | a zone name ] width: 190;
		column: 'Policy' text: [ :a | CosoUi statusText: a patchPolicy ] width: 160;
		column: 'Justification' text: [ :a | CosoUi statusText: a exceptionState ] width: 130;
		column: 'Compensating' text: [ :a | a compensatingControls size printString ] width: 100
]

{ #category : 'views' }
CosoCyberProgramme >> gtPostureFor: aView [
	<gtView>
	^ aView explicit
		title: 'Compliance posture';
		priority: 2;
		stencil: [ CosoUi postureFor: self ]
]

{ #category : 'views' }
CosoCyberProgramme >> gtPurdueFor: aView [
	<gtView>
	^ aView explicit
		title: 'Purdue zones';
		priority: 5;
		stencil: [ CosoUi purdueDiagramFor: self ]
]

{ #category : 'views - reporting clock' }
CosoCyberProgramme >> gtReportingClockFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Reporting clock (Cbw and Wwke)';
		priority: 12;
		items: [ (self combinedDeadlinesFrom: DateAndTime now) asSortedCollection: [ :a :b | a third <= b third ] ];
		column: 'Framework' text: [ :t | t first ] width: 110;
		column: 'Step' text: [ :t | t second ] width: 280;
		column: 'Due if aware now' text: [ :t | t third asString ]
]

{ #category : 'views' }
CosoCyberProgramme >> gtReportingFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Incident reporting';
		priority: 11;
		items: [ regulations flatCollect: [ :r | r reportingObligations ] ];
		column: 'Obligation' text: [ :o | o name ];
		column: 'Recipients' text: [ :o | o recipients ]
]

{ #category : 'views' }
CosoCyberProgramme >> gtRequirementsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'All requirements';
		priority: 3;
		items: [ self requirements asSortedCollection: [ :a :b | a coverage <= b coverage ] ];
		column: 'Framework' text: [ :r | r regulation name ] width: 110;
		column: 'Reference' text: [ :r | r reference ] width: 150;
		column: 'Requirement' text: [ :r | r name ];
		column: 'Controls' text: [ :r | r controls size printString ] width: 70;
		column: 'Status' text: [ :r | r statusText ] width: 110
]

{ #category : 'views' }
CosoCyberProgramme >> gtZoneGapFor: aView [
	<gtView>
	^ aView columnedList
		title: 'SL gap per FR';
		priority: 7;
		items: [ self iacsZones asSortedCollection: [ :a :b | a gap >= b gap ] ];
		column: 'Zone' text: [ :z | z name ] width: 230;
		column: 'SL-T' text: [ :z | z slTarget printString ] width: 50;
		column: 'IAC' text: [ :z | z frText: #iac ] width: 55;
		column: 'UC' text: [ :z | z frText: #uc ] width: 55;
		column: 'SI' text: [ :z | z frText: #si ] width: 55;
		column: 'DC' text: [ :z | z frText: #dc ] width: 55;
		column: 'RDF' text: [ :z | z frText: #rdf ] width: 55;
		column: 'TRE' text: [ :z | z frText: #tre ] width: 55;
		column: 'RA' text: [ :z | z frText: #ra ] width: 55;
		column: 'Overall' text: [ :z | z statusText ] width: 120
]

{ #category : 'derived' }
CosoCyberProgramme >> iacsZones [
	^ zones select: [ :z | z isIacs ]
]

{ #category : 'model' }
CosoCyberProgramme >> initialize [
	super initialize.
	name := 'Cyber programme'.
	regulations := OrderedCollection new.
	zones := OrderedCollection new.
	conduits := OrderedCollection new
]

{ #category : 'model' }
CosoCyberProgramme >> linkRisk: aRisk toZones: aCollection [
	aCollection do: [ :z | z addRisk: aRisk ]
]

{ #category : 'derived' }
CosoCyberProgramme >> overviewPairs [
	^ {
		'Enterprise' -> enterprise .
		'Entity status' -> 'Critical entity (Wwke); essential entity (Cbw) by operation of law' .
		'Frameworks' -> regulations .
		'Requirements' -> self requirements .
		'Controls (distinct)' -> self controls .
		'Zones' -> zones . 'Conduits' -> conduits . 'Assets' -> self assets .
		'Zones below target SL' -> self zonesBelowTarget .
		'Conduits below target SL' -> self conduitsBelowTarget .
		'OT patch exceptions' -> self patchExceptions .
		'Undocumented patch exceptions' -> self undocumentedExceptions }
]

{ #category : 'derived' }
CosoCyberProgramme >> patchExceptions [
	^ self assets select: [ :a | a isPatchException ]
]

{ #category : 'derived' }
CosoCyberProgramme >> readinessPercentOf: aCollectionOfNames [
	| selected |
	selected := self requirements select: [ :r | aCollectionOfNames includes: r regulation name ].
	^ selected isEmpty
		ifTrue: [ 0 ]
		ifFalse: [ ((selected inject: 0 into: [ :s :r | s + r coverage ]) / selected size * 100) rounded ]
]

{ #category : 'model' }
CosoCyberProgramme >> regulationNamed: aString [
	^ regulations detect: [ :r | r name = aString ]
]

{ #category : 'accessing' }
CosoCyberProgramme >> regulations [
	^ regulations
]

{ #category : 'accessing' }
CosoCyberProgramme >> regulations: anObject [
	regulations := anObject
]

{ #category : 'derived' }
CosoCyberProgramme >> requirements [
	^ regulations flatCollect: [ :r | r requirements ]
]

{ #category : 'derived' }
CosoCyberProgramme >> requirementsSatisfiedBy: aControl [
	^ self requirements select: [ :r | r controls includes: aControl ]
]

{ #category : 'derived' }
CosoCyberProgramme >> undocumentedExceptions [
	^ self assets select: [ :a | a exceptionState = #undocumented ]
]

{ #category : 'model' }
CosoCyberProgramme >> zoneNamed: aString [
	^ zones detect: [ :z | z name = aString ]
]

{ #category : 'accessing' }
CosoCyberProgramme >> zones [
	^ zones
]

{ #category : 'accessing' }
CosoCyberProgramme >> zones: anObject [
	zones := anObject
]

{ #category : 'derived' }
CosoCyberProgramme >> zonesAffectedBy: aRisk [
	^ zones select: [ :z | z risks includes: aRisk ]
]

{ #category : 'derived' }
CosoCyberProgramme >> zonesBelowTarget [
	^ self iacsZones select: [ :z | z gap > 0 ]
]
