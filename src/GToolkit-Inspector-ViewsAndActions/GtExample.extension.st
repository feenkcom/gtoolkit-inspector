Extension { #name : #GtExample }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtExample >> gtActionDebugFor: anAction [
	<gtAction>
	|  button |
	^ anAction explicit stencil: [
		button := BrButton new.
		button
			aptitude: BrGlamorousButtonWithIconAptitude;
			action:  [ [ self debug ] fork ];
			icon: BrGlamorousVectorIcons spawn asElement;
			label: 'Debug example' translated.
	]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtExample >> gtActionSpawnReturnValueFor: anAction [
	<gtAction>
	|  button |
	^ anAction explicit stencil: [
		button := BrButton new.
		button
			aptitude: BrGlamorousButtonWithIconAptitude;
			action:  [
				button phlow spawnObject: (self runThenDo: [ :r | r returnValue ] onErrorDo: [ :r | r ]) ];
			icon: BrGlamorousVectorIcons playinspect;
			label: 'Evaluate and inspect return-value' translated.
	]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtExample >> gtAfterFor: aView [
	<gtView>
	self hasAfter ifFalse: [ ^ aView empty ].
	^ ({ self after } gtItemsFor: aView)
			title: 'After'
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtExample >> gtDependenciesFor: aView [
	<gtView>
	^ self directDependencies 
		ifEmpty: [ aView empty ] 
		ifNotEmpty: [ :aCollection | 
			(aCollection asOrderedCollection gtItemsFor: aView)
				title: 'Dependencies' ]
	
	
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtExample >> gtProblemsFor: aView [
	<gtView>
	self hasProblems ifFalse: [ ^ aView empty ].
	^ (self problems gtItemsFor: aView)
			title: 'Problems'
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtExample >> gtSubjectsFor: aView [
	<gtView>
	self hasSubjects ifFalse: [ ^ aView empty ].
	^ (self subjects gtItemsFor: aView)
		title: 'Subjects'
]
