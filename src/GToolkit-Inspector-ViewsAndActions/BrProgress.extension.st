Extension { #name : #BrProgress }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BrProgress >> decreaseByTenPercent [
	| anAmount aDecrease |
	aDecrease := self total * 10 / 100.
	anAmount := (self amount - aDecrease) max: 0. 
	self amount: anAmount total: self total.
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BrProgress >> gtLiveFor: aView [
	<gtView>
	^ (super gtLiveFor: aView)
		actionButtonLabel: 'Minus' action: [
			self decreaseByTenPercent ];
		actionButtonLabel: 'Plus' action: [
			self increatesByTenPercent ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BrProgress >> increatesByTenPercent [
	| anAmount anIncrease |
	anIncrease := self total * 10 / 100.
	anAmount := (self amount + anIncrease) min: self total. 
	self amount: anAmount total: self total.
]
