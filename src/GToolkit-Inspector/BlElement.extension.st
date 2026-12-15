Extension { #name : #BlElement }

{ #category : #'*GToolkit-Inspector' }
BlElement >> gtCreateViewSourceFor: aGtViewCreator [
	<gtViewCreator>
	| template bindings |
	 
	template := '{viewSelector} aView
	<gtView>
	{optionalNilCheck}
	^ aView explicit
		title: ''{viewTitle}'';
		stencil: [ {objectSource} ]'.
	
	bindings := {
			'viewSelector' -> aGtViewCreator newSelector.
			'optionalNilCheck' -> (aGtViewCreator variable
				ifNil: [ '' ]
				ifNotNil: [ :aVariable | aVariable, ' ifNil: [ ^aView empty ].'] ).
			'viewTitle' -> aGtViewCreator title.
			'objectSource' -> aGtViewCreator objectSource
		} asDictionary.
		
	aGtViewCreator
		source: (template format: bindings)
]

{ #category : #'*GToolkit-Inspector' }
BlElement >> gtPreviewElement [
	^ GtInspectorPreviewElement new previewedElement: self
]

{ #category : #'*GToolkit-Inspector' }
BlElement >> gtPreviewThumbnailFor: anElement [
	^ BrAsyncWidget new
		layout: BlFrameLayout new;
		margin: (BlInsets all: 10);
		size: 50 @ 20;
		stencil: [ | form |
			form := anElement asSpartaForm.
			BrButton new
				icon: (BlElement new
						size: 50 @ 20;
						addChild: form asElement asScalableElement);
				label: 'Slides';
				aptitude: BrGlamorousButtonWithIconAptitude - BrGlamorousButtonWithLabelTooltipAptitude2
						+ (BrGlamorousWithExplicitDropdownAptitude
								handle: [ BrButton new
										aptitude: BrGlamorousButtonWithIconAptitude - BrGlamorousButtonWithLabelTooltipAptitude2
												- BrGlamorousButtonExteriorAptitude;
										icon: (BlElement new
												size: 50 @ 20;
												addChild: form asElement asScalableElement) ]
								content: [ form asElement ]);
				constraintsDo: [ :c | c linear horizontal alignRight ] ]
]
