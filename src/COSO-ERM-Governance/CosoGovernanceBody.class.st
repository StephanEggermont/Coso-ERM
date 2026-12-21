Class {
	#name : 'CosoGovernanceBody',
	#superclass : 'CosoObject',
	#instVars : [
		'kind',
		'members',
		'responsibilities',
		'meetingFrequency'
	],
	#category : 'COSO-ERM-Governance',
	#package : 'COSO-ERM-Governance'
}

{ #category : 'model' }
CosoGovernanceBody >> addMember: aPerson [
	^ members add: aPerson
]

{ #category : 'model' }
CosoGovernanceBody >> addResponsibility: aString [
	^ responsibilities add: aString
]

{ #category : 'model' }
CosoGovernanceBody >> cosoDetail [
	^ (self formatValue: kind), ', ', (self formatValue: meetingFrequency)
]

{ #category : 'views' }
CosoGovernanceBody >> gtMembersFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Members';
		priority: 2;
		items: [ members ];
		column: 'Name' text: [ :p | p name ];
		column: 'Role' text: [ :p | self formatValue: p role ]
]

{ #category : 'views' }
CosoGovernanceBody >> gtResponsibilitiesFor: aView [
	<gtView>
	^ aView list
		title: 'Responsibilities';
		priority: 3;
		items: [ responsibilities ]
]

{ #category : 'model' }
CosoGovernanceBody >> initialize [
	super initialize.
	members := OrderedCollection new.
	responsibilities := OrderedCollection new.
	kind := #committee
]

{ #category : 'accessing' }
CosoGovernanceBody >> kind [
	^ kind
]

{ #category : 'accessing' }
CosoGovernanceBody >> kind: anObject [
	kind := anObject
]

{ #category : 'accessing' }
CosoGovernanceBody >> meetingFrequency [
	^ meetingFrequency
]

{ #category : 'accessing' }
CosoGovernanceBody >> meetingFrequency: anObject [
	meetingFrequency := anObject
]

{ #category : 'accessing' }
CosoGovernanceBody >> members [
	^ members
]

{ #category : 'accessing' }
CosoGovernanceBody >> members: anObject [
	members := anObject
]

{ #category : 'model' }
CosoGovernanceBody >> overviewPairs [
	^ super overviewPairs , { 'Kind' -> kind . 'Meets' -> meetingFrequency . 'Members' -> members . 'Responsibilities' -> responsibilities }
]

{ #category : 'accessing' }
CosoGovernanceBody >> responsibilities [
	^ responsibilities
]

{ #category : 'accessing' }
CosoGovernanceBody >> responsibilities: anObject [
	responsibilities := anObject
]
