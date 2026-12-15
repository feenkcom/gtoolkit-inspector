Extension { #name : #PackageOrganizer }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
PackageOrganizer >> gtPackagesFor: aView [
	<gtView>
	self packages ifNil: [ ^ aView empty ].
	^ aView list
		title: 'Packages';
		items: [ self packages sorted ];
		itemText: #name
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
PackageOrganizer >> gtSpecificSizeInMemory [
	^ self sizeInMemory 
		+ packages gtSpecificSizeInMemory
		+ (packages sumNumbers: [:each | each gtSpecificSizeInMemory])
]
