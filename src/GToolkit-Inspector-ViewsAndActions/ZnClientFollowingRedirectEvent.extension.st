Extension { #name : #ZnClientFollowingRedirectEvent }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnClientFollowingRedirectEvent >> gtDetails [
	^ super gtDetails ,
		{ {#target . self target} }
]
