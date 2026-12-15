Extension { #name : #CompiledCode }

{ #category : #'*GToolkit-Inspector' }
CompiledCode >> gtInspectorVariableNodesIn: aCollection [
	aCollection add: (GtInspectorDynamicNode 
		hostObject: self 
		label: 'literal0'
		value: self header).
				
	aCollection addAll: (self allLiterals collectWithIndex: [ :aLiteral :anIndex | 
		GtInspectorDynamicNode hostObject: self label: ('literal', anIndex asString) value: aLiteral ]).
	self initialPC to: self size do: [ :index |
		aCollection add: (GtInspectorDynamicNode 
			hostObject: self 
			label: ('bc ', index asString) 
			value: (self at: index)) ] 

]

{ #category : #'*GToolkit-Inspector' }
CompiledCode class >> gtIsOwnedBitsLiteral: aLiteral [
	"Strings, byte arrays, large integers and boxed floats belong to the compiled code that has them as literal.
	Symbols are counted separately and embedded blocks are counted by the method."

	^ aLiteral class isBits
		and: [ aLiteral isSymbol not and: [ aLiteral isEmbeddedBlock not ] ]

]

{ #category : #'*GToolkit-Inspector' }
CompiledCode >> gtTreeFor: aView context: aContext [
	^ aView empty
]
