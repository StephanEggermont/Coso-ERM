Class {
	#name : 'CosoReportingObligation',
	#superclass : 'CosoObject',
	#instVars : [
		'regulation',
		'trigger',
		'steps',
		'recipients',
		'thresholdHours',
		'thresholdPassengers'
	],
	#category : 'COSO-ERM-Compliance',
	#package : 'COSO-ERM-Compliance'
}

{ #category : 'model' }
CosoReportingObligation >> deadlinesFrom: aDateAndTime [
	^ steps collect: [ :step | step key -> (aDateAndTime + step value hours) ]
]

{ #category : 'views' }
CosoReportingObligation >> gtDeadlinesFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Deadline clock (awareness = now)';
		priority: 2;
		items: [ self deadlinesFrom: DateAndTime now ];
		column: 'Step' text: [ :a | a key ] width: 240;
		column: 'Due' text: [ :a | a value asString ]
]

{ #category : 'views' }
CosoReportingObligation >> gtStepsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Steps';
		priority: 3;
		items: [ steps ];
		column: 'Step' text: [ :a | a key ] width: 240;
		column: 'Hours after awareness' text: [ :a | a value printString ]
]

{ #category : 'model' }
CosoReportingObligation >> initialize [
	super initialize.
	steps := OrderedCollection new
]

{ #category : 'model' }
CosoReportingObligation >> isSignificantHours: aNumber passengers: aCount [
	^ thresholdHours notNil and: [ thresholdPassengers notNil and: [ aNumber >= thresholdHours and: [ aCount >= thresholdPassengers ] ] ]
]

{ #category : 'model' }
CosoReportingObligation >> overviewPairs [
	^ super overviewPairs , {
		'Framework' -> regulation . 'Trigger' -> trigger . 'Recipients' -> recipients .
		'Threshold (hours)' -> thresholdHours . 'Threshold (passengers)' -> thresholdPassengers .
		'Steps' -> steps }
]

{ #category : 'accessing' }
CosoReportingObligation >> recipients [
	^ recipients
]

{ #category : 'accessing' }
CosoReportingObligation >> recipients: anObject [
	recipients := anObject
]

{ #category : 'accessing' }
CosoReportingObligation >> regulation [
	^ regulation
]

{ #category : 'accessing' }
CosoReportingObligation >> regulation: anObject [
	regulation := anObject
]

{ #category : 'accessing' }
CosoReportingObligation >> steps [
	^ steps
]

{ #category : 'accessing' }
CosoReportingObligation >> steps: anObject [
	steps := anObject
]

{ #category : 'accessing' }
CosoReportingObligation >> thresholdHours [
	^ thresholdHours
]

{ #category : 'accessing' }
CosoReportingObligation >> thresholdHours: anObject [
	thresholdHours := anObject
]

{ #category : 'accessing' }
CosoReportingObligation >> thresholdPassengers [
	^ thresholdPassengers
]

{ #category : 'accessing' }
CosoReportingObligation >> thresholdPassengers: anObject [
	thresholdPassengers := anObject
]

{ #category : 'accessing' }
CosoReportingObligation >> trigger [
	^ trigger
]

{ #category : 'accessing' }
CosoReportingObligation >> trigger: anObject [
	trigger := anObject
]
