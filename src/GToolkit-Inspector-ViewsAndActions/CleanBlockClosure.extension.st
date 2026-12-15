Extension { #name : #CleanBlockClosure }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CleanBlockClosure >> gtSpecificSizeInMemoryStringLiteralsOnly [
	^ self compiledBlock gtSpecificSizeInMemoryStringLiteralsOnly
]
