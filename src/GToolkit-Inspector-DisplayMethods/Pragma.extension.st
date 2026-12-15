Extension { #name : #Pragma }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
Pragma >> gtDisplayOn: stream [
	self method displayStringOn: stream.
	stream space.
	self printOn: stream
]
