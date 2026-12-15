Extension { #name : #BlLayoutCommonConstraints }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlLayoutCommonConstraints >> gtConstraintsFor: aView [ 
	<gtView>
	constraints ifNil: [ ^ aView empty ].
	^ aView forward 
		title: 'Constraints';
		priority: 11;
		object: [ constraints ];
		view: #gtItemsFor:
]
