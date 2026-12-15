Extension { #name : #MCPackage }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
MCPackage >> gtDisplayOn: aStream [
	aStream nextPutAll: self name
]
