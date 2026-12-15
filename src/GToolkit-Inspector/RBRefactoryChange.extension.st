Extension { #name : #RBRefactoryChange }

{ #category : #'*GToolkit-Inspector' }
RBRefactoryChange >> gtChildren [
	^ #()
]

{ #category : #'*GToolkit-Inspector' }
RBRefactoryChange >> gtDescription [
	^self gtLabel
]

{ #category : #'*GToolkit-Inspector' }
RBRefactoryChange >> gtInterestingChanges [
	^ {self}
]

{ #category : #'*GToolkit-Inspector' }
RBRefactoryChange >> gtLabel [
	^ self name asRopedText
]
