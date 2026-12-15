Extension { #name : #AdditionalMethodState }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
AdditionalMethodState >> gtPropertiesFor: aView [
	<gtView>
	^ aView columnedList 
		title: 'Properties';
		priority: 1;
		items: [ self properties associations ];
		column: 'Property' text: #key;
		column: 'Value' text: #value;
		send: #value
]
