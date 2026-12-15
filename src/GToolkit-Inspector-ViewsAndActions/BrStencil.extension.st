Extension { #name : #BrStencil }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BrStencil class >> gtLiveFor: aView [
	<gtView>
	<gtClassView>
	self isAbstract ifTrue: [ ^ aView empty ].
	^ aView forward
		title: 'Live';
		priority: 10;
		object: [ self new ];
		view: #gtLiveFor:
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BrStencil >> gtLiveFor: aView [
	<gtView>
	self class isAbstract ifTrue: [ ^ aView empty ].
	^ aView explicit
		title: 'Live';
		priority: 0;
		stencil: [ self ];
		actionButtonIcon: BrGlamorousVectorIcons inspect action: [ :aBrButton | 
			aBrButton phlow spawnObject: self asElement ]
]
