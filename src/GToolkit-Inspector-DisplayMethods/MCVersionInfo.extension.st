Extension { #name : #MCVersionInfo }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
MCVersionInfo >> gtDisplayOn: stream [
	stream nextPutAll: self name
]
