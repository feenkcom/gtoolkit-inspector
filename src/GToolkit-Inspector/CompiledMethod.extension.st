Extension { #name : #CompiledMethod }

{ #category : #'*GToolkit-Inspector' }
CompiledMethod >> gtSizeInMemoryCountingLiteralsOnceIn: aSetOfLiterals [
	^ (super gtSizeInMemoryCountingLiteralsOnceIn: aSetOfLiterals)
		+ (self penultimateLiteral isMethodProperties
				ifTrue: [ self penultimateLiteral gtSpecificSizeInMemory ]
				ifFalse: [ 0 ])

]

{ #category : #'*GToolkit-Inspector' }
CompiledMethod >> gtSourceFor: aView [
	^ self gtSourceCodeFor: aView
]

{ #category : #'*GToolkit-Inspector' }
CompiledMethod >> gtSpecificSizeInMemory [
	^ super gtSpecificSizeInMemory
		+ (self penultimateLiteral isMethodProperties
				ifTrue: [ self penultimateLiteral gtSpecificSizeInMemory ]
				ifFalse: [ 0 ])
]
