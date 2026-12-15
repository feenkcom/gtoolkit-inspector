Extension { #name : #TBlDevScripterActionStep }

{ #category : #'*GToolkit-Inspector' }
TBlDevScripterActionStep >> inspectorStep [
	<scripterActionStep>
	^ self
		addStep: (GtInspectorStep new
				label: 'Inspector';
				referenceSender;
				onParentStepTarget: self)
]
