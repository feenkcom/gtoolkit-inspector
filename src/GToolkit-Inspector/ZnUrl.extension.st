Extension { #name : #ZnUrl }

{ #category : #'*GToolkit-Inspector' }
ZnUrl >> newLabel: label withLegend: legend primary: primary [
	| container largeLabel smallLabel center |
	container := BlElement new
			layout: BlLinearLayout vertical;
			margin: (BlInsets top: 10);
			constraintsDo: [ :c | 
				c horizontal fitContent.
				c vertical fitContent ].
	largeLabel := BrLabel new
			aptitude: (BrGlamorousLabelAptitude new
					perform: (primary ifTrue: #yourself ifFalse: #thin);
					foreground: (primary ifTrue: [ Color black ] ifFalse: [ Color gray ]);
					fontSize: 24);
			text: label.
	container addChild: largeLabel.
	legend
		ifNotNil: [ smallLabel := BrLabel new
					aptitude: (BrGlamorousLabelAptitude new 
							foreground: Color black;
							fontSize: 10);
					text: legend;
					constraintsDo: [ :c | 
						c horizontal fitContent.
						c vertical fitContent ].
			center := BlElement new
					constraintsDo: [ :c | 
						c horizontal matchParent.
						c vertical matchParent ];
					background: Color veryVeryLightGray lighter;
					border: (BlBorder paint: Color transparent width: 2);
					layout: BlLinearLayout new alignCenter.
			center addChild: smallLabel.
			container addChild: center ].
	^ container
]
