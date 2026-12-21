Class {
	#name : 'CosoSubstantialChange',
	#superclass : 'CosoObject',
	#instVars : [
		'kind',
		'detectedOn',
		'affectedObjectives',
		'response',
		'status'
	],
	#category : 'COSO-ERM-Review',
	#package : 'COSO-ERM-Review'
}

{ #category : 'accessing' }
CosoSubstantialChange >> affectedObjectives [
	^ affectedObjectives
]

{ #category : 'accessing' }
CosoSubstantialChange >> affectedObjectives: anObject [
	affectedObjectives := anObject
]

{ #category : 'model' }
CosoSubstantialChange >> cosoDate [
	^ detectedOn
]

{ #category : 'model' }
CosoSubstantialChange >> cosoDetail [
	^ self formatValue: kind
]

{ #category : 'accessing' }
CosoSubstantialChange >> detectedOn [
	^detectedOn
]

{ #category : 'accessing' }
CosoSubstantialChange >> detectedOn: anObject [
	detectedOn := anObject
]

{ #category : 'model' }
CosoSubstantialChange >> initialize [
	super initialize.
	kind := #external.
	status := #assessed.
	affectedObjectives := OrderedCollection new
]

{ #category : 'accessing' }
CosoSubstantialChange >> kind [
	^ kind
]

{ #category : 'accessing' }
CosoSubstantialChange >> kind: anObject [
	kind := anObject
]

{ #category : 'model' }
CosoSubstantialChange >> overviewPairs [
	^ super overviewPairs , { 'Kind' -> kind . 'Detected on' -> detectedOn . 'Affected objectives' -> affectedObjectives . 'Response' -> response . 'Status' -> status }
]

{ #category : 'accessing' }
CosoSubstantialChange >> response [
	^ response
]

{ #category : 'accessing' }
CosoSubstantialChange >> response: anObject [
	response := anObject
]

{ #category : 'accessing' }
CosoSubstantialChange >> status [
	^ status
]

{ #category : 'accessing' }
CosoSubstantialChange >> status: anObject [
	status := anObject
]

{ #category : 'model' }
CosoSubstantialChange >> statusText [
	^ CosoUi statusText: status
]
