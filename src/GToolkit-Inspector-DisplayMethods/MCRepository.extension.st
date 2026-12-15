Extension { #name : #MCRepository }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
MCRepository >> gtDisplayOn: aStream [
	aStream nextPutAll: self description
]
