Extension { #name : #BlTextStyler }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlTextStyler >> gtViewTextFor: aView [
	<gtView>
	text  ifNil: [ ^ aView empty ].
	^ aView textEditor
		title: 'Last styled text';
		priority: 105;
		text: [ text ]
]
