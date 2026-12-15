Extension { #name : #IceLogVersion }

{ #category : #'*GToolkit-Inspector-DisplayMethods' }
IceLogVersion >> gtDisplayOn: aStream [ 
	super gtDisplayOn: aStream.
	
	aStream parenthesize: [
		aStream 
			<< 'Commit ';
			print: commit shortId;
			<< '; ';
			print: definition ]
]
