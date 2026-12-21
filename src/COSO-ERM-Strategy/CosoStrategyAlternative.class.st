Class {
	#name : 'CosoStrategyAlternative',
	#superclass : 'CosoObject',
	#instVars : [
		'expectedReturn',
		'riskProfile',
		'selected'
	],
	#category : 'COSO-ERM-Strategy',
	#package : 'COSO-ERM-Strategy'
}

{ #category : 'accessing' }
CosoStrategyAlternative >> expectedReturn [
	^ expectedReturn
]

{ #category : 'accessing' }
CosoStrategyAlternative >> expectedReturn: anObject [
	expectedReturn := anObject
]

{ #category : 'model' }
CosoStrategyAlternative >> initialize [
	super initialize.
	selected := false
]

{ #category : 'model' }
CosoStrategyAlternative >> overviewPairs [
	^ super overviewPairs , { 'Expected return' -> expectedReturn . 'Risk profile' -> riskProfile . 'Selected' -> selected }
]

{ #category : 'accessing' }
CosoStrategyAlternative >> riskProfile [
	^ riskProfile
]

{ #category : 'accessing' }
CosoStrategyAlternative >> riskProfile: anObject [
	riskProfile := anObject
]

{ #category : 'accessing' }
CosoStrategyAlternative >> selected [
	^ selected
]

{ #category : 'accessing' }
CosoStrategyAlternative >> selected: anObject [
	selected := anObject
]

{ #category : 'model' }
CosoStrategyAlternative >> statusText [
	^ selected
		ifTrue: [ CosoUi styledText: 'Selected' level: #low ]
		ifFalse: [ '' ]
]
