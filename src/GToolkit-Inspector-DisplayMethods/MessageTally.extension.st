Extension { #name : #MessageTally }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
MessageTally >> gtDisplayOn: aStream [
	self gtDisplayIdentifierOn: aStream.
	aStream 
		nextPutAll: ' (';
		nextPutAll: self tally printString;
		nextPutAll: ')'
]
