Class {
	#name : 'CosoRiskAppetite',
	#superclass : 'CosoObject',
	#instVars : [
		'statement',
		'categoryAppetites',
		'approvedBy',
		'approvedOn'
	],
	#category : 'COSO-ERM-Strategy',
	#package : 'COSO-ERM-Strategy'
}

{ #category : 'model' }
CosoRiskAppetite >> addCategoryAppetite: anAppetite [
	^ categoryAppetites add: anAppetite
]

{ #category : 'model' }
CosoRiskAppetite >> appetiteFor: aCategory [
	^ categoryAppetites detect: [ :a | a category = aCategory ] ifNone: [ nil ]
]

{ #category : 'accessing' }
CosoRiskAppetite >> approvedBy [
	^ approvedBy
]

{ #category : 'accessing' }
CosoRiskAppetite >> approvedBy: anObject [
	approvedBy := anObject
]

{ #category : 'accessing' }
CosoRiskAppetite >> approvedOn [
	^ approvedOn
]

{ #category : 'accessing' }
CosoRiskAppetite >> approvedOn: anObject [
	approvedOn := anObject
]

{ #category : 'accessing' }
CosoRiskAppetite >> categoryAppetites [
	^ categoryAppetites
]

{ #category : 'accessing' }
CosoRiskAppetite >> categoryAppetites: anObject [
	categoryAppetites := anObject
]

{ #category : 'views' }
CosoRiskAppetite >> gtCategoriesFor: aView [
	<gtView>
	^ aView columnedList
		title: 'By category';
		priority: 2;
		items: [ categoryAppetites ];
		column: 'Category' text: [ :a | a category displayName ] width: 160;
		column: 'Acceptable residual' text: [ :a | a statusText ] width: 160;
		column: 'Metric' text: [ :a | self formatValue: a metric ]
]

{ #category : 'model' }
CosoRiskAppetite >> initialize [
	super initialize.
	name := 'Risk appetite'.
	categoryAppetites := OrderedCollection new
]

{ #category : 'model' }
CosoRiskAppetite >> overviewPairs [
	^ super overviewPairs , { 'Statement' -> statement . 'Approved by' -> approvedBy . 'Approved on' -> approvedOn . 'Category appetites' -> categoryAppetites }
]

{ #category : 'accessing' }
CosoRiskAppetite >> statement [
	^ statement
]

{ #category : 'accessing' }
CosoRiskAppetite >> statement: anObject [
	statement := anObject
]
