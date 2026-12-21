Class {
	#name : 'CosoComponent',
	#superclass : 'CosoObject',
	#instVars : [
		'number',
		'principles'
	],
	#category : 'COSO-ERM-Framework',
	#package : 'COSO-ERM-Framework'
}

{ #category : 'model' }
CosoComponent >> addPrinciple: aPrinciple [
	aPrinciple component: self.
	^ principles add: aPrinciple
]

{ #category : 'model' }
CosoComponent >> cosoChildren [
	^ principles
]

{ #category : 'model' }
CosoComponent >> displayName [
	^ number printString, '. ', name
]

{ #category : 'views' }
CosoComponent >> gtPrinciplesFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Principles';
		priority: 2;
		items: [ principles ];
		column: '#' text: [ :p | p number printString ] width: 40;
		column: 'Principle' text: [ :p | p name ] width: 380;
		column: 'Description' text: [ :p | p description ]
]

{ #category : 'model' }
CosoComponent >> initialize [
	super initialize.
	principles := OrderedCollection new
]

{ #category : 'model' }
CosoComponent >> mapColor [
	^ Color r: 0.85 g: 0.85 b: 0.95
]

{ #category : 'accessing' }
CosoComponent >> number [
	^ number
]

{ #category : 'accessing' }
CosoComponent >> number: anObject [
	number := anObject
]

{ #category : 'model' }
CosoComponent >> overviewPairs [
	^ super overviewPairs , { 'Number' -> number . 'Principles' -> principles }
]

{ #category : 'accessing' }
CosoComponent >> principles [
	^principles
]

{ #category : 'accessing' }
CosoComponent >> principles: anObject [
	principles := anObject
]
