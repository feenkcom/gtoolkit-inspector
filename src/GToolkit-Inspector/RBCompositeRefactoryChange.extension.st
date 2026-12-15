Extension { #name : #RBCompositeRefactoryChange }

{ #category : #'*GToolkit-Inspector' }
RBCompositeRefactoryChange >> gtChildren [
	^ self changes flatCollect: #gtInterestingChanges
]

{ #category : #'*GToolkit-Inspector' }
RBCompositeRefactoryChange >> gtLabel [
	^ self changes
		ifNotNil: [ self name, ':', self changes size asString, ' changes' ] 
		ifNil: [ '0 changes' ]
]
