Extension { #name : #MessageSend }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
MessageSend >> gtMethodFor: aView [ 
	<gtView>
	self selector ifNil: [ ^ aView empty ].
	^ aView explicit
		title: 'Method';
		stencil: [ 
			self receiver class classAndMethodFor: self selector
				do: [ :c :m | (GtPharoMethodCoder forMethod: m) asCoderViewModel expanded: true ]
				ifAbsent: [ BlElement new ] ].
			
]
