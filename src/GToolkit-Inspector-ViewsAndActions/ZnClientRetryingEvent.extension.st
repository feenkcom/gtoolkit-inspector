Extension { #name : #ZnClientRetryingEvent }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnClientRetryingEvent >> gtDetails [
	^ super gtDetails ,
		{ {#exception . self exception} }
]
