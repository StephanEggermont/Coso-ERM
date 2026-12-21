Class {
	#name : 'CosoOrganizationalUnit',
	#superclass : 'CosoObject',
	#instVars : [
		'level',
		'parent',
		'children',
		'head'
	],
	#category : 'COSO-ERM-Governance',
	#package : 'COSO-ERM-Governance'
}

{ #category : 'model' }
CosoOrganizationalUnit >> addChild: aUnit [
	aUnit parent: self.
	^ children add: aUnit
]

{ #category : 'model' }
CosoOrganizationalUnit >> allDescendants [
	^ children , (children flatCollect: [ :c | c allDescendants ])
]

{ #category : 'accessing' }
CosoOrganizationalUnit >> children [
	^ children
]

{ #category : 'accessing' }
CosoOrganizationalUnit >> children: anObject [
	children := anObject
]

{ #category : 'model' }
CosoOrganizationalUnit >> cosoDetail [
	^ self formatValue: level
]

{ #category : 'views' }
CosoOrganizationalUnit >> gtHierarchyFor: aView [
	<gtView>
	^ aView columnedTree
		title: 'Hierarchy';
		priority: 2;
		items: [ { self } ];
		children: [ :each | each children ];
		column: 'Name' text: [ :each | each name ];
		column: 'Level' text: [ :each | self formatValue: each level ] width: 130;
		column: 'Head' text: [ :each | self formatValue: each head ] width: 220;
		expandAll
]

{ #category : 'accessing' }
CosoOrganizationalUnit >> head [
	^ head
]

{ #category : 'accessing' }
CosoOrganizationalUnit >> head: anObject [
	head := anObject
]

{ #category : 'model' }
CosoOrganizationalUnit >> initialize [
	super initialize.
	children := OrderedCollection new.
	level := #function
]

{ #category : 'accessing' }
CosoOrganizationalUnit >> level [
	^ level
]

{ #category : 'accessing' }
CosoOrganizationalUnit >> level: anObject [
	level := anObject
]

{ #category : 'model' }
CosoOrganizationalUnit >> overviewPairs [
	^ super overviewPairs , { 'Level' -> level . 'Parent' -> parent . 'Head' -> head . 'Sub-units' -> children }
]

{ #category : 'accessing' }
CosoOrganizationalUnit >> parent [
	^ parent
]

{ #category : 'accessing' }
CosoOrganizationalUnit >> parent: anObject [
	parent := anObject
]
