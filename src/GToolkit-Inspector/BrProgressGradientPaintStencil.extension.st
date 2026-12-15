Extension { #name : #BrProgressGradientPaintStencil }

{ #category : #'*GToolkit-Inspector' }
BrProgressGradientPaintStencil >> gtPreviewFor: aView [
	^ (super gtPreviewFor: aView)
		actionButtonIcon: BrGlamorousVectorIcons refresh 
		action: [ :aBrButton :aTab | 
			aTab viewContentElement phlow update ]
]
