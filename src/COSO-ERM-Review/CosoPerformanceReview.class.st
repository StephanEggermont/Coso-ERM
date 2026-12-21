Class {
	#name : 'CosoPerformanceReview',
	#superclass : 'CosoObject',
	#instVars : [
		'reviewedOn',
		'reviewer',
		'scope',
		'findings',
		'objectivesReviewed',
		'conclusion'
	],
	#category : 'COSO-ERM-Review',
	#package : 'COSO-ERM-Review'
}

{ #category : 'accessing' }
CosoPerformanceReview >> conclusion [
	^ conclusion
]

{ #category : 'accessing' }
CosoPerformanceReview >> conclusion: anObject [
	conclusion := anObject
]

{ #category : 'model' }
CosoPerformanceReview >> cosoDate [
	^ reviewedOn
]

{ #category : 'model' }
CosoPerformanceReview >> cosoDetail [
	^ self formatValue: scope
]

{ #category : 'accessing' }
CosoPerformanceReview >> findings [
	^ findings
]

{ #category : 'accessing' }
CosoPerformanceReview >> findings: anObject [
	findings := anObject
]

{ #category : 'views' }
CosoPerformanceReview >> gtFindingsFor: aView [
	<gtView>
	^ aView list
		title: 'Findings';
		priority: 2;
		items: [ findings ]
]

{ #category : 'views' }
CosoPerformanceReview >> gtObjectivesFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Objectives reviewed';
		priority: 3;
		items: [ objectivesReviewed ];
		column: 'Objective' text: [ :o | o name ];
		column: 'Actual' text: [ :o | self formatValue: o actual ] width: 80;
		column: 'Status' text: [ :o | o statusText ] width: 140
]

{ #category : 'model' }
CosoPerformanceReview >> initialize [
	super initialize.
	findings := OrderedCollection new.
	objectivesReviewed := OrderedCollection new
]

{ #category : 'accessing' }
CosoPerformanceReview >> objectivesReviewed [
	^ objectivesReviewed
]

{ #category : 'accessing' }
CosoPerformanceReview >> objectivesReviewed: anObject [
	objectivesReviewed := anObject
]

{ #category : 'model' }
CosoPerformanceReview >> overviewPairs [
	^ super overviewPairs , { 'Reviewed on' -> reviewedOn . 'Reviewer' -> reviewer . 'Scope' -> scope . 'Findings' -> findings . 'Objectives reviewed' -> objectivesReviewed . 'Conclusion' -> conclusion }
]

{ #category : 'accessing' }
CosoPerformanceReview >> reviewedOn [
	^reviewedOn
]

{ #category : 'accessing' }
CosoPerformanceReview >> reviewedOn: anObject [
	reviewedOn := anObject
]

{ #category : 'accessing' }
CosoPerformanceReview >> reviewer [
	^ reviewer
]

{ #category : 'accessing' }
CosoPerformanceReview >> reviewer: anObject [
	reviewer := anObject
]

{ #category : 'accessing' }
CosoPerformanceReview >> scope [
	^ scope
]

{ #category : 'accessing' }
CosoPerformanceReview >> scope: anObject [
	scope := anObject
]
