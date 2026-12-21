Class {
	#name : 'CosoRisk',
	#superclass : 'CosoObject',
	#instVars : [
		'id',
		'category',
		'owner',
		'unit',
		'cause',
		'riskEvent',
		'consequence',
		'objectives',
		'assessments',
		'responses',
		'indicators',
		'events',
		'status',
		'identifiedOn'
	],
	#category : 'COSO-ERM-Performance',
	#package : 'COSO-ERM-Performance'
}

{ #category : 'building' }
CosoRisk >> addIndicator: anIndicator [
	anIndicator risk: self.
	^ indicators add: anIndicator
]

{ #category : 'building' }
CosoRisk >> addObjective: anObjective [
	(objectives includes: anObjective) ifFalse: [
		objectives add: anObjective.
		anObjective addRisk: self ].
	^ anObjective
]

{ #category : 'building' }
CosoRisk >> addResponse: aResponse [
	aResponse risk: self.
	^ responses add: aResponse
]

{ #category : 'building' }
CosoRisk >> assess: aKind likelihood: aLikelihood impact: anImpact rationale: aString [
	^ assessments add: (CosoRiskAssessment new
		kind: aKind;
		likelihood: aLikelihood;
		impact: anImpact;
		rationale: aString;
		assessedOn: Date today;
		yourself)
]

{ #category : 'assessment' }
CosoRisk >> assessmentOfKind: aKind [
	^ assessments reverse detect: [ :a | a kind = aKind ] ifNone: [ nil ]
]

{ #category : 'accessing' }
CosoRisk >> assessments [
	^ assessments
]

{ #category : 'accessing' }
CosoRisk >> assessments: anObject [
	assessments := anObject
]

{ #category : 'accessing' }
CosoRisk >> category [
	^ category
]

{ #category : 'accessing' }
CosoRisk >> category: anObject [
	category := anObject
]

{ #category : 'accessing' }
CosoRisk >> cause [
	^ cause
]

{ #category : 'accessing' }
CosoRisk >> cause: anObject [
	cause := anObject
]

{ #category : 'accessing' }
CosoRisk >> consequence [
	^ consequence
]

{ #category : 'accessing' }
CosoRisk >> consequence: anObject [
	consequence := anObject
]

{ #category : 'assessment' }
CosoRisk >> controls [
	^ self uniqueOf: (responses flatCollect: [ :r | r controls ])
]

{ #category : 'polymorphic protocol' }
CosoRisk >> cosoChildren [
	^ responses
]

{ #category : 'polymorphic protocol' }
CosoRisk >> cosoDate [
	^ identifiedOn
]

{ #category : 'model' }
CosoRisk >> displayName [
	^ (id ifNil: [ '' ]), ' ', name
]

{ #category : 'accessing' }
CosoRisk >> events [
	^ events
]

{ #category : 'accessing' }
CosoRisk >> events: anObject [
	events := anObject
]

{ #category : 'views' }
CosoRisk >> gtAssessmentsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Assessments';
		priority: 2;
		items: [ assessments ];
		column: 'Kind' text: [ :a | self formatValue: a kind ] width: 90;
		column: 'Likelihood' text: [ :a | a likelihood printString, ' ', a likelihoodLabel ] width: 140;
		column: 'Impact' text: [ :a | a impact printString, ' ', a impactLabel ] width: 140;
		column: 'Score' text: [ :a | a scoreText ] width: 120;
		column: 'Proximity' text: [ :a | self formatValue: a proximity ] width: 100;
		column: 'Date' text: [ :a | self formatValue: a assessedOn ] width: 120
]

{ #category : 'views' }
CosoRisk >> gtEventsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Events';
		priority: 5;
		items: [ events ];
		column: 'Date' text: [ :e | self formatValue: e occurredOn ] width: 130;
		column: 'Kind' text: [ :e | self formatValue: e kind ] width: 90;
		column: 'Event' text: [ :e | e name ];
		column: 'Impact' text: [ :e | self formatValue: e actualImpact ] width: 200
]

{ #category : 'views' }
CosoRisk >> gtIndicatorsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Indicators';
		priority: 4;
		items: [ indicators ];
		column: 'KRI' text: [ :k | k name ];
		column: 'Latest' text: [ :k | self formatValue: k latestMeasure ] width: 80;
		column: 'Status' text: [ :k | k statusText ] width: 100
]

{ #category : 'views' }
CosoRisk >> gtResponsesFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Responses';
		priority: 3;
		items: [ responses ];
		column: 'Type' text: [ :r | self formatValue: r type ] width: 80;
		column: 'Response' text: [ :r | r name ];
		column: 'Status' text: [ :r | r statusText ] width: 110;
		column: 'Owner' text: [ :r | self formatValue: r owner ] width: 200;
		column: 'Controls' text: [ :r | r controls size printString ] width: 70
]

{ #category : 'accessing' }
CosoRisk >> id [
	^ id
]

{ #category : 'accessing' }
CosoRisk >> id: anObject [
	id := anObject
]

{ #category : 'accessing' }
CosoRisk >> identifiedOn [
	^identifiedOn
]

{ #category : 'accessing' }
CosoRisk >> identifiedOn: anObject [
	identifiedOn := anObject
]

{ #category : 'accessing' }
CosoRisk >> indicators [
	^ indicators
]

{ #category : 'accessing' }
CosoRisk >> indicators: anObject [
	indicators := anObject
]

{ #category : 'assessment' }
CosoRisk >> inherent [
	^ self assessmentOfKind: #inherent
]

{ #category : 'assessment' }
CosoRisk >> inherentScore [
	^ self inherent ifNil: [ 0 ] ifNotNil: [ :a | a score ]
]

{ #category : 'assessment' }
CosoRisk >> inherentText [
	^ self inherent ifNil: [ '-' ] ifNotNil: [ :a | a scoreText ]
]

{ #category : 'model' }
CosoRisk >> initialize [
	super initialize.
	objectives := OrderedCollection new.
	assessments := OrderedCollection new.
	responses := OrderedCollection new.
	indicators := OrderedCollection new.
	events := OrderedCollection new.
	status := #identified
]

{ #category : 'assessment' }
CosoRisk >> isWithinAppetite: anAppetite [
	^ (anAppetite appetiteFor: category)
		ifNil: [ true ]
		ifNotNil: [ :a | a accepts: self residualScore ]
]

{ #category : 'polymorphic protocol' }
CosoRisk >> mapColor [
	^ CosoRatingScale fillColorForLevel: self residualLevel
]

{ #category : 'accessing' }
CosoRisk >> objectives [
	^ objectives
]

{ #category : 'accessing' }
CosoRisk >> objectives: anObject [
	objectives := anObject
]

{ #category : 'polymorphic protocol' }
CosoRisk >> overviewPairs [
	^ { 'ID' -> id . 'Name' -> name . 'Statement' -> self statement . 'Description' -> description .
		'Category' -> category . 'Owner' -> owner . 'Unit' -> unit . 'Status' -> status .
		'Identified on' -> identifiedOn .
		'Inherent' -> self inherent . 'Residual' -> self residual . 'Risk reduction (points)' -> self riskReduction .
		'Objectives affected' -> objectives . 'Responses' -> responses . 'Controls' -> self controls .
		'Indicators' -> indicators . 'Events' -> events }
]

{ #category : 'accessing' }
CosoRisk >> owner [
	^ owner
]

{ #category : 'accessing' }
CosoRisk >> owner: anObject [
	owner := anObject
]

{ #category : 'building' }
CosoRisk >> recordEvent: anEvent [
	anEvent risk: self.
	^ events add: anEvent
]

{ #category : 'assessment' }
CosoRisk >> residual [
	^ self assessmentOfKind: #residual
]

{ #category : 'assessment' }
CosoRisk >> residualLevel [
	^ self residual ifNil: [ #none ] ifNotNil: [ :a | a level ]
]

{ #category : 'assessment' }
CosoRisk >> residualScore [
	^ self residual ifNil: [ 0 ] ifNotNil: [ :a | a score ]
]

{ #category : 'assessment' }
CosoRisk >> residualText [
	^ self residual ifNil: [ '-' ] ifNotNil: [ :a | a scoreText ]
]

{ #category : 'assessment' }
CosoRisk >> responseSummary [
	^ ', ' join: (responses collect: [ :r | CosoUi format: r type ])
]

{ #category : 'accessing' }
CosoRisk >> responses [
	^responses
]

{ #category : 'accessing' }
CosoRisk >> responses: anObject [
	responses := anObject
]

{ #category : 'accessing' }
CosoRisk >> riskEvent [
	^ riskEvent
]

{ #category : 'accessing' }
CosoRisk >> riskEvent: anObject [
	riskEvent := anObject
]

{ #category : 'assessment' }
CosoRisk >> riskReduction [
	^ self inherentScore - self residualScore
]

{ #category : 'model' }
CosoRisk >> statement [
	(cause isNil and: [ riskEvent isNil ]) ifTrue: [ ^ name ].
	^ 'Because of ', (cause ifNil: [ '...' ]), ', ', (riskEvent ifNil: [ '...' ]), ', which may result in ', (consequence ifNil: [ '...' ]), '.'
]

{ #category : 'accessing' }
CosoRisk >> status [
	^ status
]

{ #category : 'accessing' }
CosoRisk >> status: anObject [
	status := anObject
]

{ #category : 'polymorphic protocol' }
CosoRisk >> statusText [
	^ self residual
		ifNil: [ CosoUi statusText: status ]
		ifNotNil: [ :a | CosoUi styledText: 'Residual ', a score printString, ' ', (CosoUi format: a level) level: a level ]
]

{ #category : 'accessing' }
CosoRisk >> unit [
	^ unit
]

{ #category : 'accessing' }
CosoRisk >> unit: anObject [
	unit := anObject
]
