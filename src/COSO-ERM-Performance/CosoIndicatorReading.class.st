Class {
	#name : 'CosoIndicatorReading',
	#superclass : 'Object',
	#instVars : [
		'date',
		'measure'
	],
	#category : 'COSO-ERM-Performance',
	#package : 'COSO-ERM-Performance'
}

{ #category : 'accessing' }
CosoIndicatorReading >> date [
	^ date
]

{ #category : 'accessing' }
CosoIndicatorReading >> date: anObject [
	date := anObject
]

{ #category : 'accessing' }
CosoIndicatorReading >> measure [
	^ measure
]

{ #category : 'accessing' }
CosoIndicatorReading >> measure: anObject [
	measure := anObject
]

{ #category : 'printing' }
CosoIndicatorReading >> printOn: aStream [
	aStream nextPutAll: 'Reading('; print: date; nextPutAll: ' = '; print: measure; nextPut: $)
]
