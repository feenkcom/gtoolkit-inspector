Extension { #name : #ZnServerStoppedEvent }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnServerStoppedEvent >> gtDetails [
	^ super gtDetails ,
		{ {#description . self description} }
]
