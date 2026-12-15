Extension { #name : #ZnStringEntity }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ZnStringEntity >> gtTextFor: aView [
	<gtView>
	^ aView textEditor
		title: 'Contents';
		text: [ self string ]
]
