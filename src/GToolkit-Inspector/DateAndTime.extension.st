Extension { #name : #DateAndTime }

{ #category : #'*GToolkit-Inspector' }
DateAndTime >> gtSpecificSizeInMemory [
	^ self sizeInMemory + offset sizeInMemory
]
