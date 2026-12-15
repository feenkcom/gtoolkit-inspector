Extension { #name : #ZnClientIgnoringExceptionOnConnectionReuseEvent }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnClientIgnoringExceptionOnConnectionReuseEvent >> gtDetails [
	^ super gtDetails ,
		{ {#exception . self exception} }
]
