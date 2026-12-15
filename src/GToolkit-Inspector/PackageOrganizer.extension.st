Extension { #name : #PackageOrganizer }

{ #category : #'*GToolkit-Inspector' }
PackageOrganizer >> gtSpecificSizeInMemory [
	^ self sizeInMemory 
		+ packages gtSpecificSizeInMemory
		+ (packages sumNumbers: [:each | each gtSpecificSizeInMemory])
]
