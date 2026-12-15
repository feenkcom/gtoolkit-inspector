Extension { #name : #TKTWatchDog }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
TKTWatchDog >> gtFailedTasksFor: aView [
	<gtView>
	^ self pool 
		ifNil: [ aView empty ] 
		ifNotNil: [ :aPool | aPool gtFailedTasksFor: aView ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
TKTWatchDog >> gtQueueFor: aView [
	<gtView>
	^ self pool 
		ifNil: [ aView empty ] 
		ifNotNil: [ :aPool | aPool gtQueueFor: aView ]
]
