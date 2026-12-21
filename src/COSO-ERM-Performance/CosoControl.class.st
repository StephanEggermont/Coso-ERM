Class {
	#name : 'CosoControl',
	#superclass : 'CosoObject',
	#instVars : [
		'kind',
		'automation',
		'frequency',
		'owner',
		'effectiveness',
		'lastTestedOn'
	],
	#category : 'COSO-ERM-Performance',
	#package : 'COSO-ERM-Performance'
}

{ #category : 'accessing' }
CosoControl >> automation [
	^ automation
]

{ #category : 'accessing' }
CosoControl >> automation: anObject [
	automation := anObject
]

{ #category : 'model' }
CosoControl >> cosoDate [
	^ lastTestedOn
]

{ #category : 'accessing' }
CosoControl >> effectiveness [
	^ effectiveness
]

{ #category : 'accessing' }
CosoControl >> effectiveness: anObject [
	effectiveness := anObject
]

{ #category : 'accessing' }
CosoControl >> frequency [
	^ frequency
]

{ #category : 'accessing' }
CosoControl >> frequency: anObject [
	frequency := anObject
]

{ #category : 'model' }
CosoControl >> initialize [
	super initialize.
	kind := #preventive.
	automation := #manual.
	effectiveness := #untested
]

{ #category : 'accessing' }
CosoControl >> kind [
	^ kind
]

{ #category : 'accessing' }
CosoControl >> kind: anObject [
	kind := anObject
]

{ #category : 'accessing' }
CosoControl >> lastTestedOn: anObject [
	lastTestedOn := anObject
]

{ #category : 'model' }
CosoControl >> mapColor [
	^ Color r: 0.80 g: 0.92 b: 0.85
]

{ #category : 'model' }
CosoControl >> overviewPairs [
	^ super overviewPairs , { 'Kind' -> kind . 'Automation' -> automation . 'Frequency' -> frequency . 'Owner' -> owner . 'Effectiveness' -> effectiveness . 'Last tested' -> lastTestedOn }
]

{ #category : 'accessing' }
CosoControl >> owner [
	^ owner
]

{ #category : 'accessing' }
CosoControl >> owner: anObject [
	owner := anObject
]

{ #category : 'model' }
CosoControl >> statusText [
	^ CosoUi statusText: effectiveness
]
