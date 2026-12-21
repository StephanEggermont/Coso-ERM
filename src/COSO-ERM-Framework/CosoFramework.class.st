Class {
	#name : 'CosoFramework',
	#superclass : 'CosoObject',
	#instVars : [
		'components',
		'version'
	],
	#classVars : [
		'Default'
	],
	#category : 'COSO-ERM-Framework',
	#package : 'COSO-ERM-Framework'
}

{ #category : 'accessing' }
CosoFramework class >> default [
	^ Default ifNil: [ Default := self newStandard ]
]

{ #category : 'accessing' }
CosoFramework class >> newStandard [
	^ self new
		name: 'COSO ERM - Integrating with Strategy and Performance';
		version: '2017';
		description: 'Five interrelated components and twenty principles covering governance through reporting.';
		loadStandardContent;
		yourself
]

{ #category : 'accessing' }
CosoFramework class >> reset [
	Default := nil
]

{ #category : 'accessing' }
CosoFramework >> componentNamed: aString [
	^ components detect: [ :c | c name = aString ]
]

{ #category : 'accessing' }
CosoFramework >> components [
	^ components
]

{ #category : 'accessing' }
CosoFramework >> components: anObject [
	components := anObject
]

{ #category : 'views' }
CosoFramework >> gtBoardFor: aView [
	<gtView>
	^ aView explicit
		title: 'Board';
		priority: 3;
		stencil: [ CosoUi principleBoardFor: self implementation: [ :p | nil ] ]
]

{ #category : 'views' }
CosoFramework >> gtFrameworkFor: aView [
	<gtView>
	^ aView columnedTree
		title: 'Components and principles';
		priority: 2;
		items: [ components ];
		children: [ :each | (each isKindOf: CosoComponent) ifTrue: [ each principles ] ifFalse: [ #() ] ];
		column: 'Name' text: [ :each | each displayName ];
		column: 'Description' text: [ :each | each description ];
		expandUpTo: 1
]

{ #category : 'initialization' }
CosoFramework >> initialize [
	super initialize.
	components := OrderedCollection new
]

{ #category : 'initialization' }
CosoFramework >> loadStandardContent [
	| number |
	number := 0.
	self standardContent do: [ :componentSpec |
		| component |
		component := CosoComponent new
			number: components size + 1;
			name: componentSpec first;
			description: componentSpec second;
			yourself.
		componentSpec third do: [ :principleSpec |
			number := number + 1.
			component addPrinciple: (CosoPrinciple new
				number: number;
				name: principleSpec first;
				description: principleSpec second;
				yourself) ].
		components add: component ]
]

{ #category : 'accessing' }
CosoFramework >> overviewPairs [
	^ super overviewPairs , { 'Version' -> version . 'Components' -> components . 'Principles' -> self principles }
]

{ #category : 'accessing' }
CosoFramework >> principleNumbered: aNumber [
	^ self principles detect: [ :p | p number = aNumber ]
]

{ #category : 'accessing' }
CosoFramework >> principles [
	^ components flatCollect: [ :c | c principles ]
]

{ #category : 'initialization' }
CosoFramework >> standardContent [
	^ {
	{ 'Governance and Culture'.
	  'Sets the tone of the organization, reinforcing the importance of risk management and establishing oversight responsibilities.'.
	  {
		{ 'Exercises Board Risk Oversight'. 'The board oversees strategy and holds management to account for risk-related responsibilities.' } .
		{ 'Establishes Governance and Operating Models'. 'Operating structures, reporting lines and authorities are set up to pursue strategy and objectives.' } .
		{ 'Defines Desired Culture'. 'The behaviours that characterise the intended risk-aware culture are articulated.' } .
		{ 'Demonstrates Commitment to Core Values'. 'Leaders and staff visibly act in line with the stated core values.' } .
		{ 'Attracts, Develops, and Retains Capable Individuals'. 'Human capital is built, developed and retained in line with strategy and objectives.' } } } .
	{ 'Strategy and Objective-Setting'.
	  'Risk management, strategy and objective-setting work together in strategic planning; appetite is set and aligned with strategy.'.
	  {
		{ 'Analyzes Business Context'. 'Internal and external context is examined for its effect on the risk profile.' } .
		{ 'Defines Risk Appetite'. 'Risk appetite is defined in the context of creating, preserving and realising value.' } .
		{ 'Evaluates Alternative Strategies'. 'Strategic options are compared by their effect on the risk profile.' } .
		{ 'Formulates Business Objectives'. 'Risk is considered when setting business objectives that align with and support strategy.' } } } .
	{ 'Performance'.
	  'Risks that may affect strategy and objectives are identified, assessed, prioritised and responded to, and viewed as a portfolio.'.
	  {
		{ 'Identifies Risk'. 'Risks that could affect strategy and business objectives are identified.' } .
		{ 'Assesses Severity of Risk'. 'The severity of identified risks is assessed.' } .
		{ 'Prioritizes Risks'. 'Risks are ranked to decide where responses are needed first.' } .
		{ 'Implements Risk Responses'. 'Risk responses are selected and implemented.' } .
		{ 'Develops Portfolio View'. 'Risk is viewed in aggregate across the entity, not only risk by risk.' } } } .
	{ 'Review and Revision'.
	  'Reviewing performance and how well the risk management components function over time and in light of substantial change.'.
	  {
		{ 'Assesses Substantial Change'. 'Changes that may substantially affect strategy and objectives are identified and assessed.' } .
		{ 'Reviews Risk and Performance'. 'Performance and practices are reviewed to see what works and where risk has shifted.' } .
		{ 'Pursues Improvement in Enterprise Risk Management'. 'The organization continually improves its risk management.' } } } .
	{ 'Information, Communication, and Reporting'.
	  'Risk management needs continual obtaining and sharing of information from internal and external sources across the entity.'.
	  {
		{ 'Leverages Information and Technology'. 'Information systems and technology are used to capture, process and share risk information.' } .
		{ 'Communicates Risk Information'. 'Risk information is communicated through channels to internal and external stakeholders.' } .
		{ 'Reports on Risk, Culture, and Performance'. 'Reporting on risk, culture and performance is delivered at multiple levels to varied audiences.' } } } }
]

{ #category : 'accessing' }
CosoFramework >> version [
	^ version
]

{ #category : 'accessing' }
CosoFramework >> version: anObject [
	version := anObject
]
