Extension { #name : #ZnServerGenericLogEvent }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnServerGenericLogEvent >> gtDetails [
	^ super gtDetails ,
		{ {#subject . self subject} }
]
