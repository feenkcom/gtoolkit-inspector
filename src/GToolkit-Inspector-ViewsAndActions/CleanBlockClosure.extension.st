Extension { #name : #CleanBlockClosure }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CleanBlockClosure >> gtSizeInMemoryCountingLiteralsOnceIn: aSetOfLiterals [
	^ self sizeInMemory + (self compiledBlock gtSizeInMemoryCountingLiteralsOnceIn: aSetOfLiterals)

]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CleanBlockClosure >> gtSpecificSizeInMemory [
	^ self sizeInMemory + self compiledBlock gtSpecificSizeInMemory
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CleanBlockClosure >> gtSpecificSizeInMemoryStringLiteralsOnly [
	^ self compiledBlock gtSpecificSizeInMemoryStringLiteralsOnly
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CleanBlockClosure >> gtStringLiteralsSizeInMemoryCountingOnceIn: aSetOfLiterals [
	^ self compiledBlock gtStringLiteralsSizeInMemoryCountingOnceIn: aSetOfLiterals

]
