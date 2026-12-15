Extension { #name : #Warning }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Warning >> gtMessageTextFor: aView [
	<gtView>
	<gtExceptionView>
	<gtEmbeddedDebuggerView>
	^ super gtMessageTextFor: aView
]
