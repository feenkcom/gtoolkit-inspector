Extension { #name : #ZnByteArrayEntity }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnByteArrayEntity >> gtViewBytesFor: aView [
	<gtView>
	^ aView forward 
		title: 'Bytes';
		object: [ self bytes ];
		view: #gtBytesFor: 
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnByteArrayEntity >> gtViewContentHexDumpFor: aView [
	<gtView>
	^ aView forward 
		title: 'Hex dump';
		object: [ self bytes ];
		view: #gtHexDumpFor: 
]
