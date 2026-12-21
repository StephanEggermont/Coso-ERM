Class {
	#name : 'CosoConduit',
	#superclass : 'CosoObject',
	#instVars : [
		'fromZone',
		'toZone',
		'protocols',
		'direction',
		'encrypted',
		'controls',
		'slTarget',
		'slAchieved'
	],
	#category : 'COSO-ERM-Architecture',
	#package : 'COSO-ERM-Architecture'
}

{ #category : 'accessing' }
CosoConduit >> controls [
	^ controls
]

{ #category : 'accessing' }
CosoConduit >> controls: anObject [
	controls := anObject
]

{ #category : 'model' }
CosoConduit >> crossesOtBoundary [
	^ (fromZone domain = #ot) ~= (toZone domain = #ot)
]

{ #category : 'accessing' }
CosoConduit >> direction [
	^ direction
]

{ #category : 'accessing' }
CosoConduit >> direction: anObject [
	direction := anObject
]

{ #category : 'model' }
CosoConduit >> displayName [
	^ (fromZone ifNil: [ '?' ] ifNotNil: [ :z | z name ]), ' <-> ', (toZone ifNil: [ '?' ] ifNotNil: [ :z | z name ])
]

{ #category : 'accessing' }
CosoConduit >> encrypted [
	^ encrypted
]

{ #category : 'accessing' }
CosoConduit >> encrypted: anObject [
	encrypted := anObject
]

{ #category : 'accessing' }
CosoConduit >> fromZone [
	^ fromZone
]

{ #category : 'accessing' }
CosoConduit >> fromZone: anObject [
	fromZone := anObject
]

{ #category : 'model' }
CosoConduit >> gap [
	^ (slTarget isNil or: [ slAchieved isNil ]) ifTrue: [ nil ] ifFalse: [ slTarget - slAchieved ]
]

{ #category : 'views' }
CosoConduit >> gtProtocolsFor: aView [
	<gtView>
	^ aView list
		title: 'Protocols';
		priority: 2;
		items: [ protocols ]
]

{ #category : 'model' }
CosoConduit >> initialize [
	super initialize.
	protocols := OrderedCollection new.
	controls := OrderedCollection new.
	direction := #bidirectional.
	encrypted := false
]

{ #category : 'model' }
CosoConduit >> overviewPairs [
	^ super overviewPairs , {
		'From' -> fromZone . 'To' -> toZone . 'Protocols' -> protocols .
		'Direction' -> direction . 'Encrypted' -> encrypted .
		'SL-T' -> slTarget . 'SL-A' -> slAchieved . 'Controls' -> controls }
]

{ #category : 'accessing' }
CosoConduit >> protocols [
	^ protocols
]

{ #category : 'accessing' }
CosoConduit >> protocols: anObject [
	protocols := anObject
]

{ #category : 'accessing' }
CosoConduit >> slAchieved [
	^ slAchieved
]

{ #category : 'accessing' }
CosoConduit >> slAchieved: anObject [
	slAchieved := anObject
]

{ #category : 'accessing' }
CosoConduit >> slTarget [
	^ slTarget
]

{ #category : 'accessing' }
CosoConduit >> slTarget: anObject [
	slTarget := anObject
]

{ #category : 'model' }
CosoConduit >> statusText [
	| g |
	g := self gap.
	g isNil ifTrue: [ ^ '' ].
	^ CosoUi styledText: 'SL-A ', slAchieved printString, ' of ', slTarget printString level: (g <= 0 ifTrue: [ #low ] ifFalse: [ g = 1 ifTrue: [ #moderate ] ifFalse: [ #critical ] ])
]

{ #category : 'accessing' }
CosoConduit >> toZone [
	^ toZone
]

{ #category : 'accessing' }
CosoConduit >> toZone: anObject [
	toZone := anObject
]
