Extension { #name : #Exception }

{ #category : #'*GToolkit-Inspector' }
Exception >> gtHasStack [
	^ signalContext isNotNil and: [ self signalerContext isNotNil ]
]
