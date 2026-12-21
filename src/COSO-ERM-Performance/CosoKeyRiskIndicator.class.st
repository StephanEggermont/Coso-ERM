Class {
	#name : 'CosoKeyRiskIndicator',
	#superclass : 'CosoObject',
	#instVars : [
		'risk',
		'unitOfMeasure',
		'direction',
		'warningThreshold',
		'criticalThreshold',
		'readings',
		'owner',
		'frequency'
	],
	#category : 'COSO-ERM-Performance',
	#package : 'COSO-ERM-Performance'
}

{ #category : 'accessing' }
CosoKeyRiskIndicator >> criticalThreshold [
	^ criticalThreshold
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> criticalThreshold: anObject [
	criticalThreshold := anObject
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> direction [
	^ direction
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> direction: anObject [
	direction := anObject
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> frequency [
	^ frequency
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> frequency: anObject [
	frequency := anObject
]

{ #category : 'views' }
CosoKeyRiskIndicator >> gtReadingsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Readings';
		priority: 2;
		items: [ readings reversed ];
		column: 'Date' text: [ :r | r date printString ] width: 140;
		column: 'Measure' text: [ :r | r measure printString ] width: 100;
		column: 'Status' text: [ :r | CosoUi statusText: (self statusFor: r measure) ] width: 100
]

{ #category : 'views' }
CosoKeyRiskIndicator >> gtTrendFor: aView [
	<gtView>
	^ aView explicit
		title: 'Trend';
		priority: 3;
		stencil: [ CosoUi trendFor: self ]
]

{ #category : 'model' }
CosoKeyRiskIndicator >> initialize [
	super initialize.
	readings := OrderedCollection new.
	direction := #higherIsWorse
]

{ #category : 'model' }
CosoKeyRiskIndicator >> latestMeasure [
	^ readings isEmpty ifTrue: [ nil ] ifFalse: [ readings last measure ]
]

{ #category : 'model' }
CosoKeyRiskIndicator >> overviewPairs [
	^ super overviewPairs , {
		'Risk' -> risk . 'Unit of measure' -> unitOfMeasure . 'Direction' -> direction .
		'Warning threshold' -> warningThreshold . 'Critical threshold' -> criticalThreshold .
		'Latest' -> self latestMeasure . 'Status' -> self status .
		'Owner' -> owner . 'Frequency' -> frequency . 'Readings' -> readings }
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> owner [
	^ owner
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> owner: anObject [
	owner := anObject
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> readings [
	^ readings
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> readings: anObject [
	readings := anObject
]

{ #category : 'model' }
CosoKeyRiskIndicator >> record: aNumber on: aDate [
	^ readings add: (CosoIndicatorReading new date: aDate; measure: aNumber; yourself)
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> risk [
	^ risk
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> risk: anObject [
	risk := anObject
]

{ #category : 'model' }
CosoKeyRiskIndicator >> status [
	^ self latestMeasure ifNil: [ #noData ] ifNotNil: [ :m | self statusFor: m ]
]

{ #category : 'model' }
CosoKeyRiskIndicator >> statusFor: aMeasure [
	direction = #lowerIsWorse
		ifTrue: [
			aMeasure <= criticalThreshold ifTrue: [ ^ #red ].
			aMeasure <= warningThreshold ifTrue: [ ^ #amber ].
			^ #green ].
	aMeasure >= criticalThreshold ifTrue: [ ^ #red ].
	aMeasure >= warningThreshold ifTrue: [ ^ #amber ].
	^ #green
]

{ #category : 'model' }
CosoKeyRiskIndicator >> statusText [
	^ CosoUi statusText: self status
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> unitOfMeasure [
	^ unitOfMeasure
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> unitOfMeasure: anObject [
	unitOfMeasure := anObject
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> warningThreshold [
	^ warningThreshold
]

{ #category : 'accessing' }
CosoKeyRiskIndicator >> warningThreshold: anObject [
	warningThreshold := anObject
]
