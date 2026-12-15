Extension { #name : #Context }

{ #category : #'*GToolkit-Inspector' }
Context >> gtInspectorTempNodes [

	^ (self tempNames withIndexCollect: [ :tempName :tempIndex |
			GtInspectorContextNamedTempNode hostObject: self tempName: tempName tempIndex: tempIndex ]) .
]

{ #category : #'*GToolkit-Inspector' }
Context >> gtInspectorVariableNodesIn: aCollection [
	"We override the variables with context specific ones"
	| tempVariableValueNodes |
	
	tempVariableValueNodes := self gtInspectorTempNodes 
		sort: [ :aNode :anotherNode | aNode key < anotherNode key ].
	aCollection addAll: tempVariableValueNodes.
	super gtInspectorVariableNodesIn: aCollection
]

{ #category : #'*GToolkit-Inspector' }
Context >> gtVariables [
	| aCollection |
	aCollection := OrderedCollection new.

	 GtPhlowOverviewItem new
	 	name: 'self';
	 	value: self receiver;
	 	toCollection: aCollection.

	self tempNames
		do: [ :aTempName | 
			| anAssoc |
			anAssoc := GtPhlowOverviewItem new
					name: aTempName;
					secureValue: [ self tempNamed: aTempName ];
					ifExceptionValueDescription: [ :anException | 
						('Cannot read "{1}": {2}'
							format: {aTempName.
									anException}) asRopedText
							foreground: BrGlamorousColors errorBackgroundColor ];
					toCollection: aCollection ].

	^ aCollection
]
