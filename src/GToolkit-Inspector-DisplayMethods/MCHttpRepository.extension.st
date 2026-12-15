Extension { #name : #MCHttpRepository }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
MCHttpRepository >> gtDisplayOn: aStream [
	aStream nextPutAll: self location
]
