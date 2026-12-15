Extension { #name : #BlRunRopedText }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlRunRopedText >> gtTreeFor: aView [
	<gtView>
	^ self rope 
		ifNil: [ aView empty ]
		ifNotNil: [ self rope gtTreeFor: aView ]
]
