Extension { #name : #BlHandlerRegistry }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlHandlerRegistry >> gtHandlersFor: aView [
	<gtView>
	^ aView list
		title: 'Handlers';
		items: [ self handlers ]
]
