Extension { #name : #Array }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Array >> gtStringLiteralsOnlySizeInMemory [
	^ (self sumNumbers: [ :anObject |
		| objectSize |
		objectSize := 0.
		anObject class = Array ifTrue: [
			objectSize := anObject gtStringLiteralsOnlySizeInMemory ].
	
		(anObject class = ByteString or: [
			anObject class = WideString ]) 
				ifTrue: [
					objectSize := anObject sizeInMemory ].
		objectSize ])
]
