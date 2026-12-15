Extension { #name : #Context }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Context >> gtSourceFor: aView [
	<gtView>
	self method ifNil: [ ^ aView empty ].
	
	^ aView explicit
		title: 'Source';
		priority: 10;
		actionButtonIcon: BrGlamorousVectorIcons browse
			tooltip: 'Browse method'
			action: [ self gtBrowse ];
		stencil: [ (GtPharoMethodContextCoder forContext: self session: nil) asExpandedOnlyElement vFitContentLimited ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Context >> gtStackFor: aView [
	<gtView>
	^ aView tree
		title: 'Stack';
		items: [ self stack ];
		priority: 15;
		children: [ :anItem | anItem isContext ifTrue: [ anItem gtVariables ] ifFalse: [ #() ] ];
		itemText: [ :anItem | 
			anItem isContext
				ifTrue: [ anItem ]
				ifFalse: [ anItem name asRopedText
						append: ' := ' asRopedText;
						foreground: BrGlamorousColors disabledButtonTextColor;
						append: anItem description ] ];
		send: [ :anItem | anItem isContext ifTrue: [ anItem ] ifFalse: [ anItem value ] ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Context >> gtVariables [
	| aCollection |
	aCollection := OrderedCollection new.

	 GtPhlowOverviewItem new
	 	name: 'self';
	 	value: self receiver;
	 	toCollection: aCollection.

	self tempNames
		do: [ :aTempName | 
			| anAssoc |
			anAssoc := GtPhlowOverviewItem new
					name: aTempName;
					secureValue: [ self tempNamed: aTempName ];
					ifExceptionValueDescription: [ :anException | 
						('Cannot read "{1}": {2}'
							format: {aTempName.
									anException}) asRopedText
							foreground: BrGlamorousColors errorBackgroundColor ];
					toCollection: aCollection ].

	^ aCollection
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Context >> gtVariablesFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Context Variables';
		priority: 20;
		items: [ self gtVariables ];
		column: 'Name' text: #name;
		column: 'Value' text: #description;
		send: #value
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Context >> gtViewLiveBlElementFor: aView [
	<gtView>
	(self receiver class includesBehavior: BlElement) ifFalse: [ ^ aView empty ].
	
	^ aView forward
		title: 'Live Element';
		priority: 40;
		object: [ self receiver ];
		view: #gtLiveFor:
]
