Extension { #name : #Object }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Object >> gtLiveFor: aView [
	"I am a utility method that can be useful for polymorphic purposes"
	^ self gtPrintFor: aView
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Object >> gtPrintFor: aView [
	<gtView>
	^ aView textEditor
		title: 'Print';
		priority: 110;
		aptitude: BrGlamorousCodeEditorAptitude;
		text: [ self printString asRopedText ];
		actionUpdateButton
]
