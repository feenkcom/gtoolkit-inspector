Extension { #name : #HashedCollection }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
HashedCollection >> gtSpecificSizeInMemory [
	^ self sizeInMemory + array  sizeInMemory 
]
