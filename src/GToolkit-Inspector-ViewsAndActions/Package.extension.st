Extension { #name : #Package }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Package >> gtDefinedClassesFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Classes';
		priority: 1;
		items: [ (self classes sorted: [ :a :b | a name < b name ]) ];
		column: 'Name' text: [ :aRing | aRing name ];
		column: 'Category' text: [ :aRing | aRing category ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Package >> gtTagsFor: aView [
	<gtView>
	self tags ifEmpty: [ ^ aView empty ].
	^ aView list
		title: 'Tags';
		priority: 2;
		items: [ self tags asOrderedCollection
				sorted: [ :a :b | a name < b name ] ];
		itemText: [ :aTag | aTag name ]
]
