Extension { #name : #RBRemoveMethodChange }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
RBRemoveMethodChange >> gtChangesFor: aView [
	<gtView>
	^ aView explicit
		title: 'Diff';
		priority: 10;
		stencil: [ self gtDiffChange asElement ]
]
