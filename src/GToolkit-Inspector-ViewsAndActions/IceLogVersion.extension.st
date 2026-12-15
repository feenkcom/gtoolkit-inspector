Extension { #name : #IceLogVersion }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
IceLogVersion >> gtCommentFor: aView [
	<gtView>
	^ aView textEditor
		title: 'Comment';
		priority: 5;
		aptitude: BrGlamorousCodeEditorAptitude;
		text: [ self comment ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
IceLogVersion >> gtSourceFor: aView [
	<gtView>
	^ aView textEditor
		title: 'Source';
		priority: 1;
		styler: BrRBTextStyler new;
		aptitude: BrGlamorousCodeEditorAptitude;
		text: [ self source ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
IceLogVersion >> gtSummaryFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Summary';
		priority: 0;
		items: [ {'Comment' -> self comment.
				'Time' -> self datetime. 
				'Definition' -> self definition.
				'Author' -> self author.
				'Commit' -> self commit} ];
		column: 'Property' text: [ :each | each key] width: 150;
		column: 'Value' text: [:each | each value gtDisplayString];
		send: #value
]
