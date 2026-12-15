Extension { #name : #PackageTag }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
PackageTag >> gtDefinedClassesFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Classes';
		priority: 1;
		items: [ (self classes sorted: [ :a :b | a name < b name ])
				collect: #asRingDefinition
				as: OrderedCollection ];
		column: 'Name' text: [ :aRing | aRing name ];
		column: 'Category' text: [ :aRing | aRing category ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
PackageTag >> gtSpecificSizeInMemory [
	^ self sizeInMemory 
		+ classes gtSpecificSizeInMemory
]
