Extension { #name : #String }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
String >> gtDisplayOn: aStream [
	aStream nextPutAll: self
]
