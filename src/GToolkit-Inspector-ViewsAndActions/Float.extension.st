Extension { #name : #Float }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Float >> gtFloatIn: aView [
	<gtView>
	^ aView columnedList 
		title: 'Float';
		items: [ {
			'decimal' -> self.
			'binary' -> self binaryLiteralString.
			'significand' -> self significand.
			'exponent' -> self exponent } asOrderedCollection ];
		column: 'Key' text: #key;
		column: 'Value' text: #value;
		send: #value
]
