Extension { #name : #ChangeRecord }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ChangeRecord >> gtSourceFor: aView [
	<gtView>
	^ aView textEditor 
		title: 'Source';
		priority: 5;
		aptitude: BrGlamorousCodeEditorAptitude;
		styler: (BrRBTextStyler new
			 classOrMetaClass: self methodClass);
		text: [self sourceCode]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ChangeRecord >> gtViewDiffWithInImageCodeFor: aView [
	<gtView>
	
	^ aView explicit 
		title: 'Diff (current)';
		priority: 10;
		stencil: [ 
			| change styler |

			change := GtDiffBuilder
				computeDifferencesFrom: self sourceCode 
				to: self currentSourceCodeInImage
				using: GtSmaCCDiffSplitter forPharo.
				
			styler := GtCodeDiffRBTextStyler new.

			GtDiffElementWithLabelStencil new
				fromLabelText: 'Version';
				toLabelText: 'Image';
				change: change;
				styler: styler ] 
]
