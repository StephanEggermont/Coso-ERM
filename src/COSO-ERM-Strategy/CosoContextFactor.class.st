Class {
	#name : 'CosoContextFactor',
	#superclass : 'CosoObject',
	#instVars : [
		'dimension',
		'outlook',
		'implications'
	],
	#category : 'COSO-ERM-Strategy',
	#package : 'COSO-ERM-Strategy'
}

{ #category : 'accessing' }
CosoContextFactor >> dimension [
	^ dimension
]

{ #category : 'accessing' }
CosoContextFactor >> dimension: anObject [
	dimension := anObject
]

{ #category : 'accessing' }
CosoContextFactor >> implications [
	^ implications
]

{ #category : 'accessing' }
CosoContextFactor >> implications: anObject [
	implications := anObject
]

{ #category : 'accessing' }
CosoContextFactor >> outlook [
	^ outlook
]

{ #category : 'accessing' }
CosoContextFactor >> outlook: anObject [
	outlook := anObject
]

{ #category : 'model' }
CosoContextFactor >> overviewPairs [
	^ super overviewPairs , { 'Dimension' -> dimension . 'Outlook' -> outlook . 'Implications' -> implications }
]

{ #category : 'model' }
CosoContextFactor >> statusText [
	^ CosoUi statusText: outlook
]
