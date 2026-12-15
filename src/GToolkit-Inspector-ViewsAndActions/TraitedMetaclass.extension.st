Extension { #name : #TraitedMetaclass }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
TraitedMetaclass >> gtSpecificSizeInMemory [
	^ super gtSpecificSizeInMemory 
		+ self baseLocalMethods gtSpecificSizeInMemory 
		+ self localMethodDict gtSpecificSizeInMemory
]
