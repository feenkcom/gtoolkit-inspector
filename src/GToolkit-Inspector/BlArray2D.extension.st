Extension { #name : #BlArray2D }

{ #category : #'*GToolkit-Inspector' }
BlArray2D >> rowsDo: aBlock [ 
	"Evaluate aBlock with each row of the receiver"

	1 to: numberOfRows do: [ :row |
		aBlock value: (self atRow: row) ]
]
