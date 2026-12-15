Extension { #name : #Package }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
Package >> gtDisplayOn: stream [
	stream nextPutAll: self name
]
