Extension { #name : #Behavior }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Behavior >> gtSpecificSizeInMemory [
	^ self sizeInMemory 
		+ (layout 
				ifNil: [ 0 ] 
				ifNotNil: [ :aLayout | aLayout gtSpecificSizeInMemory])
]
