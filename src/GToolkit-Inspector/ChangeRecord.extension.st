Extension { #name : #ChangeRecord }

{ #category : #'*GToolkit-Inspector' }
ChangeRecord >> currentSourceCodeInImage [
	^ self isMethodDefinedInImage 
		ifTrue: [ self methodClass sourceCodeAt: self methodSelector ] 
		ifFalse: [ '' ]
]
