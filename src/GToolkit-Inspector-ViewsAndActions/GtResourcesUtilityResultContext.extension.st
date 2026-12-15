Extension { #name : #GtResourcesUtilityResultContext }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtResourcesUtilityResultContext >> gtLocationFor: aView [
	<gtView>
	self location ifNil: [ ^ aView empty ].
	^ (self location gtLocationFor: aView)
		priority: 2;
		title: 'Searched location'
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtResourcesUtilityResultContext >> gtPathFor: aView [
	<gtView>
	self result ifNil: [ ^ aView empty ].
	^ (self result gtPathFor: aView)
		priority: 1
]
