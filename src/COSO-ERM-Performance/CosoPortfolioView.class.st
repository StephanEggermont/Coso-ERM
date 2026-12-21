Class {
	#name : 'CosoPortfolioView',
	#superclass : 'CosoObject',
	#instVars : [
		'enterprise'
	],
	#category : 'COSO-ERM-Performance',
	#package : 'COSO-ERM-Performance'
}

{ #category : 'accessing' }
CosoPortfolioView >> enterprise [
	^ enterprise
]

{ #category : 'accessing' }
CosoPortfolioView >> enterprise: anObject [
	enterprise := anObject
]

{ #category : 'model' }
CosoPortfolioView >> exposures [
	^ enterprise riskCategories collect: [ :category |
		CosoCategoryExposure new
			category: category;
			name: category name;
			risks: (enterprise risks select: [ :r | r category = category ]);
			appetite: (enterprise riskAppetite appetiteFor: category);
			yourself ]
]

{ #category : 'views' }
CosoPortfolioView >> gtDashboardFor: aView [
	<gtView>
	^ aView explicit
		title: 'Dashboard';
		priority: 2;
		stencil: [ CosoUi dashboardFor: self ]
]

{ #category : 'views' }
CosoPortfolioView >> gtExposureFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Exposure vs appetite';
		priority: 3;
		items: [ self exposures ];
		column: 'Category' text: [ :e | e category displayName ] width: 140;
		column: 'Risks' text: [ :e | e risks size printString ] width: 60;
		column: 'Max residual' text: [ :e | e maxResidual printString ] width: 100;
		column: 'Appetite' text: [ :e | e appetite ifNil: [ '-' ] ifNotNil: [ :a | a statusText ] ] width: 100;
		column: 'Position' text: [ :e | e statusText ] width: 160
]

{ #category : 'views' }
CosoPortfolioView >> gtOutsideAppetiteFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Outside appetite';
		priority: 4;
		items: [ self risksOutsideAppetite ];
		column: 'ID' text: [ :r | r id ] width: 60;
		column: 'Risk' text: [ :r | r name ];
		column: 'Category' text: [ :r | r category displayName ] width: 120;
		column: 'Residual' text: [ :r | r residualText ] width: 120
]

{ #category : 'model' }
CosoPortfolioView >> initialize [
	super initialize.
	name := 'Portfolio view'
]

{ #category : 'model' }
CosoPortfolioView >> overviewPairs [
	^ {
		'Enterprise' -> enterprise .
		'Risks' -> enterprise risks .
		'Aggregate inherent score' -> self totalInherent .
		'Aggregate residual score' -> self totalResidual .
		'Reduction achieved by responses' -> (self totalInherent - self totalResidual) .
		'Risks outside appetite' -> self risksOutsideAppetite .
		'Highest residual risk' -> self topRisks first }
]

{ #category : 'model' }
CosoPortfolioView >> risks [
	^ enterprise risks
]

{ #category : 'model' }
CosoPortfolioView >> risksOutsideAppetite [
	^ enterprise risks reject: [ :r | r isWithinAppetite: enterprise riskAppetite ]
]

{ #category : 'model' }
CosoPortfolioView >> topRisks [
	^ enterprise prioritizedRisks
]

{ #category : 'model' }
CosoPortfolioView >> totalInherent [
	^ enterprise risks inject: 0 into: [ :s :r | s + r inherentScore ]
]

{ #category : 'model' }
CosoPortfolioView >> totalResidual [
	^ enterprise risks inject: 0 into: [ :s :r | s + r residualScore ]
]
