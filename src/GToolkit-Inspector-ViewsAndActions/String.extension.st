Extension { #name : #String }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
String >> gtStringFor: aView [
	<gtView>
	^ aView textEditor
		title: 'String';
		priority: 9;
		text: [ self takeFirst: 1000000 ]
]
