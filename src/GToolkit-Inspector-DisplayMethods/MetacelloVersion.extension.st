Extension { #name : #MetacelloVersion }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
MetacelloVersion >> gtDisplayOn: stream [
	stream nextPutAll: self spec project configuration class name
]
