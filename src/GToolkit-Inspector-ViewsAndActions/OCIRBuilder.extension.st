Extension { #name : #OCIRBuilder }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
OCIRBuilder >> gtBytecodeFor: aView [
	<gtView>
	^ aView forward
		title: 'Bytecode';
		priority: 1;
		object: [ self ir compiledMethod ];
		view: #gtBytecodeFor:
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
OCIRBuilder >> gtSourceCodeFor: aView [
	<gtView>
	^ aView forward
		title: 'Source code';
		priority: 2;
		object: [ self ir compiledMethod ];
		view: #gtSourceCodeFor:
]
