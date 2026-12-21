Class {
	#name : 'CosoBusinessObjective',
	#superclass : 'CosoObject',
	#instVars : [
		'strategy',
		'objectiveType',
		'owner',
		'unit',
		'measure',
		'unitOfMeasure',
		'target',
		'toleranceLow',
		'toleranceHigh',
		'actual',
		'risks'
	],
	#category : 'COSO-ERM-Strategy',
	#package : 'COSO-ERM-Strategy'
}

{ #category : 'accessing' }
CosoBusinessObjective >> actual [
	^ actual
]

{ #category : 'accessing' }
CosoBusinessObjective >> actual: anObject [
	actual := anObject
]

{ #category : 'model' }
CosoBusinessObjective >> addRisk: aRisk [
	(risks includes: aRisk) ifFalse: [ risks add: aRisk ].
	^ aRisk
]

{ #category : 'model' }
CosoBusinessObjective >> cosoChildren [
	^ risks
]

{ #category : 'views' }
CosoBusinessObjective >> gtRisksFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Risks to this objective';
		priority: 2;
		items: [ risks asSortedCollection: [ :a :b | a residualScore >= b residualScore ] ];
		column: 'ID' text: [ :r | r id ] width: 60;
		column: 'Risk' text: [ :r | r name ];
		column: 'Residual' text: [ :r | r residualText ] width: 120
]

{ #category : 'model' }
CosoBusinessObjective >> highestResidualScore [
	^ risks inject: 0 into: [ :m :r | m max: r residualScore ]
]

{ #category : 'model' }
CosoBusinessObjective >> initialize [
	super initialize.
	risks := OrderedCollection new.
	objectiveType := #strategic
]

{ #category : 'model' }
CosoBusinessObjective >> mapColor [
	^ Color r: 0.85 g: 0.78 b: 0.95
]

{ #category : 'accessing' }
CosoBusinessObjective >> measure [
	^ measure
]

{ #category : 'accessing' }
CosoBusinessObjective >> measure: anObject [
	measure := anObject
]

{ #category : 'accessing' }
CosoBusinessObjective >> objectiveType [
	^ objectiveType
]

{ #category : 'accessing' }
CosoBusinessObjective >> objectiveType: anObject [
	objectiveType := anObject
]

{ #category : 'model' }
CosoBusinessObjective >> overviewPairs [
	^ super overviewPairs , {
		'Strategy' -> strategy . 'Type' -> objectiveType . 'Owner' -> owner . 'Unit' -> unit .
		'Measure' -> measure . 'Unit of measure' -> unitOfMeasure . 'Target' -> target .
		'Tolerance' -> self toleranceText . 'Actual' -> actual . 'Status' -> self status .
		'Risks' -> risks }
]

{ #category : 'accessing' }
CosoBusinessObjective >> owner [
	^ owner
]

{ #category : 'accessing' }
CosoBusinessObjective >> owner: anObject [
	owner := anObject
]

{ #category : 'accessing' }
CosoBusinessObjective >> risks: anObject [
	risks := anObject
]

{ #category : 'model' }
CosoBusinessObjective >> status [
	actual ifNil: [ ^ #noData ].
	((toleranceLow isNil or: [ actual >= toleranceLow ])
		and: [ toleranceHigh isNil or: [ actual <= toleranceHigh ] ])
			ifFalse: [ ^ #outsideTolerance ].
	^ #withinTolerance
]

{ #category : 'model' }
CosoBusinessObjective >> statusText [
	^ CosoUi statusText: self status
]

{ #category : 'accessing' }
CosoBusinessObjective >> strategy [
	^ strategy
]

{ #category : 'accessing' }
CosoBusinessObjective >> strategy: anObject [
	strategy := anObject
]

{ #category : 'accessing' }
CosoBusinessObjective >> target [
	^ target
]

{ #category : 'accessing' }
CosoBusinessObjective >> target: anObject [
	target := anObject
]

{ #category : 'accessing' }
CosoBusinessObjective >> toleranceHigh [
	^ toleranceHigh
]

{ #category : 'accessing' }
CosoBusinessObjective >> toleranceHigh: anObject [
	toleranceHigh := anObject
]

{ #category : 'accessing' }
CosoBusinessObjective >> toleranceLow [
	^ toleranceLow
]

{ #category : 'accessing' }
CosoBusinessObjective >> toleranceLow: anObject [
	toleranceLow := anObject
]

{ #category : 'model' }
CosoBusinessObjective >> toleranceText [
	^ (toleranceLow ifNil: [ '..' ] ifNotNil: [ :l | l printString ]), ' to ', (toleranceHigh ifNil: [ '..' ] ifNotNil: [ :h | h printString ])
]

{ #category : 'accessing' }
CosoBusinessObjective >> unit [
	^ unit
]

{ #category : 'accessing' }
CosoBusinessObjective >> unit: anObject [
	unit := anObject
]

{ #category : 'accessing' }
CosoBusinessObjective >> unitOfMeasure [
	^ unitOfMeasure
]

{ #category : 'accessing' }
CosoBusinessObjective >> unitOfMeasure: anObject [
	unitOfMeasure := anObject
]
