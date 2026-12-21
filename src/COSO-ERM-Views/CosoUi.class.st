Class {
	#name : 'CosoUi',
	#superclass : 'Object',
	#category : 'COSO-ERM-Views',
	#package : 'COSO-ERM-Views'
}

{ #category : 'building blocks' }
CosoUi class >> barRowLabel: aString fraction: aFraction color: aColor caption: aCaption target: anObject [
	| row bar title |
	bar := BlElement new
		size: (((aFraction asFloat * 260) max: 3) @ 14);
		background: aColor;
		geometry: (BlRoundedRectangleGeometry cornerRadius: 3);
		margin: (BlInsets all: 6);
		yourself.
	title := self label: aString.
	title width: 400.
	row := BlElement new
		layout: BlLinearLayout horizontal alignCenterLeft;
		constraintsDo: [ :c | c horizontal fitContent. c vertical fitContent ];
		yourself.
	row addChild: title.
	row addChild: bar.
	row addChild: (self label: aCaption).
	^ self makeClickable: row target: anObject
]

{ #category : 'composite visuals' }
CosoUi class >> dashboardFor: aPortfolio [
	| root |
	root := self verticalContainer.
	root addChild: (self heading: 'Highest residual score by category').
	aPortfolio exposures do: [ :e |
		root addChild: (self
			barRowLabel: e category displayName
			fraction: e maxResidual / 25
			color: (CosoRatingScale colorForScore: e maxResidual)
			caption: e caption
			target: e) ].
	root addChild: (self heading: 'Risk heat maps (click a cell to inspect its risks)').
	root addChild: (self heatMapsFor: aPortfolio risks).
	^ root asScrollableElement
]

{ #category : 'formatting' }
CosoUi class >> format: anObject [
	anObject isNil ifTrue: [ ^ '-' ].
	anObject == true ifTrue: [ ^ 'Yes' ].
	anObject == false ifTrue: [ ^ 'No' ].
	anObject isSymbol ifTrue: [ ^ self wordsFrom: anObject ].
	anObject isString ifTrue: [ ^ anObject ].
	anObject isCollection ifTrue: [ ^ anObject size printString, ' item(s)' ].
	^ anObject gtDisplayString
]

{ #category : 'building blocks' }
CosoUi class >> heading: aString [
	| text |
	text := aString asRopedText.
	text bold.
	text fontSize: 16.
	^ (self label: text)
		margin: (BlInsets all: 6);
		yourself
]

{ #category : 'composite visuals' }
CosoUi class >> heatCellFor: aRisks score: aScore [
	| cell label |
	cell := BlElement new
		size: 88 @ 50;
		background: (CosoRatingScale colorForScore: aScore);
		geometry: (BlRoundedRectangleGeometry cornerRadius: 4);
		layout: BlFrameLayout new;
		yourself.
	label := self label: (((' ' join: (aRisks collect: #id)) asRopedText) bold; yourself).
	label constraintsDo: [ :c |
		c frame horizontal alignCenter.
		c frame vertical alignCenter ].
	cell addChild: label.
	aRisks ifNotEmpty: [ self makeClickable: cell target: aRisks ].
	^ cell
]

{ #category : 'composite visuals' }
CosoUi class >> heatMapFor: aRisks kind: aKind title: aTitle [
	| grid wrapper |
	grid := BlElement new
		layout: (BlGridLayout new columnCount: 6; cellSpacing: 3; yourself);
		constraintsDo: [ :c | c horizontal fitContent. c vertical fitContent ];
		yourself.
	5 to: 1 by: -1 do: [ :impact |
		grid addChild: (self label: impact printString, ' ', (CosoRatingScale impactLabels at: impact)).
		1 to: 5 do: [ :likelihood |
			grid addChild: (self
				heatCellFor: (aRisks select: [ :r |
					(r assessmentOfKind: aKind)
						ifNil: [ false ]
						ifNotNil: [ :a | a likelihood = likelihood and: [ a impact = impact ] ] ])
				score: likelihood * impact) ] ].
	grid addChild: (self label: '').
	1 to: 5 do: [ :likelihood |
		grid addChild: (self label: likelihood printString, ' ', (CosoRatingScale likelihoodLabels at: likelihood)) ].
	wrapper := self verticalContainer.
	wrapper addChild: (self heading: aTitle).
	wrapper addChild: grid.
	^ wrapper
]

{ #category : 'composite visuals' }
CosoUi class >> heatMapsFor: aRisks [
	| row |
	row := self horizontalContainer.
	row addChild: (self heatMapFor: aRisks kind: #inherent title: 'Inherent risk (before responses)').
	row addChild: (self heatMapFor: aRisks kind: #residual title: 'Residual risk (after responses)').
	^ row asScrollableElement
]

{ #category : 'building blocks' }
CosoUi class >> horizontalContainer [
	^ BlElement new
		layout: BlLinearLayout horizontal;
		constraintsDo: [ :c | c horizontal fitContent. c vertical fitContent ];
		yourself
]

{ #category : 'building blocks' }
CosoUi class >> label: aTextOrString [
	^ BrLabel new
		aptitude: BrGlamorousLabelAptitude new;
		text: aTextOrString;
		yourself
]

{ #category : 'building blocks' }
CosoUi class >> makeClickable: anElement target: anObject [
	anObject ifNotNil: [
		anElement when: BlClickEvent do: [ :anEvent |
			anEvent currentTarget phlow spawnObject: anObject ] ].
	^ anElement
]

{ #category : 'composite visuals' }
CosoUi class >> mapNodeFor: anObject [
	| node |
	node := BrLabel new
		aptitude: BrGlamorousLabelAptitude new;
		text: anObject displayName;
		padding: (BlInsets all: 6);
		background: anObject mapColor;
		geometry: (BlRoundedRectangleGeometry cornerRadius: 4);
		yourself.
	^ self makeClickable: node target: anObject
]

{ #category : 'composite visuals' }
CosoUi class >> principleBoardFor: aFramework implementation: aBlock [
	| board |
	board := self verticalContainer.
	aFramework components do: [ :component |
		board addChild: (self heading: component displayName).
		component principles do: [ :principle |
			| impl maturity |
			impl := aBlock value: principle.
			maturity := impl ifNotNil: [ :i | i maturity ].
			board addChild: (self
				barRowLabel: principle number printString, '. ', principle name
				fraction: (maturity ifNil: [ 0 ] ifNotNil: [ :m | m / 4 ])
				color: (maturity ifNil: [ Color veryLightGray ] ifNotNil: [ :m | CosoRatingScale colorForMaturity: m ])
				caption: (maturity
					ifNil: [ 'not assessed' ]
					ifNotNil: [ :m | m printString, ' - ', (CosoRatingScale maturityLabels at: m + 1) ])
				target: (impl ifNil: [ principle ])) ] ].
	^ board asScrollableElement
]

{ #category : 'composite visuals' }
CosoUi class >> spectrumFor: anAssessment [
	| wrapper row |
	wrapper := self verticalContainer.
	wrapper addChild: (self heading: 'Risk culture spectrum').
	row := self horizontalContainer.
	CosoRatingScale cultureLabels doWithIndex: [ :text :index |
		| cell caption |
		cell := BlElement new
			size: 150 @ 56;
			margin: (BlInsets all: 4);
			layout: BlFrameLayout new;
			geometry: (BlRoundedRectangleGeometry cornerRadius: 6);
			background: (index = anAssessment currentPosition
				ifTrue: [ Color r: 0.98 g: 0.72 b: 0.30 ]
				ifFalse: [ Color veryLightGray ]);
			yourself.
		index = anAssessment desiredPosition ifTrue: [
			cell border: (BlBorder paint: (Color r: 0.15 g: 0.50 b: 0.20) width: 3) ].
		caption := self label: text.
		caption constraintsDo: [ :c |
			c frame horizontal alignCenter.
			c frame vertical alignCenter ].
		cell addChild: caption.
		row addChild: cell ].
	wrapper addChild: row.
	wrapper addChild: (self label: 'Orange fill = current position. Green outline = desired position.').
	^ wrapper
]

{ #category : 'formatting' }
CosoUi class >> statusText: aStatus [
	^ self
		styledText: (self format: aStatus)
		level: (CosoRatingScale levelForStatus: aStatus)
]

{ #category : 'formatting' }
CosoUi class >> styledText: aString level: aLevel [
	| text |
	text := aString asRopedText.
	text bold.
	text foreground: (CosoRatingScale textColorForLevel: aLevel).
	^ text
]

{ #category : 'composite visuals' }
CosoUi class >> trendFor: aKri [
	| root maxValue |
	root := self verticalContainer.
	root addChild: (self heading: aKri name).
	root addChild: (self label: 'Warning at ', aKri warningThreshold printString, ', critical at ', aKri criticalThreshold printString, ' (', (self format: aKri direction), ')').
	maxValue := (aKri readings inject: aKri criticalThreshold into: [ :m :r | m max: r measure ]) * 1.15.
	aKri readings do: [ :reading |
		root addChild: (self
			barRowLabel: reading date printString
			fraction: reading measure / maxValue
			color: (CosoRatingScale fillColorForLevel: (CosoRatingScale levelForStatus: (aKri statusFor: reading measure)))
			caption: reading measure printString, ' ', (aKri unitOfMeasure ifNil: [ '' ])
			target: reading) ].
	^ root asScrollableElement
]

{ #category : 'building blocks' }
CosoUi class >> verticalContainer [
	^ BlElement new
		layout: BlLinearLayout vertical;
		padding: (BlInsets all: 12);
		constraintsDo: [ :c | c horizontal fitContent. c vertical fitContent ];
		yourself
]

{ #category : 'formatting' }
CosoUi class >> wordsFrom: aSymbol [
	^ String streamContents: [ :s |
		aSymbol doWithIndex: [ :c :i |
			i = 1
				ifTrue: [ s nextPut: c asUppercase ]
				ifFalse: [
					c isUppercase
						ifTrue: [ s space. s nextPut: c asLowercase ]
						ifFalse: [ s nextPut: c ] ] ] ]
]
