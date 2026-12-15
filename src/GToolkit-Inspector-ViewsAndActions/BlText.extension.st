Extension { #name : #BlText }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlText >> gtStringFor: aView [
	<gtView>
	^ self asString 
			ifEmpty: [ aView empty ]
			ifNotEmpty: [ :aString | (aString gtLiveFor: aView) title: 'String' ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlText >> gtTextFor: aView [
	<gtView>
	^ aView textEditor
		title: 'Text';
		text: self;
		priority: 10
]
