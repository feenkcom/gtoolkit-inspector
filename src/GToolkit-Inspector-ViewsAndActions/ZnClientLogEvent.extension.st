Extension { #name : #ZnClientLogEvent }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnClientLogEvent >> gtDetails [
	^ super gtDetails ,
		{ {#clientId
			. self clientId ifNil: [ '' ] 
			. self clientId} }
]
