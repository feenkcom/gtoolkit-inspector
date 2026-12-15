Extension { #name : #MCDirectoryRepository }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
MCDirectoryRepository >> gtDisplayOn: aStream [
	aStream nextPutAll: self description
]
