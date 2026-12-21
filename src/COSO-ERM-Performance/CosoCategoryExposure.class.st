Class {
	#name : 'CosoCategoryExposure',
	#superclass : 'CosoObject',
	#instVars : [
		'category',
		'risks',
		'appetite'
	],
	#category : 'COSO-ERM-Performance',
	#package : 'COSO-ERM-Performance'
}

{ #category : 'accessing' }
CosoCategoryExposure >> appetite [
	^ appetite
]

{ #category : 'accessing' }
CosoCategoryExposure >> appetite: anObject [
	appetite := anObject
]

{ #category : 'model' }
CosoCategoryExposure >> averageResidual [
	^ risks isEmpty
		ifTrue: [ 0 ]
		ifFalse: [ (risks inject: 0 into: [ :s :r | s + r residualScore ]) / risks size ]
]

{ #category : 'model' }
CosoCategoryExposure >> caption [
	^ risks size printString, ' risk(s), max residual ', self maxResidual printString,
		' (', (CosoUi format: self level), ')',
		(self isWithinAppetite ifTrue: [ '' ] ifFalse: [ ' - OUTSIDE APPETITE' ])
]

{ #category : 'accessing' }
CosoCategoryExposure >> category [
	^ category
]

{ #category : 'accessing' }
CosoCategoryExposure >> category: anObject [
	category := anObject
]

{ #category : 'model' }
CosoCategoryExposure >> displayName [
	^ category displayName
]

{ #category : 'views' }
CosoCategoryExposure >> gtRisksFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Risks';
		priority: 2;
		items: [ risks asSortedCollection: [ :a :b | a residualScore >= b residualScore ] ];
		column: 'ID' text: [ :r | r id ] width: 60;
		column: 'Risk' text: [ :r | r name ];
		column: 'Inherent' text: [ :r | r inherentText ] width: 110;
		column: 'Residual' text: [ :r | r residualText ] width: 110
]

{ #category : 'model' }
CosoCategoryExposure >> initialize [
	super initialize.
	risks := OrderedCollection new
]

{ #category : 'model' }
CosoCategoryExposure >> isWithinAppetite [
	^ appetite isNil or: [ appetite accepts: self maxResidual ]
]

{ #category : 'model' }
CosoCategoryExposure >> level [
	^ CosoRatingScale levelForScore: self maxResidual
]

{ #category : 'model' }
CosoCategoryExposure >> maxResidual [
	^ risks inject: 0 into: [ :m :r | m max: r residualScore ]
]

{ #category : 'model' }
CosoCategoryExposure >> overviewPairs [
	^ { 'Category' -> category . 'Appetite' -> appetite . 'Risks' -> risks .
		'Highest residual score' -> self maxResidual . 'Average residual score' -> self averageResidual asFloat .
		'Within appetite' -> self isWithinAppetite }
]

{ #category : 'accessing' }
CosoCategoryExposure >> risks [
	^ risks
]

{ #category : 'accessing' }
CosoCategoryExposure >> risks: anObject [
	risks := anObject
]

{ #category : 'model' }
CosoCategoryExposure >> statusText [
	^ self isWithinAppetite
		ifTrue: [ CosoUi styledText: 'Within appetite' level: #low ]
		ifFalse: [ CosoUi styledText: 'Outside appetite' level: #critical ]
]
