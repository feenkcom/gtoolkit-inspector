Extension { #name : #Package }

{ #category : #'*GToolkit-Inspector' }
Package >> gtSpecificSizeInMemory [
	^ self sizeInMemory 
		+ extensionSelectors gtSpecificSizeInMemory
		+ (extensionSelectors sumNumbers: [:each | each gtSpecificSizeInMemory])
		+ tags gtSpecificSizeInMemory
		+ (tags sumNumbers: [:each | each gtSpecificSizeInMemory])
]
