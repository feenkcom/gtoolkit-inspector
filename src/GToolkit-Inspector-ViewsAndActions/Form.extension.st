Extension { #name : #Form }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Form >> gtFormFor: aView [
	<gtView>  
	^ aView explicit
		title: 'Form';
		stencil: [ (BlFormElement fromForm: self) asScrollableElement ]
]
