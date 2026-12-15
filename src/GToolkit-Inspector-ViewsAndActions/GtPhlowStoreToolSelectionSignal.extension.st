Extension { #name : #GtPhlowStoreToolSelectionSignal }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtPhlowStoreToolSelectionSignal >> gtOverviewFor: aView [
	<gtView>
	selectionState ifNil: [ ^ aView empty ].

	^ aView columnedList
		title: 'Overview';
		priority: 0;
		items: [ self gtOverview ];
		column: 'Name' text: #name weight: 0.3;
		column: 'Value' text: #description;
		send: #value
]
