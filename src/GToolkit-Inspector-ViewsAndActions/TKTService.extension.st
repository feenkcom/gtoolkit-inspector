Extension { #name : #TKTService }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
TKTService >> gtActionStartFor: anAction [
	<gtAction>
	self isRunning ifTrue: [ ^ anAction noAction ].
	^ anAction button
		priority: 4;
		label: 'Start';
		icon: BrGlamorousVectorIcons play;
		action: [ self launch ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
TKTService >> gtActionStopFor: anAction [
	<gtAction>
	self isRunning ifFalse: [ ^ anAction noAction ].
	^ anAction button
		priority: 5;
		label: 'Stop';
		icon: BrGlamorousVectorIcons cancel;
		action: [ self stop ]
]
