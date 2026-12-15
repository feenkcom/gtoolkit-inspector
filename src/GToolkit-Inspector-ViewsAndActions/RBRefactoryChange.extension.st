Extension { #name : #RBRefactoryChange }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
RBRefactoryChange >> gtInspectorLabel [
	| label |
	label := BrLabel new.
	label
		text: self displayString;
		aptitude: BrGlamorousLabelAptitude;
		layout: BlLinearLayout vertical alignCenter;
		padding: (BlInsets all: 10).
	^ label
]
