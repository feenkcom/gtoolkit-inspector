Extension { #name : #BrEditorElement }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BrEditorElement >> gtAttributesTreeFor: aView [
	<gtView>
	^ (self editor text attributeRuns gtTreeFor: aView) 
		title: 'Attributes';
		priority: 4
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BrEditorElement >> gtEditorElementsFor: aView [
	<gtView>
	^ aView mondrian
		title: 'Elements';
		priority: 1;
		actionUpdateButton;
		painting: [ :mondrian | self paintEditorElementsWith: mondrian ]
]
