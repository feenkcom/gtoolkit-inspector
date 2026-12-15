Extension { #name : #WeakAnnouncementSubscription }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
WeakAnnouncementSubscription >> gtMethodSendersFor: aView [ 
	<gtView>
	^ aView forward
		title: 'Method senders';
		object: [ self action ];
		view: #gtMethodSendersFor:
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
WeakAnnouncementSubscription >> gtSourceCodeFor: aView [ 
	<gtView>
	^ aView forward
		title: 'Called method';
		object: [ self action ];
		view: #gtMethodFor:
]
