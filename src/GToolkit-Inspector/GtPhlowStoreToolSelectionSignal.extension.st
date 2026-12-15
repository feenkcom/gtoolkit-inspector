Extension { #name : #GtPhlowStoreToolSelectionSignal }

{ #category : #'*GToolkit-Inspector' }
GtPhlowStoreToolSelectionSignal >> gtOverview [
	^ {GtPhlowOverviewItem new
			name: 'Selection state';
			value: self selectionState.
		GtPhlowOverviewItem new
			name: 'Phlow view';
			value: self phlowView.
		GtPhlowOverviewItem new
			name: 'Tool element';
			value: self toolElement}
]
