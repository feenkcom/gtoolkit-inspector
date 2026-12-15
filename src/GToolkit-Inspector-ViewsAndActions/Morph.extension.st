Extension { #name : #Morph }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Morph >> gtMorphFor: aView [
	<gtView>
	^ aView explicit
		title: 'Morph';
		priority: 4;
		stencil: [ self imageForm asElement asPannableElement ]
]
