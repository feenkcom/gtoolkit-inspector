Extension { #name : #Archive }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Archive >> gtMembersFor: aView [
	<gtView>
	^ aView list 
		title: 'Members';
		items: [ self members ]
]
