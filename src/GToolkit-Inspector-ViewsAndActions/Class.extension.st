Extension { #name : #Class }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Class >> gtAllReferencesOutsideFor: aView [
	<gtView>
	^ aView explicit
		title: 'All ref outside';
		priority: 41;
		stencil: [ | list |
			list := BrColumnedList new
				items: [ ((SystemNavigation default allReferencesTo: self binding)
						reject: [ :method | method package name == self package name ])
						sorted: [ :x :y | x name < y name ] ].
			list column
				title: 'Method';
				stencil: [ :each | BrColumnCellLabelStencil matchParent: each name ].
			list column
				title: 'Package';
				stencil: [ :each | BrColumnCellLabelStencil matchParent: each package name ].
			list ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Class >> gtClassSlotsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Class slots';
		priority: 7;
		items: [ self class allInstVarNames sorted
				collect: [ :each | each -> (self instVarNamed: each) ] ];
		column: 'Variable' text: #key;
		column: 'Value' text: #value;
		send: #value
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Class >> gtClassVariablesFor: aView [
	"protocol: *GToolkit-Inspector"

	<gtView>
	^ aView columnedList
		title: 'Class variables';
		priority: 6;
		items: [ self allClassVarNames sorted collect: [ :each | self bindingOf: each ] ];
		column: 'Variable' text: #name;
		column: 'Value' text: #value
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Class >> gtDefinitionFor: aView [

	<gtView>
	<gtClassView>
	^ aView explicit 
		title: 'Definition';
		priority: 20;
		stencil: [
			| aCoder anElement |
			aCoder := GtPharoBehaviorDefinitionSnippetCoder forBehavior: self.
			aCoder subscribeToSystem.
			anElement := aCoder asExpandedOnlyElement vFitContentLimited.
			anElement ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Class >> gtInstanceSlotsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Instance slots';
		priority: 5;
		items: [ self instanceSide allSlots sorted: [:a :b | a name < b name ] ];
		column: 'Slot' text: #name;
		column: 'Type' text: [:each | each class name ];
		column: 'Defining class' text: [:each | each definingClass name ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Class >> gtMethodsFor: aView [
	<gtView>
	^ aView explicit
		title: 'Methods';
		priority: 2;
		stencil: [ 
			| methodsCoder methodsCoderViewModel |
			methodsCoder := GtPharoStreamingMethodsCoder forBehavior: self.
			methodsCoderViewModel := GtPharoStreamingMethodsCoderViewModel new
				streamingCodersModel: methodsCoder;
				shouldExpandByDefault: false;
				shouldHaveHeaderByDefault: true.
			GtPharoStreamingMethodsCoderElement new
				streamingCodersViewModel: methodsCoderViewModel ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Class >> gtSpecificSizeInMemory [
	^ super gtSpecificSizeInMemory 
		+ ((subclasses ifNil: [ 0 ] ifNotNil: [ subclasses sizeInMemory ]))
		+ ((classPool ifNil: [ 0 ] ifNotNil: [ classPool gtSpecificSizeInMemory ]))
		+ ((sharedPools ifNil: [ 0 ] ifNotNil: [ sharedPools gtSpecificSizeInMemory ]))
]
