Extension { #name : #CompiledCode }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CompiledCode >> gtBytecodeFor: aView [
	<gtView>
	^ aView list
		title: 'Bytecode' translated;
		priority: 25;
		items: [ self symbolicBytecodes ];
		itemText: [ :each | each printString ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CompiledCode >> gtBytesFor: aView [
	^ aView empty
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CompiledCode >> gtHeaderFor: aView [
	<gtView> 
	^ aView textEditor
		title: 'Header';
		priority: 26;
		text: [ self headerDescription ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CompiledCode >> gtHexDumpFor: aView [
	 ^ aView empty
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CompiledCode >> gtItemsFor: aView [
	^ aView empty 
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CompiledCode class >> gtSizeInMemoryOfStringLiteral: aLiteral countingOnceIn: aSetOfLiterals [
	"The size of aLiteral if it is a string, or of the strings it contains if it is a literal array.
	A literal already in aSetOfLiterals is not counted again."

	(aLiteral class == Array or: [ aLiteral class == ByteString or: [ aLiteral class == WideString ] ])
		ifFalse: [ ^ 0 ].
	(aSetOfLiterals includes: aLiteral) ifTrue: [ ^ 0 ].
	aSetOfLiterals add: aLiteral.
	^ aLiteral class == Array
		ifTrue: [ aLiteral sumNumbers: [ :anObject | self gtSizeInMemoryOfStringLiteral: anObject countingOnceIn: aSetOfLiterals ] ]
		ifFalse: [ aLiteral sizeInMemory ]

]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CompiledCode >> gtSpecificSizeInMemoryStringLiteralsOnly [
	| computedSize |
	
	computedSize := 0.
	self innerCompiledBlocksDo: [ :aCompiledBlock | 
		computedSize := computedSize 
			+ aCompiledBlock gtSpecificSizeInMemoryStringLiteralsOnly ].
		
	^ computedSize + self gtStringLiteralsOnlySizeInMemory.
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CompiledCode >> gtStringLiteralsOnlySizeInMemory [
	| literalsSize |
	
	literalsSize := 0.
	self literalsDo: [ :aLiteral |
		aLiteral class = Array ifTrue: [
			literalsSize := literalsSize + aLiteral gtStringLiteralsOnlySizeInMemory ].
		
		(aLiteral class = ByteString or: [
			aLiteral class = WideString ]) 
				ifTrue: [
					literalsSize := literalsSize + aLiteral sizeInMemory ] ].
	^ literalsSize
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CompiledCode >> gtViewCompiledBlocksDo: aView [
	<gtView>
	
	^ aView tree 
		title: 'Compiled blocks';
		priority: 28;
		items: [ {self} ];
		expandAll;
		children: [ :aCompiledCode |
			| all |
			all := OrderedCollection new.
			aCompiledCode innerCompiledBlocksDo: [ :each | all add: each ].
			all ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
CompiledCode >> gtViewIntermediareRepresentationFor: aView [
	<gtView> 
	^ aView text 
		title: 'Ir';
		priority: 27;
		text: [ 
			| string |
			string := self ast ir  longPrintString.
			string copyFrom: 2 to: string size ]
]
