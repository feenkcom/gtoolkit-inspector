Extension { #name : #Array }

{ #category : #'*GToolkit-Inspector' }
Array >> gtLiteralArraySizeInMemory [
	^ self sizeInMemory
		+ (self sumNumbers: [ :anObject | CompiledCode gtSizeInMemoryOfLiteral: anObject ])
]

{ #category : #'*GToolkit-Inspector' }
Array >> gtLiteralArraySizeInMemoryCountingOnceIn: aSetOfLiterals [
	^ self sizeInMemory
		+ (self sumNumbers: [ :anObject | CompiledCode gtSizeInMemoryOfLiteral: anObject countingOnceIn: aSetOfLiterals ])

]

{ #category : #'*GToolkit-Inspector' }
Array >> gtSpecificSizeInMemory [
	^ self sizeInMemory
]
