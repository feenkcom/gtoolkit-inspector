Extension { #name : #PackageTag }

{ #category : #'*GToolkit-Inspector' }
PackageTag >> gtSpecificSizeInMemory [
	^ self sizeInMemory 
		+ classes gtSpecificSizeInMemory
]
