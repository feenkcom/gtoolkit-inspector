Extension { #name : #Morph }

{ #category : #'*GToolkit-Inspector' }
Morph >> gtInspectorIcon [
	^ self class iconNamed: self class systemIconName
]
