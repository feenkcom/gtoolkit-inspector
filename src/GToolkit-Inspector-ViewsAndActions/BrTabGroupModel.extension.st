Extension { #name : #BrTabGroupModel }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BrTabGroupModel >> gtTabsFor: aView [
	<gtView>
	
	^ aView list
		title: 'Tabs' translated;
		items: [ self tabs ]
]
