Class {
	#name : 'CosoCategoryAppetite',
	#superclass : 'CosoObject',
	#instVars : [
		'category',
		'acceptableLevel',
		'metric'
	],
	#category : 'COSO-ERM-Strategy',
	#package : 'COSO-ERM-Strategy'
}

{ #category : 'accessing' }
CosoCategoryAppetite >> acceptableLevel [
	^ acceptableLevel
]

{ #category : 'accessing' }
CosoCategoryAppetite >> acceptableLevel: anObject [
	acceptableLevel := anObject
]

{ #category : 'model' }
CosoCategoryAppetite >> accepts: aScore [
	^ (CosoRatingScale levels indexOf: (CosoRatingScale levelForScore: aScore))
		<= (CosoRatingScale levels indexOf: acceptableLevel)
]

{ #category : 'accessing' }
CosoCategoryAppetite >> category [
	^ category
]

{ #category : 'accessing' }
CosoCategoryAppetite >> category: anObject [
	category := anObject
]

{ #category : 'model' }
CosoCategoryAppetite >> displayName [
	^ (category ifNil: [ '?' ] ifNotNil: [ :c | c displayName ]), ' appetite'
]

{ #category : 'model' }
CosoCategoryAppetite >> initialize [
	super initialize.
	acceptableLevel := #moderate
]

{ #category : 'accessing' }
CosoCategoryAppetite >> metric [
	^ metric
]

{ #category : 'accessing' }
CosoCategoryAppetite >> metric: anObject [
	metric := anObject
]

{ #category : 'model' }
CosoCategoryAppetite >> overviewPairs [
	^ super overviewPairs , { 'Category' -> category . 'Acceptable residual level' -> acceptableLevel . 'Metric' -> metric }
]

{ #category : 'model' }
CosoCategoryAppetite >> statusText [
	^ CosoUi styledText: (self formatValue: acceptableLevel) level: acceptableLevel
]
