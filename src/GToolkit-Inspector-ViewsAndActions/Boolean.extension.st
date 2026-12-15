Extension { #name : #Boolean }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Boolean >> gtColoredText [
	^ self printString asRopedText
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
Boolean >> gtLiveFor: aView [
	<gtView>
	^ aView explicit
		title: 'Live';
		stencil: [ | container |
			container := BlElement new.
			container
				layout: BlFrameLayout new;
				constraintsDo: [ :c | 
					c horizontal matchParent.
					c vertical matchParent ];
				addChild: (BlElement new
						aptitude: BrShadowAptitude new;
						background: container theme default contentBackground;
						constraintsDo: [ :c | 
							c frame horizontal alignCenter.
							c frame vertical alignCenter.
							c horizontal fitContent.
							c vertical fitContent ];
						layout: BlLinearLayout horizontal;
						addChild: (BlElement new
								background: (self
										ifTrue: [ container theme status successBackgroundColor ]
										ifFalse: [ container theme status errorBackgroundColor ]);
								constraintsDo: [ :c | 
									c vertical matchParent.
									c horizontal exact: 30 ]);
						addChild: (BrLabel new
								text: self asString;
								aptitude: BrGlamorousLabelAptitude;
								layout: BlLinearLayout vertical alignCenter;
								padding: (BlInsets all: 10))) ]
]
