Class {
	#name : 'CosoCoreValue',
	#superclass : 'CosoObject',
	#instVars : [
		'expectedBehaviours'
	],
	#category : 'COSO-ERM-Governance',
	#package : 'COSO-ERM-Governance'
}

{ #category : 'model' }
CosoCoreValue >> addBehaviour: aString [
	^ expectedBehaviours add: aString
]

{ #category : 'accessing' }
CosoCoreValue >> expectedBehaviours [
	^ expectedBehaviours
]

{ #category : 'accessing' }
CosoCoreValue >> expectedBehaviours: anObject [
	expectedBehaviours := anObject
]

{ #category : 'views' }
CosoCoreValue >> gtBehavioursFor: aView [
	<gtView>
	^ aView list
		title: 'Expected behaviours';
		priority: 2;
		items: [ expectedBehaviours ]
]

{ #category : 'model' }
CosoCoreValue >> initialize [
	super initialize.
	expectedBehaviours := OrderedCollection new
]

{ #category : 'model' }
CosoCoreValue >> overviewPairs [
	^ super overviewPairs , { 'Expected behaviours' -> expectedBehaviours }
]
