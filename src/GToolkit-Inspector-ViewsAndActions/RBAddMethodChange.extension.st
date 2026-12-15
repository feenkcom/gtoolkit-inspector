Extension { #name : #RBAddMethodChange }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
RBAddMethodChange >> gtChangesFor: aView [
	<gtView>
	^ aView explicit
		title: 'Diff';
		priority: 10;
		stencil: [ self gtDiffChange asElement ]
]
