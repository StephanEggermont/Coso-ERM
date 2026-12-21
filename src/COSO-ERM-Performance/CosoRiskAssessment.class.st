Class {
	#name : 'CosoRiskAssessment',
	#superclass : 'CosoObject',
	#instVars : [
		'kind',
		'likelihood',
		'impact',
		'proximity',
		'velocity',
		'assessedOn',
		'assessor',
		'rationale'
	],
	#category : 'COSO-ERM-Performance',
	#package : 'COSO-ERM-Performance'
}

{ #category : 'accessing' }
CosoRiskAssessment >> assessedOn: anObject [
	assessedOn := anObject
]

{ #category : 'accessing' }
CosoRiskAssessment >> assessor [
	^ assessor
]

{ #category : 'accessing' }
CosoRiskAssessment >> assessor: anObject [
	assessor := anObject
]

{ #category : 'model' }
CosoRiskAssessment >> cosoDate [
	^ assessedOn
]

{ #category : 'model' }
CosoRiskAssessment >> displayName [
	^ (CosoUi format: kind), ' ', self score printString, ' (', (CosoUi format: self level), ')'
]

{ #category : 'accessing' }
CosoRiskAssessment >> impact [
	^ impact
]

{ #category : 'accessing' }
CosoRiskAssessment >> impact: anObject [
	impact := anObject
]

{ #category : 'model' }
CosoRiskAssessment >> impactLabel [
	^ CosoRatingScale impactLabels at: impact
]

{ #category : 'model' }
CosoRiskAssessment >> initialize [
	super initialize.
	kind := #residual.
	likelihood := 1.
	impact := 1
]

{ #category : 'accessing' }
CosoRiskAssessment >> kind [
	^ kind
]

{ #category : 'accessing' }
CosoRiskAssessment >> kind: anObject [
	kind := anObject
]

{ #category : 'model' }
CosoRiskAssessment >> level [
	^ CosoRatingScale levelForScore: self score
]

{ #category : 'accessing' }
CosoRiskAssessment >> likelihood [
	^ likelihood
]

{ #category : 'accessing' }
CosoRiskAssessment >> likelihood: anObject [
	likelihood := anObject
]

{ #category : 'model' }
CosoRiskAssessment >> likelihoodLabel [
	^ CosoRatingScale likelihoodLabels at: likelihood
]

{ #category : 'model' }
CosoRiskAssessment >> overviewPairs [
	^ { 'Kind' -> kind .
		'Likelihood' -> (likelihood printString, ' - ', self likelihoodLabel) .
		'Impact' -> (impact printString, ' - ', self impactLabel) .
		'Score' -> self score . 'Level' -> self level .
		'Proximity' -> proximity . 'Velocity' -> velocity .
		'Assessed on' -> assessedOn . 'Assessor' -> assessor . 'Rationale' -> rationale }
]

{ #category : 'accessing' }
CosoRiskAssessment >> proximity [
	^ proximity
]

{ #category : 'accessing' }
CosoRiskAssessment >> proximity: anObject [
	proximity := anObject
]

{ #category : 'accessing' }
CosoRiskAssessment >> rationale [
	^ rationale
]

{ #category : 'accessing' }
CosoRiskAssessment >> rationale: anObject [
	rationale := anObject
]

{ #category : 'model' }
CosoRiskAssessment >> score [
	^ likelihood * impact
]

{ #category : 'model' }
CosoRiskAssessment >> scoreText [
	^ CosoUi styledText: self score printString, ' ', (CosoUi format: self level) level: self level
]

{ #category : 'accessing' }
CosoRiskAssessment >> velocity [
	^ velocity
]

{ #category : 'accessing' }
CosoRiskAssessment >> velocity: anObject [
	velocity := anObject
]
