Extension { #name : #UnicodeCharacterData }

{ #category : #'*GToolkit-Inspector' }
UnicodeCharacterData >> asTextWithUtf8EncodedBinary [
	| out |
	out := BlTextStream new glamorousCodeFont.
	self character asString utf8Encoded
		do: [ :byte | 
			| string prefix |
			string := String
					streamContents: [ :s | 
						byte
							printOn: s
							base: 2
							nDigits: 8 ].
			(string beginsWith: '0') ifTrue: [ prefix := 1 ].
			(string beginsWith: '10') ifTrue: [ prefix := 2 ].
			(string beginsWith: '11') ifTrue: [  
				prefix := string findString: '0' startingAt: 1. ].
			out next 
				foreground: Color veryLightGray;
				putAll: (string first: prefix).
			out next
				highlight: (Color veryVeryLightGray alpha: 0.5);
				putAll: (string last: string size - prefix).
				 ]
		separatedBy: [ out space ].
	^ out contents
]

{ #category : #'*GToolkit-Inspector' }
UnicodeCharacterData >> gtCodePointHexString [
	^ String
		streamContents: [ :stream | 
			stream << 'U+'.
			self codePoint
				printOn: stream
				base: 16
				nDigits: 4 ]
]

{ #category : #'*GToolkit-Inspector' }
UnicodeCharacterData class >> gtSpotterUnicodeCharacterDatabaseFor: aSearch [
	<gtSearch>
	^ aSearch list
		priority: 10;
		title: 'Unicode character database';
		items: [ self database values sorted ];
		itemName: [ :each | each printString ];
		filterBySubstring
]
