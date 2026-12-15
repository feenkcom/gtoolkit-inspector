Extension { #name : #MetacelloVersion }

{ #category : #'*GToolkit-Inspector' }
MetacelloVersion >> = aMetacelloVersion [
	<gtPharoPatch: #Pharo>
	"needed because the super implementation only checks the version number,
	and we also need to ensure that we have the same configuration class"	
	
	aMetacelloVersion species = self species ifFalse: [ ^false ].

	^ (self versionNumber = aMetacelloVersion versionNumber) and: [ 
		self spec project configuration class = aMetacelloVersion spec project configuration class ]
]

{ #category : #'*GToolkit-Inspector' }
MetacelloVersion >> gtRPackages [
	| gtRPackages |
	gtRPackages := OrderedCollection new.
	self packages do: [:each | 
		(self packageOrganizer includesPackageNamed: each name) ifTrue: [
			gtRPackages add: (self packageOrganizer packageNamed: each name)] ].
	^ gtRPackages
]

{ #category : #'*GToolkit-Inspector' }
MetacelloVersion >> hash [
	<gtPharoPatch: #Pharo>
	"needed because the super implementation only checks the version number,
	and we also need to ensure that we have the same configuration class"

	^ self identityHash 
			bitXor: self spec project configuration class hash
]
