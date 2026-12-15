Extension { #name : #BlThemeableColor }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlThemeableColor >> gtColorComputationFor: aView [
	<gtView>
	^ aView forward
		title: 'Source';
		priority: 5;
		object: [ colorComputation ];
		view: #gtSourceCodeFor:
]
