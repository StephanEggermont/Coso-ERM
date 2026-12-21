Class {
	#name : 'CosoPrinciple',
	#superclass : 'CosoObject',
	#instVars : [
		'number',
		'component'
	],
	#category : 'COSO-ERM-Framework',
	#package : 'COSO-ERM-Framework'
}

{ #category : 'accessing' }
CosoPrinciple >> component [
	^ component
]

{ #category : 'accessing' }
CosoPrinciple >> component: anObject [
	component := anObject
]

{ #category : 'model' }
CosoPrinciple >> displayName [
	^ number printString, '. ', name
]

{ #category : 'accessing' }
CosoPrinciple >> number [
	^ number
]

{ #category : 'accessing' }
CosoPrinciple >> number: anObject [
	number := anObject
]

{ #category : 'model' }
CosoPrinciple >> overviewPairs [
	^ super overviewPairs , { 'Number' -> number . 'Component' -> component }
]
