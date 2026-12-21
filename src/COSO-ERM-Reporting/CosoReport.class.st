Class {
	#name : 'CosoReport',
	#superclass : 'CosoObject',
	#instVars : [
		'kind',
		'audience',
		'frequency',
		'topics',
		'lastIssuedOn',
		'preparedBy'
	],
	#category : 'COSO-ERM-Reporting',
	#package : 'COSO-ERM-Reporting'
}

{ #category : 'accessing' }
CosoReport >> audience [
	^ audience
]

{ #category : 'accessing' }
CosoReport >> audience: anObject [
	audience := anObject
]

{ #category : 'model' }
CosoReport >> cosoDate [
	^ lastIssuedOn
]

{ #category : 'model' }
CosoReport >> cosoDetail [
	^ (self formatValue: audience), ' / ', (self formatValue: frequency)
]

{ #category : 'accessing' }
CosoReport >> frequency [
	^ frequency
]

{ #category : 'accessing' }
CosoReport >> frequency: anObject [
	frequency := anObject
]

{ #category : 'model' }
CosoReport >> initialize [
	super initialize.
	topics := OrderedCollection new
]

{ #category : 'accessing' }
CosoReport >> kind [
	^ kind
]

{ #category : 'accessing' }
CosoReport >> kind: anObject [
	kind := anObject
]

{ #category : 'accessing' }
CosoReport >> lastIssuedOn: anObject [
	lastIssuedOn := anObject
]

{ #category : 'model' }
CosoReport >> overviewPairs [
	^ super overviewPairs , { 'Kind' -> kind . 'Audience' -> audience . 'Frequency' -> frequency . 'Topics' -> topics . 'Last issued' -> lastIssuedOn . 'Prepared by' -> preparedBy }
]

{ #category : 'accessing' }
CosoReport >> preparedBy [
	^ preparedBy
]

{ #category : 'accessing' }
CosoReport >> preparedBy: anObject [
	preparedBy := anObject
]

{ #category : 'accessing' }
CosoReport >> topics [
	^ topics
]

{ #category : 'accessing' }
CosoReport >> topics: anObject [
	topics := anObject
]
