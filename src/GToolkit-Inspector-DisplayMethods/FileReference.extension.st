Extension { #name : #FileReference }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
FileReference >> gtDisplayOn: stream [
	filesystem printPath: path on: stream
]
