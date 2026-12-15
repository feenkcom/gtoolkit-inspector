Extension { #name : #GtExampleGroup }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtExampleGroup >> gtDependenciesFor: aView [
	<gtView>
	^ aView mondrian
		title: 'Dependencies';
		priority: 90;
		painting: [ :mondrian | self paintMapWith: mondrian ];
		actionUpdateButtonTooltip: 'Update examples map'
]
