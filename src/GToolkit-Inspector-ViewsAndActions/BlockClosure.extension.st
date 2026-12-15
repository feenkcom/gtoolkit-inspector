Extension { #name : #BlockClosure }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlockClosure >> gtVariablesFor: aView [
	<gtView>
	self outerContext ifNil: [ ^ aView empty ].
	^ aView forward
		title: 'Variables';
		priority: 2;
		object: [ self outerContext ];
		view: #gtVariablesFor:
]
