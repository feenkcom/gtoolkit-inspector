Extension { #name : #TKTCommonQueueWorkerPool }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
TKTCommonQueueWorkerPool >> gtFailedTasksFor: aView [
	<gtView>
	failedTasks isEmptyOrNil
		ifTrue: [ ^ aView empty ].
	^ aView list
		title: 'Failed tasks';
		items: [ self failedTasks ];
		itemText: [ :anExecution | anExecution name ];
		actionButtonIcon: BrGlamorousVectorIcons bin
			tooltip: 'Remove failed tasks'
			action: [ :aButton :aTab | 
				failedTasks := OrderedCollection new.
				aTab viewContentElement phlow update ];
		actionUpdateButtonTooltip: 'Update failed tasks list'
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
TKTCommonQueueWorkerPool >> gtQueueFor: aView [
	<gtView>
	^ aView list
		title: 'Queue';
		priority: 90;
		items: [ self taskQueue itemArray reject: #isZombie thenCollect: #object ];
		itemText: [ :eachExecution | 
			[ eachExecution ifNotNil: [ :v | v name ] ]
				on: Error
				do: [ :ex | '(unknown name)' ] ];
		send: [ :eachExecution | eachExecution ifNotNil: [ :v | v task ] ]
]
