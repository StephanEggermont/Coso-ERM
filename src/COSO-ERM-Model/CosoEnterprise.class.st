Class {
	#name : 'CosoEnterprise',
	#superclass : 'CosoObject',
	#instVars : [
		'mission',
		'vision',
		'framework',
		'coreValues',
		'units',
		'people',
		'governanceBodies',
		'contextFactors',
		'cultureAssessments',
		'riskAppetite',
		'riskCategories',
		'strategies',
		'risks',
		'changes',
		'reviews',
		'improvementActions',
		'reports',
		'informationSystems',
		'implementations',
		'cyberProgramme'
	],
	#category : 'COSO-ERM-Model',
	#package : 'COSO-ERM-Model'
}

{ #category : 'building' }
CosoEnterprise >> addChange: aChange [
	^ changes add: aChange
]

{ #category : 'building' }
CosoEnterprise >> addContextFactor: aFactor [
	^ contextFactors add: aFactor
]

{ #category : 'building' }
CosoEnterprise >> addCoreValue: aValue [
	^ coreValues add: aValue
]

{ #category : 'building' }
CosoEnterprise >> addCultureAssessment: anAssessment [
	^ cultureAssessments add: anAssessment
]

{ #category : 'building' }
CosoEnterprise >> addGovernanceBody: aBody [
	^ governanceBodies add: aBody
]

{ #category : 'building' }
CosoEnterprise >> addImprovementAction: anAction [
	^ improvementActions add: anAction
]

{ #category : 'building' }
CosoEnterprise >> addInformationSystem: aSystem [
	^ informationSystems add: aSystem
]

{ #category : 'building' }
CosoEnterprise >> addPerson: aPerson [
	^ people add: aPerson
]

{ #category : 'building' }
CosoEnterprise >> addReport: aReport [
	^ reports add: aReport
]

{ #category : 'building' }
CosoEnterprise >> addReview: aReview [
	^ reviews add: aReview
]

{ #category : 'building' }
CosoEnterprise >> addRisk: aRisk [
	^ risks add: aRisk
]

{ #category : 'building' }
CosoEnterprise >> addRiskCategory: aCategory [
	^ riskCategories add: aCategory
]

{ #category : 'building' }
CosoEnterprise >> addStrategy: aStrategy [
	^ strategies add: aStrategy
]

{ #category : 'building' }
CosoEnterprise >> addUnit: aUnit under: aParentOrNil [
	aParentOrNil ifNotNil: [ aParentOrNil addChild: aUnit ].
	^ units add: aUnit
]

{ #category : 'derived' }
CosoEnterprise >> averageMaturity [
	^ implementations isEmpty
		ifTrue: [ 0 ]
		ifFalse: [ ((implementations inject: 0 into: [ :s :i | s + i maturity ]) / implementations size) asFloat ]
]

{ #category : 'lookup' }
CosoEnterprise >> categoryNamed: aString [
	^ riskCategories detect: [ :c | c name = aString ]
]

{ #category : 'accessing' }
CosoEnterprise >> changes [
	^ changes
]

{ #category : 'accessing' }
CosoEnterprise >> changes: anObject [
	changes := anObject
]

{ #category : 'as yet unclassified' }
CosoEnterprise >> codeView [
	<gtExample>
	^self packageViewIncluding: self class
]

{ #category : 'as yet unclassified' }
CosoEnterprise >> colorForClass: aClass [
	(aClass methods anySatisfy: [:m | m isAbstract]) ifTrue: [^Color blue].
	(aClass superclass = TestCase ) ifTrue: [ ^Color orange ].
	(aClass class includesSelector: #confluenceSetup)  ifTrue: [ ^Color cyan ].
	(aClass allSuperclasses includes: BlElement) ifTrue: [^Color green muchDarker].
	(aClass allSuperclasses includes: BrAptitude) ifTrue: [^Color yellow muchDarker].
	^Color black
]

{ #category : 'as yet unclassified' }
CosoEnterprise >> colorForMethod: aCompiledMethod [
	(aCompiledMethod referencedClasses anySatisfy: [:c | c isDeprecated]) ifTrue:[^Color red].
	aCompiledMethod isFromTrait ifTrue: [^Color brown].
	aCompiledMethod isAbstract ifTrue: [^Color yellow].
	aCompiledMethod isTestMethod ifTrue: [ ^Color orange ].
	(aCompiledMethod referencedClasses includes: GtMondrian) ifTrue: [ ^Color cyan ].
	aCompiledMethod isGTExampleMethod ifTrue: [ ^Color lightOrange  ].
	(aCompiledMethod hasPragmaNamed: #gtView) ifTrue: [^Color purple muchLighter].
	(self isAccessor: aCompiledMethod) ifTrue: [ ^Color blue ].
	^Color green
]

{ #category : 'accessing' }
CosoEnterprise >> contextFactors [
	^ contextFactors
]

{ #category : 'accessing' }
CosoEnterprise >> contextFactors: anObject [
	contextFactors := anObject
]

{ #category : 'derived' }
CosoEnterprise >> controls [
	^ self uniqueOf: (risks flatCollect: [ :r | r controls ])
]

{ #category : 'accessing' }
CosoEnterprise >> coreValues [
	^ coreValues
]

{ #category : 'accessing' }
CosoEnterprise >> coreValues: anObject [
	coreValues := anObject
]

{ #category : 'accessing' }
CosoEnterprise >> cultureAssessments [
	^ cultureAssessments
]

{ #category : 'accessing' }
CosoEnterprise >> cultureAssessments: anObject [
	cultureAssessments := anObject
]

{ #category : 'cyber' }
CosoEnterprise >> cyberProgramme [
	^ cyberProgramme
]

{ #category : 'cyber' }
CosoEnterprise >> cyberProgramme: aProgramme [
	cyberProgramme := aProgramme.
	aProgramme enterprise: self
]

{ #category : 'derived' }
CosoEnterprise >> events [
	^ risks flatCollect: [ :r | r events ]
]

{ #category : 'accessing' }
CosoEnterprise >> framework [
	^ framework
]

{ #category : 'accessing' }
CosoEnterprise >> framework: anObject [
	framework := anObject
]

{ #category : 'accessing' }
CosoEnterprise >> governanceBodies [
	^ governanceBodies
]

{ #category : 'accessing' }
CosoEnterprise >> governanceBodies: anObject [
	governanceBodies := anObject
]

{ #category : 'lookup' }
CosoEnterprise >> governanceBodyNamed: aString [
	^ governanceBodies detect: [ :b | b name = aString ]
]

{ #category : 'as yet unclassified' }
CosoEnterprise >> gtCodeViewFor: aView [
	<gtView>
	^aView mondrian
		title: 'Code';
		priority: 5;
		painting: [ :view | 	| tags|
			tags := PackageOrganizer default packages select: [:each | each name beginsWith: 'COSO'].
			view nodes 
				shape: [ :each | GtMondrianUMLClassElement withDefaultContainer 
					label: (each name) asString ];
				with: tags;
				forEach: [:tag | view nodes 
					shape: [ :cl | GtMondrianUMLClassElement withDefaultContainer 
						label: (cl) asString;
						labelAttributes: {BlTextForegroundAttribute paint:(self colorForClass: cl)} ];
				with: (tag classes sorted: [:a :b | a name < b name]);
					forEach: [:cla | view nodes 
						shape: [ :me | BlElement new 
							background: (self colorForMethod: me);
							border: (me isClassSide ifFalse: [ 
								(BlBorder paint: Color gray)] 
							ifTrue: [ 
								(BlBorder paint: Color red)]);
							size: (5 max: 2* me linesOfCode) @ (5 max: 2* me numLiterals);
							yourself  ];
					with: ((cla methods, cla class methods) sorted: [ :a :b | a selector < b selector ])].
			"view layout rectanglePack " 
			view edges connectFrom: #superclass.] in: #default.
	view layout rectanglePack.]
	
]

{ #category : 'views - governance and culture' }
CosoEnterprise >> gtContextFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Business context';
		priority: 15;
		items: [ contextFactors ];
		column: 'Dimension' text: [ :c | self formatValue: c dimension ] width: 120;
		column: 'Factor' text: [ :c | c name ] width: 260;
		column: 'Outlook' text: [ :c | c statusText ] width: 100;
		column: 'Implications' text: [ :c | self formatValue: c implications ]
]

{ #category : 'views - governance and culture' }
CosoEnterprise >> gtCultureFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Culture';
		priority: 14;
		items: [ cultureAssessments ];
		column: 'Assessment' text: [ :c | c name ] width: 220;
		column: 'Date' text: [ :c | self formatValue: c assessedOn ] width: 130;
		column: 'Current' text: [ :c | c currentLabel ] width: 130;
		column: 'Desired' text: [ :c | c desiredLabel ] width: 130;
		column: 'Gap' text: [ :c | c statusText ] width: 100
]

{ #category : 'views - cyber' }
CosoEnterprise >> gtCyberPostureFor: aView [
	<gtView>
	^ aView forward
		title: 'Cyber compliance';
		priority: 18;
		object: [ self safeProgramme ];
		view: #gtPostureFor:
]

{ #category : 'views - cyber' }
CosoEnterprise >> gtCyberZonesFor: aView [
	<gtView>
	^ aView forward
		title: 'Cyber zones';
		priority: 19;
		object: [ self safeProgramme ];
		view: #gtPurdueFor:
]

{ #category : 'views - performance' }
CosoEnterprise >> gtEventsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Events';
		priority: 10;
		items: [ self events ];
		column: 'Date' text: [ :e | self formatValue: e occurredOn ] width: 130;
		column: 'Risk' text: [ :e | e risk id ] width: 60;
		column: 'Kind' text: [ :e | self formatValue: e kind ] width: 90;
		column: 'Event' text: [ :e | e name ]
]

{ #category : 'views - governance and culture' }
CosoEnterprise >> gtGovernanceFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Governance';
		priority: 13;
		items: [ governanceBodies ];
		column: 'Body' text: [ :b | b name ] width: 220;
		column: 'Kind' text: [ :b | self formatValue: b kind ] width: 110;
		column: 'Meets' text: [ :b | self formatValue: b meetingFrequency ] width: 110;
		column: 'Members' text: [ :b | b members size printString ] width: 80
]

{ #category : 'views - strategy and risk' }
CosoEnterprise >> gtHeatMapFor: aView [
	<gtView>
	^ aView explicit
		title: 'Heat map';
		priority: 4;
		stencil: [ CosoUi heatMapsFor: risks ]
]

{ #category : 'views - performance' }
CosoEnterprise >> gtIndicatorsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'KRIs';
		priority: 9;
		items: [ self indicators ];
		column: 'Indicator' text: [ :k | k name ];
		column: 'Risk' text: [ :k | k risk id ] width: 60;
		column: 'Latest' text: [ :k | self formatValue: k latestMeasure ] width: 70;
		column: 'Warning' text: [ :k | self formatValue: k warningThreshold ] width: 70;
		column: 'Critical' text: [ :k | self formatValue: k criticalThreshold ] width: 70;
		column: 'Status' text: [ :k | k statusText ] width: 90
]

{ #category : 'views - strategy and risk' }
CosoEnterprise >> gtMapFor: aView [
	<gtView>
	^ aView mondrian
		title: 'Map';
		priority: 6;
		painting: [ :m |
			m nodes
				stencil: [ :each | CosoUi mapNodeFor: each ];
				with: self mapItems.
			m edges
				fromRightCenter;
				toLeftCenter;
				connect: self mapItems from: #yourself toAll: #cosoChildren.
			m layout horizontalTree ]
]

{ #category : 'views - performance' }
CosoEnterprise >> gtObjectivesFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Objectives';
		priority: 7;
		items: [ self objectives ];
		column: 'Objective' text: [ :o | o name ];
		column: 'Strategy' text: [ :o | self formatValue: o strategy ] width: 200;
		column: 'Target' text: [ :o | self formatValue: o target ] width: 70;
		column: 'Tolerance' text: [ :o | o toleranceText ] width: 100;
		column: 'Actual' text: [ :o | self formatValue: o actual ] width: 70;
		column: 'Status' text: [ :o | o statusText ] width: 130;
		column: 'Top residual' text: [ :o | o highestResidualScore printString ] width: 100
]

{ #category : 'views - governance and culture' }
CosoEnterprise >> gtOrganisationFor: aView [
	<gtView>
	^ aView columnedTree
		title: 'Organisation';
		priority: 12;
		items: [ self rootUnits ];
		children: [ :each | each children ];
		column: 'Unit' text: [ :each | each name ];
		column: 'Level' text: [ :each | self formatValue: each level ] width: 130;
		column: 'Head' text: [ :each | self formatValue: each head ] width: 220;
		expandAll
]

{ #category : 'views - strategy and risk' }
CosoEnterprise >> gtPortfolioFor: aView [
	<gtView>
	^ aView forward
		title: 'Portfolio';
		priority: 5;
		object: [ self portfolioView ];
		view: #gtDashboardFor:
]

{ #category : 'views - governance and culture' }
CosoEnterprise >> gtPrinciplesFor: aView [
	<gtView>
	^ aView explicit
		title: 'ERM principles';
		priority: 11;
		stencil: [ CosoUi principleBoardFor: framework implementation: [ :p | self implementationFor: p ] ]
]

{ #category : 'views - review and reporting' }
CosoEnterprise >> gtReportingFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Information and reporting';
		priority: 17;
		items: [ reports , informationSystems ];
		column: 'Kind' text: [ :e | e kindLabel ] width: 150;
		column: 'Item' text: [ :e | e name ] width: 300;
		column: 'Detail' text: [ :e | e cosoDetail ]
]

{ #category : 'views - performance' }
CosoEnterprise >> gtResponsesFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Responses';
		priority: 8;
		items: [ self responses ];
		column: 'Type' text: [ :r | self formatValue: r type ] width: 70;
		column: 'Response' text: [ :r | r name ];
		column: 'Risk' text: [ :r | r risk id ] width: 60;
		column: 'Status' text: [ :r | r statusText ] width: 110;
		column: 'Owner' text: [ :r | self formatValue: r owner ] width: 200;
		column: 'Controls' text: [ :r | r controls size printString ] width: 70
]

{ #category : 'views - review and reporting' }
CosoEnterprise >> gtReviewFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Review and revision';
		priority: 16;
		items: [ changes , reviews , improvementActions ];
		column: 'Kind' text: [ :e | e kindLabel ] width: 160;
		column: 'Item' text: [ :e | e name ];
		column: 'Date' text: [ :e | self formatValue: e cosoDate ] width: 130;
		column: 'Status' text: [ :e | e statusText ] width: 110
]

{ #category : 'views - strategy and risk' }
CosoEnterprise >> gtRiskRegisterFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Risk register';
		priority: 3;
		items: [ self prioritizedRisks ];
		column: 'ID' text: [ :r | r id ] width: 55;
		column: 'Risk' text: [ :r | r name ];
		column: 'Category' text: [ :r | r category ifNil: [ '-' ] ifNotNil: [ :c | c name ] ] width: 100;
		column: 'Owner' text: [ :r | r owner ifNil: [ '-' ] ifNotNil: [ :o | o role ] ] width: 70;
		column: 'Inherent' text: [ :r | r inherentText ] width: 110;
		column: 'Residual' text: [ :r | r residualText ] width: 110;
		column: 'Responses' text: [ :r | r responseSummary ] width: 150;
		column: 'Status' text: [ :r | self formatValue: r status ] width: 100
]

{ #category : 'views - strategy and risk' }
CosoEnterprise >> gtStrategyFor: aView [
	<gtView>
	^ aView columnedTree
		title: 'Strategy to risk';
		priority: 2;
		items: [ strategies ];
		children: [ :each | each cosoChildren ];
		column: 'Name' text: [ :each | each displayName ];
		column: 'Kind' text: [ :each | each kindLabel ] width: 150;
		column: 'Status' text: [ :each | each statusText ] width: 170;
		expandUpTo: 1
]

{ #category : 'building' }
CosoEnterprise >> implementPrinciple: aPrinciple maturity: aNumber owner: aPerson evidence: aCollection [
	^ implementations add: (CosoPrincipleImplementation new
		principle: aPrinciple;
		name: aPrinciple name;
		maturity: aNumber;
		owner: aPerson;
		evidence: aCollection asOrderedCollection;
		assessedOn: Date today;
		yourself)
]

{ #category : 'derived' }
CosoEnterprise >> implementationFor: aPrinciple [
	^ implementations detect: [ :i | i principle = aPrinciple ] ifNone: [ nil ]
]

{ #category : 'accessing' }
CosoEnterprise >> implementations [
	^ implementations
]

{ #category : 'accessing' }
CosoEnterprise >> implementations: anObject [
	implementations := anObject
]

{ #category : 'accessing' }
CosoEnterprise >> improvementActions [
	^ improvementActions
]

{ #category : 'accessing' }
CosoEnterprise >> improvementActions: anObject [
	improvementActions := anObject
]

{ #category : 'derived' }
CosoEnterprise >> indicators [
	^ risks flatCollect: [ :r | r indicators ]
]

{ #category : 'accessing' }
CosoEnterprise >> informationSystems [
	^ informationSystems
]

{ #category : 'accessing' }
CosoEnterprise >> informationSystems: anObject [
	informationSystems := anObject
]

{ #category : 'initialization' }
CosoEnterprise >> initialize [
	super initialize.
	framework := CosoFramework default.
	riskAppetite := CosoRiskAppetite new.
	coreValues := OrderedCollection new.
	units := OrderedCollection new.
	people := OrderedCollection new.
	governanceBodies := OrderedCollection new.
	contextFactors := OrderedCollection new.
	cultureAssessments := OrderedCollection new.
	riskCategories := OrderedCollection new.
	strategies := OrderedCollection new.
	risks := OrderedCollection new.
	changes := OrderedCollection new.
	reviews := OrderedCollection new.
	improvementActions := OrderedCollection new.
	reports := OrderedCollection new.
	informationSystems := OrderedCollection new.
	implementations := OrderedCollection new
]

{ #category : 'as yet unclassified' }
CosoEnterprise >> isAccessor: aCompiledMethod [
	^(self isSimpleGetter: aCompiledMethod) or: [self isSimpleSetter: aCompiledMethod]
]

{ #category : 'as yet unclassified' }
CosoEnterprise >> isSimpleGetter: aMethod [ 
	"Only a method directly returning an instance variable"
	^  (aMethod ast statements size = 1) and: 
		[ aMethod ast statements first isReturn  and: 
		[ aMethod ast statements first value isVariable] ]

]

{ #category : 'as yet unclassified' }
CosoEnterprise >> isSimpleSetter: aMethod [ 
	"Only a method directly returning an instance variable"
	^  (aMethod ast statements size = 1) and: 
		[ aMethod ast statements first isAssignment  and: 
		[ aMethod ast statements first variable isVariable] ]
]

{ #category : 'polymorphic protocol' }
CosoEnterprise >> mapColor [
	^ Color white
]

{ #category : 'derived' }
CosoEnterprise >> mapItems [
	^ self uniqueOf: strategies , self objectives , risks , self responses
]

{ #category : 'accessing' }
CosoEnterprise >> mission [
	^ mission
]

{ #category : 'accessing' }
CosoEnterprise >> mission: anObject [
	mission := anObject
]

{ #category : 'lookup' }
CosoEnterprise >> objectiveMatching: aString [
	^ self objectives detect: [ :o | o name includesSubstring: aString ]
]

{ #category : 'derived' }
CosoEnterprise >> objectives [
	^ strategies flatCollect: [ :s | s objectives ]
]

{ #category : 'polymorphic protocol' }
CosoEnterprise >> overviewPairs [
	^ super overviewPairs , {
		'Mission' -> mission . 'Vision' -> vision . 'Framework' -> framework .
		'Core values' -> coreValues . 'Organization' -> self rootUnits .
		'Governance bodies' -> governanceBodies . 'Strategies' -> strategies .
		'Objectives' -> self objectives . 'Risks' -> risks . 'Risk appetite' -> riskAppetite .
		'Responses' -> self responses . 'Controls' -> self controls . 'Key risk indicators' -> self indicators .
		'Average principle maturity (0-4)' -> self averageMaturity }
]

{ #category : 'as yet unclassified' }
CosoEnterprise >> packageViewIncluding: aClass [
	| view tags|
	view := GtMondrian new.
	tags := (self packageOrganizer packageFor: self) classTags 
		removeAllSuchThat: [ :e | e name = 'Manifest'].
	view nodes 
		shape: [ :each | GtMondrianUMLClassElement withDefaultContainer 
			label: (each name) asString ];
		with: tags;
		forEach: [:tag | view nodes 
			shape: [ :cl | GtMondrianUMLClassElement withDefaultContainer 
				label: (cl) asString;
				labelAttributes: {BlTextForegroundAttribute paint:(self colorForClass: cl)} ];
			with: (tag classes sorted: [:a :b | a name < b name]);
				forEach: [:cla | view nodes 
					shape: [ :me | BlElement new 
						background: (self colorForMethod: me);
						border: (me isClassSide ifFalse: [ 
							(BlBorder paint: Color gray)] 
						ifTrue: [ 
							(BlBorder paint: Color red)]);
						size: (5 max: 2* me linesOfCode) @ (5 max: 2* me numLiterals);
						yourself  ];
					with: ((cla methods, cla class methods) sorted: [ :a :b | a selector < b selector ]).
			"view layout rectanglePack " ].
			view edges connectFrom: #superclass.] in: #default.
	view layout rectanglePack.
	^ view
]

{ #category : 'accessing' }
CosoEnterprise >> people [
	^ people
]

{ #category : 'accessing' }
CosoEnterprise >> people: anObject [
	people := anObject
]

{ #category : 'lookup' }
CosoEnterprise >> personNamed: aString [
	^ people detect: [ :p | p name = aString ]
]

{ #category : 'lookup' }
CosoEnterprise >> personWithRole: aString [
	^ people detect: [ :p | p role = aString ]
]

{ #category : 'derived' }
CosoEnterprise >> portfolioView [
	^ CosoPortfolioView new enterprise: self; yourself
]

{ #category : 'derived' }
CosoEnterprise >> prioritizedRisks [
	^ risks asSortedCollection: [ :a :b | a residualScore >= b residualScore ]
]

{ #category : 'accessing' }
CosoEnterprise >> reports [
	^ reports
]

{ #category : 'accessing' }
CosoEnterprise >> reports: anObject [
	reports := anObject
]

{ #category : 'derived' }
CosoEnterprise >> responses [
	^ risks flatCollect: [ :r | r responses ]
]

{ #category : 'accessing' }
CosoEnterprise >> reviews [
	^ reviews
]

{ #category : 'accessing' }
CosoEnterprise >> reviews: anObject [
	reviews := anObject
]

{ #category : 'accessing' }
CosoEnterprise >> riskAppetite [
	^ riskAppetite
]

{ #category : 'accessing' }
CosoEnterprise >> riskAppetite: anObject [
	riskAppetite := anObject
]

{ #category : 'accessing' }
CosoEnterprise >> riskCategories [
	^ riskCategories
]

{ #category : 'accessing' }
CosoEnterprise >> riskCategories: anObject [
	riskCategories := anObject
]

{ #category : 'lookup' }
CosoEnterprise >> riskWithId: aString [
	^ risks detect: [ :r | r id = aString ]
]

{ #category : 'accessing' }
CosoEnterprise >> risks [
	^ risks
]

{ #category : 'accessing' }
CosoEnterprise >> risks: anObject [
	risks := anObject
]

{ #category : 'derived' }
CosoEnterprise >> rootUnits [
	^ units select: [ :u | u parent isNil ]
]

{ #category : 'cyber' }
CosoEnterprise >> safeProgramme [
	^ cyberProgramme ifNil: [ CosoCyberProgramme new enterprise: self; yourself ]
]

{ #category : 'accessing' }
CosoEnterprise >> strategies [
	^ strategies
]

{ #category : 'accessing' }
CosoEnterprise >> strategies: anObject [
	strategies := anObject
]

{ #category : 'lookup' }
CosoEnterprise >> unitNamed: aString [
	^ units detect: [ :u | u name = aString ]
]

{ #category : 'accessing' }
CosoEnterprise >> units [
	^ units
]

{ #category : 'accessing' }
CosoEnterprise >> units: anObject [
	units := anObject
]

{ #category : 'accessing' }
CosoEnterprise >> vision [
	^ vision
]

{ #category : 'accessing' }
CosoEnterprise >> vision: anObject [
	vision := anObject
]
