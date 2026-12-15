Extension { #name : #KMCategory }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
KMCategory >> gtDisplayOn: stream [
	super displayStringOn: stream.
	^ stream
		nextPut: $(;
		nextPutAll: self name asString;
		nextPut: $)
]
