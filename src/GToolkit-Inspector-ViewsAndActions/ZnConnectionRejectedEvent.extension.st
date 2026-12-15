Extension { #name : #ZnConnectionRejectedEvent }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnConnectionRejectedEvent >> gtDetails [
	^ super gtDetails ,
		{
			{#address
				. String streamContents: [ :out | self class printAddress: self address on: out ] 
				. self address} }
]
