Extension { #name : #ZnServerErrorEvent }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnServerErrorEvent >> gtDetails [
	^ super gtDetails ,
		{ {#exception . self exception} }
]
