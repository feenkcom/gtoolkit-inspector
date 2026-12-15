Extension { #name : #ZnServerLogEvent }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnServerLogEvent >> gtDetails [
	^ super gtDetails ,
		{ {#serverId
			. self serverId ifNil: [ '' ] 
			. self serverId} }
]
