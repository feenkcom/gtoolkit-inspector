Extension { #name : #DebugSession }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
DebugSession >> gtViewInterruptedContextFor: aView [
	<gtView>
	(self interruptedProcess isNil
		or: [ self interruptedProcess isSuspended not or: [ self interruptedContext isNil ] ])
		ifTrue: [ ^ aView empty ].
	^ aView explicit
		title: 'Interrupted context';
		priority: 105;
		stencil: [ | methodCoder pcRange |
			methodCoder := GtPharoMethodCoder forMethod: self interruptedContext compiledCode  method.
			pcRange := self pcRangeForContext: self interruptedContext.
			(methodCoder currentSourceText from: pcRange first to: pcRange last)
				attributes: {BlTextUnderlineAttribute new
							color: BrGlamorousColors errorBackgroundColor;
							beNotOverwritableByStyler}.
			(methodCoder asCoderViewModel expanded: true) asElement ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
DebugSession >> gtViewInterruptedStackFor: aView [
	<gtView>
	(self interruptedProcess isNil
		or: [ self interruptedProcess isSuspended not or: [ self interruptedContext isNil ] ])
		ifTrue: [ ^ aView empty ].
	^ aView explicit
		title: 'Interrupted stack' translated;
		priority: 108;
		stencil: [ | stack methodsCoder |
			self flag: 'Replace me with an implementation for a group of contexts!'.
			stack := self interruptedContext stack.
			methodsCoder := GtPharoMethodsCoder
					forItems: (stack collect: [ :aContext | aContext compiledCode method ]).
			methodsCoder coders
				withIndexDo: [ :methodCoder :index | 
					| pcRange |
					pcRange := self pcRangeForContext: (stack at: index).
					(methodCoder currentSourceText from: pcRange first to: pcRange last)
						attributes: {BlTextUnderlineAttribute new
									color: BrGlamorousColors errorBackgroundColor;
									beNotOverwritableByStyler} ].
			methodsCoder asCoderViewModel expandCoder: methodsCoder coders first ]
]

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

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
DebugSession >> gtViewLiveDebuggerFor: aView [
	<gtView>
	(self interruptedProcess isNil or: [ 
		self interruptedProcess isSuspended not or: [ 
			self interruptedContext isNil ] ]) ifTrue: [ ^ aView empty ].
	^ aView explicit
		title: 'Live debugger' translated;
		priority: 150;
		stencil: [ 
			| debuggerElement |
			debuggerElement := GtPharoDebuggerElement on: (GtPharoDebuggerElement  spanNewSessionFrom: self).
			debuggerElement constraintsDo: [ :c |
				c horizontal matchParent.
				c vertical matchParent ].
			debuggerElement ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
DebugSession >> gtViewSuspendedStackFor: aView [
	<gtView>
	(self interruptedProcess isNil or: [ self interruptedProcess isSuspended not ])
		ifTrue: [ ^ aView empty ].
	^ aView explicit
		title: 'Suspended stack' translated;
		priority: 108;
		stencil: [ | stack methodsCoder |
			self flag: 'Replace me with an implementation for a group of contexts!'.
			stack := self interruptedProcess suspendedContext stack.
			methodsCoder := GtPharoMethodsCoder
					forItems: (stack collect: [ :aContext | aContext compiledCode method ]).
			methodsCoder coders
				withIndexDo: [ :methodCoder :index | 
					| pcRange |
					pcRange := self pcRangeForContext: (stack at: index).
					(methodCoder currentSourceText from: pcRange first to: pcRange last)
						attributes: {BlTextUnderlineAttribute new
									color: BrGlamorousColors errorBackgroundColor;
									beNotOverwritableByStyler} ].
			methodsCoder asCoderViewModel expandCoder: methodsCoder coders first ]
]
