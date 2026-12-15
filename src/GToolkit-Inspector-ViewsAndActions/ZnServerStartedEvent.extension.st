Extension { #name : #ZnServerStartedEvent }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnServerStartedEvent >> gtDetails [
	^ super gtDetails ,
		{ {#description . self description} }
]
