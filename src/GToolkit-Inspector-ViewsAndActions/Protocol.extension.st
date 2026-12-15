Extension { #name : #Protocol }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Protocol >> gtSpecificSizeInMemory [
	^ self sizeInMemory 
		+ self methodSelectors gtSpecificSizeInMemory
]
