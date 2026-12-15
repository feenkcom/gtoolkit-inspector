Extension { #name : #TestCaseAnnouncement }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
TestCaseAnnouncement >> printOn: aStream [
	<gtPharoPatch: #Pharo>
	
	testCase printOn: aStream
]
