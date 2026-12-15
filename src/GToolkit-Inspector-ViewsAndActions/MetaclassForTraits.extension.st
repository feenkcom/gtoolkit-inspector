Extension { #name : #MetaclassForTraits }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
MetaclassForTraits >> gtSpecificSizeInMemory [
	^ super gtSpecificSizeInMemory + ((users
		ifNil: [ 0 ] 
		ifNotNil: [ users sizeInMemory ] )) 
]
