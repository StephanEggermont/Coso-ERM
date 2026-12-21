Class {
	#name : 'CosoPerson',
	#superclass : 'CosoObject',
	#instVars : [
		'role',
		'unit'
	],
	#category : 'COSO-ERM-Governance',
	#package : 'COSO-ERM-Governance'
}

{ #category : 'model' }
CosoPerson >> displayName [
	^ role isNil ifTrue: [ name ] ifFalse: [ name, ' (', role, ')' ]
]

{ #category : 'model' }
CosoPerson >> overviewPairs [
	^ super overviewPairs , { 'Role' -> role . 'Unit' -> unit }
]

{ #category : 'accessing' }
CosoPerson >> role [
	^ role
]

{ #category : 'accessing' }
CosoPerson >> role: anObject [
	role := anObject
]

{ #category : 'accessing' }
CosoPerson >> unit [
	^ unit
]

{ #category : 'accessing' }
CosoPerson >> unit: anObject [
	unit := anObject
]
