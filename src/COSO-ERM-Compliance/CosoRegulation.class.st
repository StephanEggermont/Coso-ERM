Class {
	#name : 'CosoRegulation',
	#superclass : 'CosoObject',
	#instVars : [
		'kind',
		'authority',
		'version',
		'inForceSince',
		'applicability',
		'applicabilityNote',
		'requirements',
		'reportingObligations'
	],
	#category : 'COSO-ERM-Compliance',
	#package : 'COSO-ERM-Compliance'
}

{ #category : 'model' }
CosoRegulation >> addReportingObligation: anObligation [
	anObligation regulation: self.
	^ reportingObligations add: anObligation
]

{ #category : 'model' }
CosoRegulation >> addRequirement: aRequirement [
	aRequirement regulation: self.
	^ requirements add: aRequirement
]

{ #category : 'accessing' }
CosoRegulation >> applicability [
	^ applicability
]

{ #category : 'accessing' }
CosoRegulation >> applicability: anObject [
	applicability := anObject
]

{ #category : 'accessing' }
CosoRegulation >> applicabilityNote [
	^ applicabilityNote
]

{ #category : 'accessing' }
CosoRegulation >> applicabilityNote: anObject [
	applicabilityNote := anObject
]

{ #category : 'accessing' }
CosoRegulation >> authority [
	^ authority
]

{ #category : 'accessing' }
CosoRegulation >> authority: anObject [
	authority := anObject
]

{ #category : 'model' }
CosoRegulation >> cosoDetail [
	^ self formatValue: applicability
]

{ #category : 'model' }
CosoRegulation >> countOfStatus: aStatus [
	^ (requirements select: [ :r | r status = aStatus ]) size
]

{ #category : 'model' }
CosoRegulation >> coverageAverage [
	^ requirements isEmpty
		ifTrue: [ 0 ]
		ifFalse: [ (requirements inject: 0 into: [ :s :r | s + r coverage ]) / requirements size ]
]

{ #category : 'views' }
CosoRegulation >> gtReportingFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Reporting obligations';
		priority: 3;
		items: [ reportingObligations ];
		column: 'Obligation' text: [ :o | o name ];
		column: 'Recipients' text: [ :o | o recipients ]
]

{ #category : 'views' }
CosoRegulation >> gtRequirementsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Requirements';
		priority: 2;
		items: [ requirements ];
		column: 'Reference' text: [ :r | r reference ] width: 140;
		column: 'Requirement' text: [ :r | r name ];
		column: 'Theme' text: [ :r | self formatValue: r theme ] width: 150;
		column: 'Controls' text: [ :r | r controls size printString ] width: 70;
		column: 'Status' text: [ :r | r statusText ] width: 110
]

{ #category : 'accessing' }
CosoRegulation >> inForceSince [
	^ inForceSince
]

{ #category : 'accessing' }
CosoRegulation >> inForceSince: anObject [
	inForceSince := anObject
]

{ #category : 'model' }
CosoRegulation >> initialize [
	super initialize.
	requirements := OrderedCollection new.
	reportingObligations := OrderedCollection new.
	applicability := #mandatory
]

{ #category : 'accessing' }
CosoRegulation >> kind [
	^ kind
]

{ #category : 'accessing' }
CosoRegulation >> kind: anObject [
	kind := anObject
]

{ #category : 'model' }
CosoRegulation >> mapColor [
	^ Color r: 0.85 g: 0.90 b: 0.80
]

{ #category : 'model' }
CosoRegulation >> overviewPairs [
	^ super overviewPairs , {
		'Kind' -> kind . 'Authority' -> authority . 'Version' -> version .
		'In force since' -> inForceSince . 'Applicability' -> applicability .
		'Applicability note' -> applicabilityNote .
		'Readiness' -> (self readinessPercent printString, ' percent') .
		'Requirements' -> requirements . 'Reporting obligations' -> reportingObligations }
]

{ #category : 'model' }
CosoRegulation >> readinessPercent [
	^ (self coverageAverage * 100) rounded
]

{ #category : 'accessing' }
CosoRegulation >> reportingObligations [
	^ reportingObligations
]

{ #category : 'accessing' }
CosoRegulation >> reportingObligations: anObject [
	reportingObligations := anObject
]

{ #category : 'accessing' }
CosoRegulation >> requirements [
	^ requirements
]

{ #category : 'accessing' }
CosoRegulation >> requirements: anObject [
	requirements := anObject
]

{ #category : 'model' }
CosoRegulation >> statusText [
	^ CosoUi styledText: self readinessPercent printString, '%' level: (CosoRatingScale levelForReadiness: self readinessPercent)
]

{ #category : 'accessing' }
CosoRegulation >> version [
	^ version
]

{ #category : 'accessing' }
CosoRegulation >> version: anObject [
	version := anObject
]
