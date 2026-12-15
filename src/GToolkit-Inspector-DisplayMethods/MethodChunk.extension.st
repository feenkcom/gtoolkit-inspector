Extension { #name : #MethodChunk }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
MethodChunk >> gtDisplayOn: stream [
	stream nextPutAll: self description
]
