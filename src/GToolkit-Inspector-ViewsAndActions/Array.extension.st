Extension { #name : #Array }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Array >> gtLiteralArraySizeInMemory [
	^ self sizeInMemory
		+ (self sumNumbers: [ :anObject | CompiledCode gtSizeInMemoryOfLiteral: anObject ])
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Array >> gtLiteralArraySizeInMemoryCountingOnceIn: aSetOfLiterals [
	^ self sizeInMemory
		+ (self sumNumbers: [ :anObject | CompiledCode gtSizeInMemoryOfLiteral: anObject countingOnceIn: aSetOfLiterals ])

]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Array >> gtSpecificSizeInMemory [
	^ self sizeInMemory
]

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
