Extension { #name : #MetaLink }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
MetaLink >> gtNodesFor: aView [
	<gtView>
	nodes ifNil: [ ^ aView empty ].
	^ aView columnedList
		title: 'Nodes';
		items: [ nodes asOrderedCollection ];
		column: 'Method' text: [ :each | each method ];
		column: 'Node' text: [ :each | each gtDisplayString ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
MetaLink >> gtOptionsFor: aView [
	<gtView>
	self options ifNil: [ ^ aView empty ].
	^ aView list
		title: 'Options';
		priority: 20;
		items: [ self options asSortedCollection ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
MetaLink >> gtPluginsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Plugins';
		priority: 5;
		items: [ RFReification subclasses ];
		column: 'Plugin' text: #yourself;
		column: 'Supported Nodes' text: #entities weight: 2.
]
