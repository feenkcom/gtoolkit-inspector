Extension { #name : #BlDirectEventDispatcher }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlDirectEventDispatcher >> gtFiltersFor: aView [
	<gtView>

	filters
		ifNil: [ ^ aView empty ].

	^ (filters gtHandlersFor: aView)
			title: 'Filters'
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlDirectEventDispatcher >> gtHandlersFor: aView [
	<gtView>
	
	handlers
		ifNil: [ ^ aView empty ].
	
	^ (handlers gtHandlersFor: aView)
			title: 'Handlers'
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlDirectEventDispatcher >> gtOwnerElementFor: aView [
	<gtView>
	self owner ifNil: [ ^ aView empty ].
	(self owner respondsTo: #gtPreviewFor:) ifFalse: [ ^ aView empty ].
	^ aView forward 
		title: 'Owner element';
		priority: 55;
		object: [ self owner ];
		view: #gtPreviewFor:
]
