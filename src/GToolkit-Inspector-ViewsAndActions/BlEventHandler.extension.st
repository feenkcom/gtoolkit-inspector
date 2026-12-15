Extension { #name : #BlEventHandler }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlEventHandler >> gtActionFor: aView [
	<gtView>
	self action ifNil: [ ^ aView empty ].
	^ (self action gtSourceCodeFor: aView)
		title: 'Action';
		priority: 20
]
