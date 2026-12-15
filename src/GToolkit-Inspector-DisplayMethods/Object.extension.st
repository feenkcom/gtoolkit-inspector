Extension { #name : #Object }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
Object >> gtDisplayOn: stream [
	"This offers a means to customize how the object is shown in the GlamorousToolkit UI"
	^ self printOn: stream
]
