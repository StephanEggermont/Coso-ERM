Class {
	#name : 'CosoRiskEvent',
	#superclass : 'CosoObject',
	#instVars : [
		'risk',
		'kind',
		'occurredOn',
		'actualImpact',
		'rootCause',
		'lessonsLearned'
	],
	#category : 'COSO-ERM-Performance',
	#package : 'COSO-ERM-Performance'
}

{ #category : 'accessing' }
CosoRiskEvent >> actualImpact [
	^ actualImpact
]

{ #category : 'accessing' }
CosoRiskEvent >> actualImpact: anObject [
	actualImpact := anObject
]

{ #category : 'model' }
CosoRiskEvent >> cosoDate [
	^ occurredOn
]

{ #category : 'model' }
CosoRiskEvent >> initialize [
	super initialize.
	kind := #incident
]

{ #category : 'accessing' }
CosoRiskEvent >> kind [
	^ kind
]

{ #category : 'accessing' }
CosoRiskEvent >> kind: anObject [
	kind := anObject
]

{ #category : 'accessing' }
CosoRiskEvent >> lessonsLearned [
	^ lessonsLearned
]

{ #category : 'accessing' }
CosoRiskEvent >> lessonsLearned: anObject [
	lessonsLearned := anObject
]

{ #category : 'accessing' }
CosoRiskEvent >> occurredOn [
	^occurredOn
]

{ #category : 'accessing' }
CosoRiskEvent >> occurredOn: anObject [
	occurredOn := anObject
]

{ #category : 'model' }
CosoRiskEvent >> overviewPairs [
	^ super overviewPairs , { 'Risk' -> risk . 'Kind' -> kind . 'Occurred on' -> occurredOn . 'Actual impact' -> actualImpact . 'Root cause' -> rootCause . 'Lessons learned' -> lessonsLearned }
]

{ #category : 'accessing' }
CosoRiskEvent >> risk [
	^ risk
]

{ #category : 'accessing' }
CosoRiskEvent >> risk: anObject [
	risk := anObject
]

{ #category : 'accessing' }
CosoRiskEvent >> rootCause [
	^ rootCause
]

{ #category : 'accessing' }
CosoRiskEvent >> rootCause: anObject [
	rootCause := anObject
]
