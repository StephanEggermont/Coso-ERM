Class {
	#name : 'CosoRatingScale',
	#superclass : 'Object',
	#category : 'COSO-ERM-Model',
	#package : 'COSO-ERM-Model'
}

{ #category : 'colors' }
CosoRatingScale class >> colorForMaturity: aMaturity [
	^ self fillColorForLevel: (#(none critical high moderate low) at: aMaturity + 1)
]

{ #category : 'colors' }
CosoRatingScale class >> colorForScore: aScore [
	^ self fillColorForLevel: (self levelForScore: aScore)
]

{ #category : 'scales' }
CosoRatingScale class >> cultureLabels [
	^ #('Risk averse' 'Risk minimal' 'Risk aware' 'Risk taking' 'Risk aggressive')
]

{ #category : 'colors' }
CosoRatingScale class >> fillColorForLevel: aLevel [
	^ (Dictionary newFrom: {
		#low -> (Color r: 0.51 g: 0.78 b: 0.52) .
		#moderate -> (Color r: 1.0 g: 0.90 b: 0.4) .
		#high -> (Color r: 1.0 g: 0.67 b: 0.25) .
		#critical -> (Color r: 0.90 g: 0.30 b: 0.28) })
			at: aLevel ifAbsent: [ Color veryLightGray ]
]

{ #category : 'scales' }
CosoRatingScale class >> impactLabels [
	^ #('Negligible' 'Minor' 'Moderate' 'Major' 'Severe')
]

{ #category : 'scales' }
CosoRatingScale class >> levelForReadiness: aPercent [
	aPercent >= 85 ifTrue: [ ^ #low ].
	aPercent >= 60 ifTrue: [ ^ #moderate ].
	aPercent >= 40 ifTrue: [ ^ #high ].
	^ #critical
]

{ #category : 'scales' }
CosoRatingScale class >> levelForScore: aScore [
	aScore <= 4 ifTrue: [ ^ #low ].
	aScore <= 9 ifTrue: [ ^ #moderate ].
	aScore <= 15 ifTrue: [ ^ #high ].
	^ #critical
]

{ #category : 'scales' }
CosoRatingScale class >> levelForStatus: aStatus [
	^ (Dictionary newFrom: {
		#green -> #low . #amber -> #moderate . #red -> #critical .
		#withinTolerance -> #low . #outsideTolerance -> #critical .
		#effective -> #low . #partial -> #moderate . #ineffective -> #critical .
		#implemented -> #low . #inProgress -> #moderate . #planned -> #moderate .
		#done -> #low . #open -> #moderate . #overdue -> #critical .
		#opportunity -> #low . #threat -> #high .
		#closed -> #low . #responding -> #moderate . #assessed -> #moderate .
		#compliant -> #low . #gap -> #critical .
		#supported -> #low . #endOfSale -> #moderate . #endOfLife -> #critical .
		#online -> #low . #maintenanceWindowOnly -> #moderate . #notPatchable -> #high .
		#documented -> #low . #undocumented -> #critical .
		#internal -> #low . #sla -> #moderate . #seconded -> #moderate .
		#noAgreement -> #critical . #undecided -> #high .
		#duplicate -> #moderate . #transfer -> #moderate . #replace -> #moderate . #retire -> #moderate .
		#current -> #low })
			at: aStatus ifAbsent: [ #none ]
]

{ #category : 'scales' }
CosoRatingScale class >> levels [
	^ #(low moderate high critical)
]

{ #category : 'scales' }
CosoRatingScale class >> likelihoodLabels [
	^ #('Rare' 'Unlikely' 'Possible' 'Likely' 'Almost certain')
]

{ #category : 'scales' }
CosoRatingScale class >> maturityLabels [
	^ #('Not implemented' 'Initial' 'Defined' 'Managed' 'Optimised')
]

{ #category : 'colors' }
CosoRatingScale class >> textColorForLevel: aLevel [
	^ (Dictionary newFrom: {
		#low -> (Color r: 0.15 g: 0.50 b: 0.20) .
		#moderate -> (Color r: 0.65 g: 0.50 b: 0.0) .
		#high -> (Color r: 0.80 g: 0.40 b: 0.0) .
		#critical -> (Color r: 0.75 g: 0.10 b: 0.10) })
			at: aLevel ifAbsent: [ Color gray ]
]
