Class {
	#name : 'CosoNetworkZone',
	#superclass : 'CosoObject',
	#instVars : [
		'purdueLevel',
		'domain',
		'slTarget',
		'frAchieved',
		'criticality',
		'assets',
		'controls',
		'risks',
		'owner'
	],
	#category : 'COSO-ERM-Architecture',
	#package : 'COSO-ERM-Architecture'
}

{ #category : 'scales' }
CosoNetworkZone class >> frKeys [
	^ #(iac uc si dc rdf tre ra)
]

{ #category : 'scales' }
CosoNetworkZone class >> frNames [
	^ Dictionary newFrom: {
		#iac -> 'FR1 Identification and authentication control' .
		#uc -> 'FR2 Use control' .
		#si -> 'FR3 System integrity' .
		#dc -> 'FR4 Data confidentiality' .
		#rdf -> 'FR5 Restricted data flow' .
		#tre -> 'FR6 Timely response to events' .
		#ra -> 'FR7 Resource availability' }
]

{ #category : 'scales' }
CosoNetworkZone class >> purdueLabel: aLevel [
	^ (Dictionary newFrom: {
		0 -> 'L0 Field' . 1 -> 'L1 Basic control' . 2 -> 'L2 Area supervisory' .
		3 -> 'L3 Site operations' . 3.5 -> 'L3.5 Industrial DMZ' .
		4 -> 'L4 Enterprise IT' . 5 -> 'L5 Cloud and external' })
			at: aLevel ifAbsent: [ '?' ]
]

{ #category : 'model' }
CosoNetworkZone >> addAsset: anAsset [
	anAsset zone: self.
	anAsset criticality ifNil: [ anAsset criticality: criticality ].
	^ assets add: anAsset
]

{ #category : 'model' }
CosoNetworkZone >> addControl: aControl [
	^ controls add: aControl
]

{ #category : 'model' }
CosoNetworkZone >> addRisk: aRisk [
	(risks includes: aRisk) ifFalse: [ risks add: aRisk ].
	^ aRisk
]

{ #category : 'accessing' }
CosoNetworkZone >> assets [
	^ assets
]

{ #category : 'accessing' }
CosoNetworkZone >> assets: anObject [
	assets := anObject
]

{ #category : 'model' }
CosoNetworkZone >> captionText [
	^ self isIacs
		ifTrue: [ 'SL-T ', slTarget printString, ' / SL-A ', self slAchieved printString, ' | ', risks size printString, ' risk(s)' ]
		ifFalse: [ assets size printString, ' asset(s) | ', risks size printString, ' risk(s)' ]
]

{ #category : 'accessing' }
CosoNetworkZone >> controls [
	^ controls
]

{ #category : 'accessing' }
CosoNetworkZone >> controls: anObject [
	controls := anObject
]

{ #category : 'accessing' }
CosoNetworkZone >> criticality [
	^ criticality
]

{ #category : 'accessing' }
CosoNetworkZone >> criticality: anObject [
	criticality := anObject
]

{ #category : 'accessing' }
CosoNetworkZone >> domain [
	^ domain
]

{ #category : 'accessing' }
CosoNetworkZone >> domain: anObject [
	domain := anObject
]

{ #category : 'accessing' }
CosoNetworkZone >> frAchieved [
	^ frAchieved
]

{ #category : 'accessing' }
CosoNetworkZone >> frAchieved: anObject [
	frAchieved := anObject
]

{ #category : 'model' }
CosoNetworkZone >> frText: aKey [
	| achieved gapValue |
	(frAchieved isNil or: [ slTarget isNil ]) ifTrue: [ ^ '-' ].
	achieved := frAchieved at: aKey ifAbsent: [ 0 ].
	gapValue := slTarget - achieved.
	^ CosoUi
		styledText: achieved printString, '/', slTarget printString
		level: (gapValue <= 0 ifTrue: [ #low ] ifFalse: [ gapValue = 1 ifTrue: [ #moderate ] ifFalse: [ #critical ] ])
]

{ #category : 'model' }
CosoNetworkZone >> frVector: anArray [
	frAchieved := Dictionary newFrom: (self class frKeys with: anArray collect: [ :k :v | k -> v ])
]

{ #category : 'model' }
CosoNetworkZone >> gap [
	^ (slTarget isNil or: [ frAchieved isNil ]) ifTrue: [ nil ] ifFalse: [ slTarget - self slAchieved ]
]

{ #category : 'model' }
CosoNetworkZone >> gapLevel [
	| g |
	g := self gap.
	g isNil ifTrue: [ ^ #none ].
	g <= 0 ifTrue: [ ^ #low ].
	g = 1 ifTrue: [ ^ #moderate ].
	^ #critical
]

{ #category : 'views' }
CosoNetworkZone >> gtAssetsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Assets';
		priority: 3;
		items: [ assets ];
		column: 'Asset' text: [ :a | a name ];
		column: 'Kind' text: [ :a | self formatValue: a kind ] width: 130;
		column: 'Lifecycle' text: [ :a | a statusText ] width: 100;
		column: 'Patch policy' text: [ :a | self formatValue: a patchPolicy ] width: 160;
		column: 'Vulns' text: [ :a | a knownVulnerabilities printString ] width: 60
]

{ #category : 'views' }
CosoNetworkZone >> gtControlsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Controls in zone';
		priority: 4;
		items: [ controls ];
		column: 'Control' text: [ :c | c name ];
		column: 'Effectiveness' text: [ :c | c statusText ] width: 120
]

{ #category : 'views' }
CosoNetworkZone >> gtFoundationalFor: aView [
	<gtView>
	^ aView explicit
		title: 'Foundational requirements';
		priority: 2;
		stencil: [ CosoUi frBarsFor: self ]
]

{ #category : 'views' }
CosoNetworkZone >> gtRisksFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Risks';
		priority: 5;
		items: [ risks asSortedCollection: [ :a :b | a residualScore >= b residualScore ] ];
		column: 'ID' text: [ :r | r id ] width: 60;
		column: 'Risk' text: [ :r | r name ];
		column: 'Residual' text: [ :r | r residualText ] width: 120
]

{ #category : 'model' }
CosoNetworkZone >> initialize [
	super initialize.
	assets := OrderedCollection new.
	controls := OrderedCollection new.
	risks := OrderedCollection new.
	domain := #ot
]

{ #category : 'model' }
CosoNetworkZone >> isIacs [
	^ slTarget notNil
]

{ #category : 'model' }
CosoNetworkZone >> mapColor [
	^ CosoRatingScale fillColorForLevel: self gapLevel
]

{ #category : 'model' }
CosoNetworkZone >> maxResidual [
	^ risks inject: 0 into: [ :m :r | m max: r residualScore ]
]

{ #category : 'model' }
CosoNetworkZone >> overviewPairs [
	^ super overviewPairs , {
		'Purdue level' -> (self class purdueLabel: purdueLevel) . 'Domain' -> domain .
		'Target SL (SL-T)' -> slTarget . 'Achieved SL (SL-A, lowest FR)' -> self slAchieved .
		'Criticality' -> criticality . 'Owner' -> owner .
		'Assets' -> assets . 'Controls' -> controls . 'Risks' -> risks }
]

{ #category : 'accessing' }
CosoNetworkZone >> owner [
	^ owner
]

{ #category : 'accessing' }
CosoNetworkZone >> owner: anObject [
	owner := anObject
]

{ #category : 'accessing' }
CosoNetworkZone >> purdueLevel [
	^ purdueLevel
]

{ #category : 'accessing' }
CosoNetworkZone >> purdueLevel: anObject [
	purdueLevel := anObject
]

{ #category : 'accessing' }
CosoNetworkZone >> risks [
	^ risks
]

{ #category : 'accessing' }
CosoNetworkZone >> risks: anObject [
	risks := anObject
]

{ #category : 'model' }
CosoNetworkZone >> slAchieved [
	frAchieved ifNil: [ ^ nil ].
	^ frAchieved values inject: 99 into: [ :m :v | m min: v ]
]

{ #category : 'accessing' }
CosoNetworkZone >> slTarget [
	^ slTarget
]

{ #category : 'accessing' }
CosoNetworkZone >> slTarget: anObject [
	slTarget := anObject
]

{ #category : 'model' }
CosoNetworkZone >> statusText [
	^ self isIacs
		ifTrue: [ CosoUi styledText: 'SL-A ', self slAchieved printString, ' of ', slTarget printString level: self gapLevel ]
		ifFalse: [ '' ]
]
