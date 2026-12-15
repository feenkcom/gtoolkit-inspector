Extension { #name : #ZnCharacterEncoder }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnCharacterEncoder >> gtViewEncoderDetailsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Details';
		priority: 10;
		items: [ { 
			('identifier' -> self identifier).
			('encoding length' -> (self isFixedLength ifTrue: [ #fixed ] ifFalse: [ #variable ])).
			('strict' -> self isStrict).
			('endianness' -> self endianness) } ];
		  column: 'Key' text: #key;
		  column: 'Value' text: #value;
		  send: #value
]
