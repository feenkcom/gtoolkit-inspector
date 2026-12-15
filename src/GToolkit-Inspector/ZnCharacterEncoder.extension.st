Extension { #name : #ZnCharacterEncoder }

{ #category : #'*GToolkit-Inspector' }
ZnCharacterEncoder class >> gtSpotterCharacterEncodersFor: aSearch [
	<gtSearch>
	^ aSearch list
		priority: 10;
		title: 'Character encoders';
		items: [ (self knownEncodingIdentifiers collect: [ : id | id asZnCharacterEncoder]) sort: #identifier ascending ];
		itemName: [ :encoder | encoder identifier ];
		filterBySubstring
]
