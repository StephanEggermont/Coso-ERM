Class {
	#name : 'CosoAsset',
	#superclass : 'CosoObject',
	#instVars : [
		'kind',
		'vendor',
		'lifecycle',
		'patchPolicy',
		'knownVulnerabilities',
		'zone',
		'criticality',
		'hosting',
		'patchJustification',
		'compensatingControls'
	],
	#category : 'COSO-ERM-Architecture',
	#package : 'COSO-ERM-Architecture'
}

{ #category : 'accessing' }
CosoAsset >> compensatingControls [
	^ compensatingControls
]

{ #category : 'accessing' }
CosoAsset >> compensatingControls: anObject [
	compensatingControls := anObject
]

{ #category : 'accessing' }
CosoAsset >> criticality [
	^ criticality
]

{ #category : 'accessing' }
CosoAsset >> criticality: anObject [
	criticality := anObject
]

{ #category : 'model' }
CosoAsset >> displayName [
	^ name
]

{ #category : 'model' }
CosoAsset >> exceptionState [
	self isPatchException ifFalse: [ ^ #none ].
	^ self hasDocumentedException ifTrue: [ #documented ] ifFalse: [ #undocumented ]
]

{ #category : 'views' }
CosoAsset >> gtCompensatingFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Compensating controls';
		priority: 2;
		items: [ compensatingControls ];
		column: 'Control' text: [ :c | c name ];
		column: 'Effectiveness' text: [ :c | c statusText ] width: 120
]

{ #category : 'model' }
CosoAsset >> hasDocumentedException [
	^ patchJustification notNil and: [ patchJustification notEmpty ]
]

{ #category : 'accessing' }
CosoAsset >> hosting [
	^ hosting
]

{ #category : 'accessing' }
CosoAsset >> hosting: anObject [
	hosting := anObject
]

{ #category : 'model' }
CosoAsset >> initialize [
	super initialize.
	lifecycle := #supported.
	patchPolicy := #online.
	knownVulnerabilities := 0.
	hosting := #onPrem.
	compensatingControls := OrderedCollection new
]

{ #category : 'model' }
CosoAsset >> isPatchException [
	^ patchPolicy ~= #online
]

{ #category : 'accessing' }
CosoAsset >> kind [
	^ kind
]

{ #category : 'accessing' }
CosoAsset >> kind: anObject [
	kind := anObject
]

{ #category : 'accessing' }
CosoAsset >> knownVulnerabilities [
	^ knownVulnerabilities
]

{ #category : 'accessing' }
CosoAsset >> knownVulnerabilities: anObject [
	knownVulnerabilities := anObject
]

{ #category : 'accessing' }
CosoAsset >> lifecycle [
	^ lifecycle
]

{ #category : 'accessing' }
CosoAsset >> lifecycle: anObject [
	lifecycle := anObject
]

{ #category : 'model' }
CosoAsset >> mapColor [
	^ CosoRatingScale fillColorForLevel: (CosoRatingScale levelForStatus: lifecycle)
]

{ #category : 'model' }
CosoAsset >> overviewPairs [
	^ super overviewPairs , {
		'Kind' -> kind . 'Vendor' -> vendor . 'Zone' -> zone . 'Hosting' -> hosting .
		'Lifecycle' -> lifecycle . 'Patch policy' -> patchPolicy .
		'Exception state' -> self exceptionState . 'Justification' -> patchJustification .
		'Compensating controls' -> compensatingControls .
		'Known vulnerabilities' -> knownVulnerabilities . 'Criticality' -> criticality }
]

{ #category : 'accessing' }
CosoAsset >> patchJustification [
	^ patchJustification
]

{ #category : 'accessing' }
CosoAsset >> patchJustification: anObject [
	patchJustification := anObject
]

{ #category : 'accessing' }
CosoAsset >> patchPolicy [
	^ patchPolicy
]

{ #category : 'accessing' }
CosoAsset >> patchPolicy: anObject [
	patchPolicy := anObject
]

{ #category : 'model' }
CosoAsset >> statusText [
	^ CosoUi statusText: lifecycle
]

{ #category : 'accessing' }
CosoAsset >> vendor [
	^ vendor
]

{ #category : 'accessing' }
CosoAsset >> vendor: anObject [
	vendor := anObject
]

{ #category : 'accessing' }
CosoAsset >> zone [
	^ zone
]

{ #category : 'accessing' }
CosoAsset >> zone: anObject [
	zone := anObject
]
