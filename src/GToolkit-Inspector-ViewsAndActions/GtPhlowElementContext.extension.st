Extension { #name : #GtPhlowElementContext }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtPhlowElementContext >> gtLiveFor: aView [
	<gtView>
	self element ifNil: [ ^ aView empty ].
	^ aView forward
		title: 'Element';
		priority: 1;
		object: [ self element ];
		view: #gtLiveFor:
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtPhlowElementContext >> gtOverviewFor: aView [
	<gtView>
	^ aView columnedTree
		title: 'Overview';
		priority: 0;
		items: [ self gtOverview ];
		children: [ :anOverview |
			(anOverview value isKindOf: BlElement)
				ifTrue: [ anOverview value phlow gtOverview ]
				ifFalse: [ #() ] ];
		column: 'Name' text: #name weight: 1.5;
		column: 'Description' text: #description;
		send: #value
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtPhlowElementContext >> gtPhlowViewFor: aView [
	<gtView>
	self entity ifNil: [ ^ aView empty ].
	^ aView forward
		title: 'Entity';
		priority: 2;
		object: [ self entity ];
		view: #gtLiveFor:
]
