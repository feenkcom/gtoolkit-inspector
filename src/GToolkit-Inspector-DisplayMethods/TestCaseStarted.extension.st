Extension { #name : #TestCaseStarted }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
TestCaseStarted >> printOn: aStream [
	<gtPharoPatch: #Pharo>
	
	aStream nextPutAll: 'started '.
	super printOn: aStream
]
