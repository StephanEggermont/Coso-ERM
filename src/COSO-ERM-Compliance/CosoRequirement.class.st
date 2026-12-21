Class {
	#name : 'CosoRequirement',
	#superclass : 'CosoObject',
	#instVars : [
		'regulation',
		'reference',
		'theme',
		'controls',
		'assertedStatus',
		'owner'
	],
	#category : 'COSO-ERM-Compliance',
	#package : 'COSO-ERM-Compliance'
}

{ #category : 'model' }
CosoRequirement >> addControl: aControl [
	^ controls add: aControl
]

{ #category : 'accessing' }
CosoRequirement >> assertedStatus [
	^ assertedStatus
]

{ #category : 'accessing' }
CosoRequirement >> assertedStatus: anObject [
	assertedStatus := anObject
]

{ #category : 'accessing' }
CosoRequirement >> controls [
	^ controls
]

{ #category : 'accessing' }
CosoRequirement >> controls: anObject [
	controls := anObject
]

{ #category : 'model' }
CosoRequirement >> cosoDetail [
	^ self formatValue: theme
]

{ #category : 'model' }
CosoRequirement >> coverage [
	assertedStatus ifNotNil: [ :s |
		^ (Dictionary newFrom: { #compliant -> 1 . #partial -> 0.5 . #gap -> 0 . #notApplicable -> 1 })
			at: s ifAbsent: [ 0 ] ].
	controls isEmpty ifTrue: [ ^ 0 ].
	^ (controls inject: 0 into: [ :sum :c | sum + (self coverageOf: c) ]) / controls size
]

{ #category : 'model' }
CosoRequirement >> coverageOf: aControl [
	^ (Dictionary newFrom: { #effective -> 1 . #partial -> 0.5 })
		at: aControl effectiveness ifAbsent: [ 0 ]
]

{ #category : 'model' }
CosoRequirement >> displayName [
	^ (regulation ifNil: [ '' ] ifNotNil: [ :r | r name, ' ' ]), reference
]

{ #category : 'views' }
CosoRequirement >> gtControlsFor: aView [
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
CosoRequirement >> initialize [
	super initialize.
	controls := OrderedCollection new
]

{ #category : 'model' }
CosoRequirement >> overviewPairs [
	^ super overviewPairs , {
		'Framework' -> regulation . 'Reference' -> reference . 'Theme' -> theme .
		'Status' -> self status . 'Coverage' -> (self coverage * 100) rounded .
		'Owner' -> owner . 'Satisfied by controls' -> controls }
]

{ #category : 'accessing' }
CosoRequirement >> owner [
	^ owner
]

{ #category : 'accessing' }
CosoRequirement >> owner: anObject [
	owner := anObject
]

{ #category : 'accessing' }
CosoRequirement >> reference [
	^ reference
]

{ #category : 'accessing' }
CosoRequirement >> reference: anObject [
	reference := anObject
]

{ #category : 'accessing' }
CosoRequirement >> regulation [
	^ regulation
]

{ #category : 'accessing' }
CosoRequirement >> regulation: anObject [
	regulation := anObject
]

{ #category : 'model' }
CosoRequirement >> status [
	| c |
	assertedStatus ifNotNil: [ :s | ^ s ].
	c := self coverage.
	c >= 1 ifTrue: [ ^ #compliant ].
	c > 0 ifTrue: [ ^ #partial ].
	^ #gap
]

{ #category : 'model' }
CosoRequirement >> statusText [
	^ CosoUi statusText: self status
]

{ #category : 'accessing' }
CosoRequirement >> theme [
	^ theme
]

{ #category : 'accessing' }
CosoRequirement >> theme: anObject [
	theme := anObject
]
