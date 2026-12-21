Class {
	#name : 'CosoPrincipleImplementation',
	#superclass : 'CosoObject',
	#instVars : [
		'principle',
		'maturity',
		'owner',
		'evidence',
		'gaps',
		'assessedOn'
	],
	#category : 'COSO-ERM-Model',
	#package : 'COSO-ERM-Model'
}

{ #category : 'accessing' }
CosoPrincipleImplementation >> assessedOn: anObject [
	assessedOn := anObject
]

{ #category : 'model' }
CosoPrincipleImplementation >> cosoDate [
	^ assessedOn
]

{ #category : 'accessing' }
CosoPrincipleImplementation >> evidence [
	^ evidence
]

{ #category : 'accessing' }
CosoPrincipleImplementation >> evidence: anObject [
	evidence := anObject
]

{ #category : 'accessing' }
CosoPrincipleImplementation >> gaps [
	^ gaps
]

{ #category : 'accessing' }
CosoPrincipleImplementation >> gaps: anObject [
	gaps := anObject
]

{ #category : 'views' }
CosoPrincipleImplementation >> gtEvidenceFor: aView [
	<gtView>
	^ aView list
		title: 'Evidence';
		priority: 2;
		items: [ evidence ];
		itemText: [ :e | self formatValue: e ]
]

{ #category : 'model' }
CosoPrincipleImplementation >> initialize [
	super initialize.
	maturity := 0.
	evidence := OrderedCollection new
]

{ #category : 'accessing' }
CosoPrincipleImplementation >> maturity [
	^ maturity
]

{ #category : 'accessing' }
CosoPrincipleImplementation >> maturity: anObject [
	maturity := anObject
]

{ #category : 'model' }
CosoPrincipleImplementation >> maturityLabel [
	^ CosoRatingScale maturityLabels at: maturity + 1
]

{ #category : 'model' }
CosoPrincipleImplementation >> overviewPairs [
	^ super overviewPairs , { 'Principle' -> principle . 'Maturity' -> (maturity printString, ' - ', self maturityLabel) . 'Owner' -> owner . 'Assessed on' -> assessedOn . 'Gaps' -> gaps . 'Evidence' -> evidence }
]

{ #category : 'accessing' }
CosoPrincipleImplementation >> owner [
	^ owner
]

{ #category : 'accessing' }
CosoPrincipleImplementation >> owner: anObject [
	owner := anObject
]

{ #category : 'accessing' }
CosoPrincipleImplementation >> principle [
	^ principle
]

{ #category : 'accessing' }
CosoPrincipleImplementation >> principle: anObject [
	principle := anObject
]

{ #category : 'model' }
CosoPrincipleImplementation >> statusText [
	^ CosoUi
		styledText: self maturityLabel
		level: (#(none critical high moderate low) at: maturity + 1)
]
