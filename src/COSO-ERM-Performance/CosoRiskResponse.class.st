Class {
	#name : 'CosoRiskResponse',
	#superclass : 'CosoObject',
	#instVars : [
		'type',
		'risk',
		'owner',
		'status',
		'cost',
		'targetDate',
		'controls'
	],
	#category : 'COSO-ERM-Performance',
	#package : 'COSO-ERM-Performance'
}

{ #category : 'types' }
CosoRiskResponse class >> descriptionOfType: aType [
	^ (Dictionary newFrom: {
		#accept -> 'No action is taken to change the severity of the risk.' .
		#avoid -> 'Action is taken to remove the risk, for example by ceasing the activity.' .
		#pursue -> 'Action is taken to accept more risk to achieve improved performance.' .
		#reduce -> 'Action is taken to reduce the severity of the risk.' .
		#share -> 'Severity is reduced by transferring or sharing part of the risk, for example insurance or outsourcing.' })
			at: aType ifAbsent: [ '' ]
]

{ #category : 'types' }
CosoRiskResponse class >> types [
	^ #(accept avoid pursue reduce share)
]

{ #category : 'model' }
CosoRiskResponse >> addControl: aControl [
	^ controls add: aControl
]

{ #category : 'accessing' }
CosoRiskResponse >> controls [
	^ controls
]

{ #category : 'accessing' }
CosoRiskResponse >> controls: anObject [
	controls := anObject
]

{ #category : 'model' }
CosoRiskResponse >> cosoChildren [
	^ #()
]

{ #category : 'model' }
CosoRiskResponse >> cosoDate [
	^ targetDate
]

{ #category : 'accessing' }
CosoRiskResponse >> cost [
	^ cost
]

{ #category : 'accessing' }
CosoRiskResponse >> cost: anObject [
	cost := anObject
]

{ #category : 'model' }
CosoRiskResponse >> displayName [
	^ (CosoUi format: type), ': ', name
]

{ #category : 'views' }
CosoRiskResponse >> gtControlsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Controls';
		priority: 2;
		items: [ controls ];
		column: 'Control' text: [ :c | c name ];
		column: 'Kind' text: [ :c | self formatValue: c kind ] width: 100;
		column: 'Automation' text: [ :c | self formatValue: c automation ] width: 100;
		column: 'Effectiveness' text: [ :c | c statusText ] width: 120
]

{ #category : 'model' }
CosoRiskResponse >> initialize [
	super initialize.
	type := #reduce.
	status := #planned.
	controls := OrderedCollection new
]

{ #category : 'model' }
CosoRiskResponse >> mapColor [
	^ Color r: 0.80 g: 0.92 b: 0.85
]

{ #category : 'model' }
CosoRiskResponse >> overviewPairs [
	^ super overviewPairs , {
		'Type' -> type . 'Meaning' -> self typeDescription . 'Risk' -> risk . 'Owner' -> owner .
		'Status' -> status . 'Cost' -> cost . 'Target date' -> targetDate . 'Controls' -> controls }
]

{ #category : 'accessing' }
CosoRiskResponse >> owner [
	^ owner
]

{ #category : 'accessing' }
CosoRiskResponse >> owner: anObject [
	owner := anObject
]

{ #category : 'accessing' }
CosoRiskResponse >> risk [
	^ risk
]

{ #category : 'accessing' }
CosoRiskResponse >> risk: anObject [
	risk := anObject
]

{ #category : 'accessing' }
CosoRiskResponse >> status [
	^ status
]

{ #category : 'accessing' }
CosoRiskResponse >> status: anObject [
	status := anObject
]

{ #category : 'model' }
CosoRiskResponse >> statusText [
	^ CosoUi statusText: status
]

{ #category : 'accessing' }
CosoRiskResponse >> targetDate: anObject [
	targetDate := anObject
]

{ #category : 'accessing' }
CosoRiskResponse >> type [
	^ type
]

{ #category : 'accessing' }
CosoRiskResponse >> type: anObject [
	type := anObject
]

{ #category : 'model' }
CosoRiskResponse >> typeDescription [
	^ self class descriptionOfType: type
]
