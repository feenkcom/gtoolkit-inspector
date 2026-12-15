Extension { #name : #TGtVariablesBindings }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
TGtVariablesBindings >> gtBindingsFor: aView [
	<gtView>

	^ aView columnedList
		title: 'Bindings';
		priority: 10;
		items: [ self gtBindingsWithVariable ];
		column: 'Name' text: [ :each | each name allButFirst ];
		column: 'Value' text: [ :each | each value ];
		send: #value
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
TGtVariablesBindings >> gtBindingsWithVariable [
	^ self bindingNames sorted collect: [ :eachName | 
			GtVariableBindingsWithVariable new
				bindings: self;
				variable: (self bindingOf: eachName) ] 
]
