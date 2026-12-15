Extension { #name : #OCProgramNode }

{ #category : #'*GToolkit-Inspector' }
OCProgramNode >> gtWithAllChildren [
	| children |
	children := OrderedCollection with: self.
	self nodesDo: [ :each | children addLast: each ].
	^ children
]
