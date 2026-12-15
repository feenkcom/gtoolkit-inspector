Extension { #name : #DebugSession }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
DebugSession >> gtViewInterruptedStackListFor: aView [
	<gtView>
	(self interruptedProcess isNil
		or: [ self interruptedProcess isSuspended not
				or: [ self interruptedContext isNil ] ])
		ifTrue: [ ^ aView empty ].
		
	^ aView list
		title: 'Interrupted stack list';
		priority: 110;
		items: [ self interruptedContext stack. ]
]
