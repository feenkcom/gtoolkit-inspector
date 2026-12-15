Extension { #name : #ZnMultiPartFormDataEntity }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnMultiPartFormDataEntity >> gtViewMimePartsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Mime parts';
		items: [ self parts ];
		column: 'Name' text: [ :aMinePart | aMinePart fieldName ];
		column: 'Entity' text: [ :aMinePart | aMinePart entity ]
]
