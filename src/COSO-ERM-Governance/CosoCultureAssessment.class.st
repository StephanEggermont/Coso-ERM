Class {
	#name : 'CosoCultureAssessment',
	#superclass : 'CosoObject',
	#instVars : [
		'currentPosition',
		'desiredPosition',
		'assessedOn',
		'evidence'
	],
	#category : 'COSO-ERM-Governance',
	#package : 'COSO-ERM-Governance'
}

{ #category : 'accessing' }
CosoCultureAssessment >> assessedOn [
	^assessedOn
]

{ #category : 'accessing' }
CosoCultureAssessment >> assessedOn: anObject [
	assessedOn := anObject
]

{ #category : 'model' }
CosoCultureAssessment >> cosoDate [
	^ assessedOn
]

{ #category : 'model' }
CosoCultureAssessment >> currentLabel [
	^ CosoRatingScale cultureLabels at: currentPosition
]

{ #category : 'accessing' }
CosoCultureAssessment >> currentPosition [
	^ currentPosition
]

{ #category : 'accessing' }
CosoCultureAssessment >> currentPosition: anObject [
	currentPosition := anObject
]

{ #category : 'model' }
CosoCultureAssessment >> desiredLabel [
	^ CosoRatingScale cultureLabels at: desiredPosition
]

{ #category : 'accessing' }
CosoCultureAssessment >> desiredPosition [
	^ desiredPosition
]

{ #category : 'accessing' }
CosoCultureAssessment >> desiredPosition: anObject [
	desiredPosition := anObject
]

{ #category : 'accessing' }
CosoCultureAssessment >> evidence [
	^ evidence
]

{ #category : 'accessing' }
CosoCultureAssessment >> evidence: anObject [
	evidence := anObject
]

{ #category : 'model' }
CosoCultureAssessment >> gap [
	^ desiredPosition - currentPosition
]

{ #category : 'views' }
CosoCultureAssessment >> gtSpectrumFor: aView [
	<gtView>
	^ aView explicit
		title: 'Spectrum';
		priority: 2;
		stencil: [ CosoUi spectrumFor: self ]
]

{ #category : 'model' }
CosoCultureAssessment >> initialize [
	super initialize.
	currentPosition := 3.
	desiredPosition := 3
]

{ #category : 'model' }
CosoCultureAssessment >> overviewPairs [
	^ super overviewPairs , {
		'Current' -> self currentLabel . 'Desired' -> self desiredLabel . 'Gap (steps)' -> self gap .
		'Assessed on' -> assessedOn . 'Evidence' -> evidence }
]

{ #category : 'model' }
CosoCultureAssessment >> statusText [
	^ CosoUi styledText: (self gap = 0 ifTrue: [ 'On target' ] ifFalse: [ 'Gap ', self gap printString ]) level: (self gap = 0 ifTrue: [ #low ] ifFalse: [ #moderate ])
]
