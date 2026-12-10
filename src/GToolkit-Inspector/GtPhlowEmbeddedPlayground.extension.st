Extension { #name : #GtPhlowEmbeddedPlayground }

{ #category : #'*GToolkit-Inspector' }
GtPhlowEmbeddedPlayground class >> inspectorPlayground [
	<gtPhlowEmbeddedPlayground>
	^ GtPhlowAvailableEmbeddedPlayground new
		priority: 50;
		creator: [ GtInspectorEmbeddedPlayground new ]
]
