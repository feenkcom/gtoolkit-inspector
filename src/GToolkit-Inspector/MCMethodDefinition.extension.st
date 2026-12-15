Extension { #name : #MCMethodDefinition }

{ #category : #'*GToolkit-Inspector' }
MCMethodDefinition >> gtSummary [

	^ self fullClassName , '>>' , selector printString
]
