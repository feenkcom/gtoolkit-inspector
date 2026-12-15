Extension { #name : #BlWrappedText }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlWrappedText >> gtInnerTextAttributeTreeFor: aView [
	<gtView>
	^ aView forward
		title: 'Inner text attributes';
		priority: 12;
		object: [ self text ];
		view: #gtAttributeTreeFor:
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlWrappedText >> gtInnerTextFor: aView [
	<gtView>
	^ aView text
		title: 'Inner text';
		text: text;
		priority: 11
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlWrappedText >> gtIntervalTreeFor: aView [
	<gtView>
	^ aView forward
		title: 'Inner text intervals';
		priority: 13;
		object: [ self text ];
		view: #gtIntervalTreeFor:
]
