Extension { #name : #ClassDescription }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ClassDescription >> gtSpecificSizeInMemory [
	^ super gtSpecificSizeInMemory 
		+ self methodDict gtSpecificSizeInMemory
		+ self gtSpecificSizeInMemoryForProtocols
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ClassDescription >> gtSpecificSizeInMemoryForProtocols [
	^ self protocols gtSpecificSizeInMemory
				+ (self protocols sumNumbers: [ :aProtocol |
					aProtocol gtSpecificSizeInMemory ])
]
