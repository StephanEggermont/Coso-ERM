Class {
	#name : 'CosoImprovementAction',
	#superclass : 'CosoObject',
	#instVars : [
		'source',
		'owner',
		'dueDate',
		'status',
		'priority'
	],
	#category : 'COSO-ERM-Review',
	#package : 'COSO-ERM-Review'
}

{ #category : 'model' }
CosoImprovementAction >> cosoDate [
	^ dueDate
]

{ #category : 'model' }
CosoImprovementAction >> cosoDetail [
	^ self formatValue: owner
]

{ #category : 'accessing' }
CosoImprovementAction >> dueDate: anObject [
	dueDate := anObject
]

{ #category : 'model' }
CosoImprovementAction >> effectiveStatus [
	^ self isOverdue ifTrue: [ #overdue ] ifFalse: [ status ]
]

{ #category : 'model' }
CosoImprovementAction >> initialize [
	super initialize.
	status := #open
]

{ #category : 'model' }
CosoImprovementAction >> isOverdue [
	^ dueDate notNil and: [ status ~= #done and: [ dueDate < Date today ] ]
]

{ #category : 'model' }
CosoImprovementAction >> overviewPairs [
	^ super overviewPairs , { 'Source' -> source . 'Owner' -> owner . 'Due' -> dueDate . 'Status' -> self effectiveStatus . 'Priority' -> priority }
]

{ #category : 'accessing' }
CosoImprovementAction >> owner [
	^ owner
]

{ #category : 'accessing' }
CosoImprovementAction >> owner: anObject [
	owner := anObject
]

{ #category : 'accessing' }
CosoImprovementAction >> priority [
	^ priority
]

{ #category : 'accessing' }
CosoImprovementAction >> priority: anObject [
	priority := anObject
]

{ #category : 'accessing' }
CosoImprovementAction >> source [
	^ source
]

{ #category : 'accessing' }
CosoImprovementAction >> source: anObject [
	source := anObject
]

{ #category : 'accessing' }
CosoImprovementAction >> status [
	^ status
]

{ #category : 'accessing' }
CosoImprovementAction >> status: anObject [
	status := anObject
]

{ #category : 'model' }
CosoImprovementAction >> statusText [
	^ CosoUi statusText: self effectiveStatus
]
