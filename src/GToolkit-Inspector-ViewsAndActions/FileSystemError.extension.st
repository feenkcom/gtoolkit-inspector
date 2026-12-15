Extension { #name : #FileSystemError }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
FileSystemError >> gtContexViewFileReferencePathFor: aView inContext: aContext [
	<gtContextView>
	
	(aContext hasReceiverOfType: AbstractFileReference) ifFalse: [ ^ aView empty ].
	
	^ aView forward
		title: 'Path';
		object: [ self reference ];
		view: #gtFileReferencePathFor:
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
FileSystemError >> gtFileReferencePathFor: aView [
	<gtView>
	<gtExceptionView>
	
	^ aView forward
		title: 'Path';
		object: [ self reference asFileReference ];
		view: #gtPathFor:
]
