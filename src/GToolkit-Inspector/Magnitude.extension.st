Extension { #name : #Magnitude }

{ #category : #'*GToolkit-Inspector' }
Magnitude >> formatNanoseconds: nanoseconds [
	| n len |
	nanoseconds = 0 ifTrue: [ ^ '0' ].
	n := nanoseconds.
	len := 9.
	[ n \\ 10 = 0 ]
		whileTrue: [ n := n / 10.
			len := len - 1 ].
	^ n printStringBase: 10 length: len padded: true
]

{ #category : #'*GToolkit-Inspector' }
Magnitude >> gtLiveFor: aView [

	^ self gtPreviewFor: aView
]
