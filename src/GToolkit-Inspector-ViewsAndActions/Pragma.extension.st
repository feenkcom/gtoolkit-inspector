Extension { #name : #Pragma }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Pragma >> gtSourceFor: aView [
	<gtView> 
	^ aView forward
		title: 'Source';
		priority: 0;
		object: [ self method ];
		view: #gtSourceCodeFor:
]
