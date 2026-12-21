Class {
	#name : 'CosoInformationSystem',
	#superclass : 'CosoObject',
	#instVars : [
		'purpose',
		'owner',
		'dataSources',
		'supportedPrinciples'
	],
	#category : 'COSO-ERM-Reporting',
	#package : 'COSO-ERM-Reporting'
}

{ #category : 'model' }
CosoInformationSystem >> cosoDetail [
	^ self formatValue: purpose
]

{ #category : 'accessing' }
CosoInformationSystem >> dataSources [
	^ dataSources
]

{ #category : 'accessing' }
CosoInformationSystem >> dataSources: anObject [
	dataSources := anObject
]

{ #category : 'views' }
CosoInformationSystem >> gtDataSourcesFor: aView [
	<gtView>
	^ aView list
		title: 'Data sources';
		priority: 2;
		items: [ dataSources ]
]

{ #category : 'model' }
CosoInformationSystem >> initialize [
	super initialize.
	dataSources := OrderedCollection new.
	supportedPrinciples := OrderedCollection new
]

{ #category : 'model' }
CosoInformationSystem >> overviewPairs [
	^ super overviewPairs , { 'Purpose' -> purpose . 'Owner' -> owner . 'Data sources' -> dataSources . 'Supports principles' -> supportedPrinciples }
]

{ #category : 'accessing' }
CosoInformationSystem >> owner [
	^ owner
]

{ #category : 'accessing' }
CosoInformationSystem >> owner: anObject [
	owner := anObject
]

{ #category : 'accessing' }
CosoInformationSystem >> purpose [
	^ purpose
]

{ #category : 'accessing' }
CosoInformationSystem >> purpose: anObject [
	purpose := anObject
]

{ #category : 'accessing' }
CosoInformationSystem >> supportedPrinciples [
	^ supportedPrinciples
]

{ #category : 'accessing' }
CosoInformationSystem >> supportedPrinciples: anObject [
	supportedPrinciples := anObject
]
