Class {
	#name : 'CosoObject',
	#superclass : 'Object',
	#instVars : [
		'name',
		'description'
	],
	#category : 'COSO-ERM-Model',
	#package : 'COSO-ERM-Model'
}

{ #category : 'polymorphic protocol' }
CosoObject >> cosoChildren [
	^ #()
]

{ #category : 'polymorphic protocol' }
CosoObject >> cosoDate [
	^ nil
]

{ #category : 'polymorphic protocol' }
CosoObject >> cosoDetail [
	^ ''
]

{ #category : 'accessing' }
CosoObject >> description [
	^ description
]

{ #category : 'accessing' }
CosoObject >> description: anObject [
	description := anObject
]

{ #category : 'printing' }
CosoObject >> displayName [
	^ name ifNil: [ '(unnamed)' ]
]

{ #category : 'polymorphic protocol' }
CosoObject >> formatValue: anObject [
	^ CosoUi format: anObject
]

{ #category : 'printing' }
CosoObject >> gtDisplayOn: aStream [
	aStream nextPutAll: self displayName asString
]

{ #category : 'views' }
CosoObject >> gtOverviewFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Overview';
		priority: 1;
		items: [ self overviewPairs ];
		column: 'Property' text: [ :each | each key asRopedText bold ] width: 170;
		column: 'Value' text: [ :each | self formatValue: each value ];
		send: [ :each | each value ]
]

{ #category : 'initialization' }
CosoObject >> initialize [
	super initialize.
	name := ''.
	description := ''
]

{ #category : 'polymorphic protocol' }
CosoObject >> kindLabel [
	^ String streamContents: [ :s |
		(self class name allButFirst: 4) doWithIndex: [ :c :i |
			(i > 1 and: [ c isUppercase ]) ifTrue: [ s space ].
			s nextPut: c ] ]
]

{ #category : 'polymorphic protocol' }
CosoObject >> mapColor [
	^ Color veryLightGray
]

{ #category : 'accessing' }
CosoObject >> name [
	^ name
]

{ #category : 'accessing' }
CosoObject >> name: anObject [
	name := anObject
]

{ #category : 'polymorphic protocol' }
CosoObject >> overviewPairs [
	^ { 'Name' -> name . 'Description' -> description }
]

{ #category : 'printing' }
CosoObject >> printOn: aStream [
	aStream
		nextPutAll: self class name;
		nextPut: $(;
		nextPutAll: self displayName asString;
		nextPut: $)
]

{ #category : 'polymorphic protocol' }
CosoObject >> statusText [
	^ ''
]

{ #category : 'polymorphic protocol' }
CosoObject >> uniqueOf: aCollection [
	| seen |
	seen := OrderedCollection new.
	aCollection do: [ :each | (seen includes: each) ifFalse: [ seen add: each ] ].
	^ seen
]
