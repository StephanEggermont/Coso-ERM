Class {
	#name : 'BaselineOfCosoERM',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfCosoERM',
	#package : 'BaselineOfCosoERM'
}

{ #category : 'loading' }
BaselineOfCosoERM class >> loadLepiter [
	IceRepository registry  
		detect: [ :aRepository |
			aRepository name = 'Coso-ERM' ]
		ifFound: [ :aRepository | 
			| defaultDatabase currentProperties |
			defaultDatabase := LeDatabasesRegistry defaultLogicalDatabase.
			currentProperties := defaultDatabase properties.
			currentProperties addRegisteredDirectory: aRepository repositoryDirectory / 'lepiter'.
			defaultDatabase reload ]
		ifNone: [
			self inform: 'Repository not found.' ]
]

{ #category : 'baseline' }
BaselineOfCosoERM >> baseline: spec [
	<baseline>
		^ spec for: #common do: [
			spec package: 'COSO-ERM-Model'.
			spec package: 'COSO-ERM-Framework'.
			spec package: 'COSO-ERM-Governance'.
			spec package: 'COSO-ERM-Performance'.
			spec package: 'COSO-ERM-Reporting'.
			spec package: 'COSO-ERM-Review'.
			spec package: 'COSO-ERM-Strategy'.
			spec package: 'COSO-ERM-ARchitecture'.
			spec package: 'COSO-ERM-Compliance'.
			spec package: 'COSO-ERM-Views'.
			spec package: 'COSO-ERM-Examples'.
		]
]
