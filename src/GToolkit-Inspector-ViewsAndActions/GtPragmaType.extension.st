Extension { #name : #GtPragmaType }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtPragmaType >> gtPragmasFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Pragmas';
		priority: 1;
		items: [ self pragmas sorted: [:a :b | a gtDisplayString < b gtDisplayString] ];
		column: 'Class' text: [:each | each methodClass name ];
		column: 'Selector' text: [:each | each method selector ]
]
