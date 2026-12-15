Extension { #name : #ZnServerConnectionClosedEvent }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnServerConnectionClosedEvent >> gtDetails [
	^ super gtDetails ,
		{
			{#address
				. String streamContents: [ :out | self class printAddress: self address on: out ] 
				. self address} }
]
