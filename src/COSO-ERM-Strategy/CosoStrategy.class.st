Class {
	#name : 'CosoStrategy',
	#superclass : 'CosoObject',
	#instVars : [
		'objectives',
		'alternatives',
		'timeHorizon',
		'rationale'
	],
	#category : 'COSO-ERM-Strategy',
	#package : 'COSO-ERM-Strategy'
}

{ #category : 'model' }
CosoStrategy >> addAlternative: anAlternative [
	^ alternatives add: anAlternative
]

{ #category : 'model' }
CosoStrategy >> addObjective: anObjective [
	anObjective strategy: self.
	^ objectives add: anObjective
]

{ #category : 'accessing' }
CosoStrategy >> alternatives [
	^ alternatives
]

{ #category : 'accessing' }
CosoStrategy >> alternatives: anObject [
	alternatives := anObject
]

{ #category : 'model' }
CosoStrategy >> cosoChildren [
	^ objectives
]

{ #category : 'views' }
CosoStrategy >> gtAlternativesFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Alternatives';
		priority: 3;
		items: [ alternatives ];
		column: 'Alternative' text: [ :a | a name ] width: 260;
		column: 'Expected return' text: [ :a | self formatValue: a expectedReturn ] width: 160;
		column: 'Risk profile' text: [ :a | self formatValue: a riskProfile ] width: 160;
		column: 'Decision' text: [ :a | a statusText ] width: 100
]

{ #category : 'views' }
CosoStrategy >> gtObjectivesFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Objectives';
		priority: 2;
		items: [ objectives ];
		column: 'Objective' text: [ :o | o name ];
		column: 'Target' text: [ :o | self formatValue: o target ] width: 80;
		column: 'Actual' text: [ :o | self formatValue: o actual ] width: 80;
		column: 'Status' text: [ :o | o statusText ] width: 140
]

{ #category : 'model' }
CosoStrategy >> initialize [
	super initialize.
	objectives := OrderedCollection new.
	alternatives := OrderedCollection new
]

{ #category : 'model' }
CosoStrategy >> mapColor [
	^ Color r: 0.72 g: 0.82 b: 0.95
]

{ #category : 'accessing' }
CosoStrategy >> objectives [
	^objectives 
]

{ #category : 'accessing' }
CosoStrategy >> objectives: anObject [
	objectives := anObject
]

{ #category : 'model' }
CosoStrategy >> overviewPairs [
	^ super overviewPairs , { 'Time horizon' -> timeHorizon . 'Rationale' -> rationale . 'Alternatives considered' -> alternatives . 'Objectives' -> objectives . 'Related risks' -> self risks }
]

{ #category : 'accessing' }
CosoStrategy >> rationale [
	^ rationale
]

{ #category : 'accessing' }
CosoStrategy >> rationale: anObject [
	rationale := anObject
]

{ #category : 'model' }
CosoStrategy >> risks [
	^ self uniqueOf: (objectives flatCollect: [ :o | o risks ])
]

{ #category : 'model' }
CosoStrategy >> statusText [
	^ objectives size printString, ' objective(s)'
]

{ #category : 'accessing' }
CosoStrategy >> timeHorizon [
	^ timeHorizon
]

{ #category : 'accessing' }
CosoStrategy >> timeHorizon: anObject [
	timeHorizon := anObject
]
