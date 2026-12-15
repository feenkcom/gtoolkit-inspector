Extension { #name : #MemoryLogger }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
MemoryLogger >> gtGroupedFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Grouped';
		items: [ (self recordings  groupedBy: [ :each | each class ]) associations sort: [ :a :b | a key name < b key name ] ];
		updateWhen: Announcement in: [ self announcer ];
		column: 'Class' text: [ :each | each key asString ];
		column: 'Instances' 
			text: [ :each | each value size asString  ]
			width: 80;
		send: [ :anAssoc | 
			| aLogger |
			anAssoc value size = 1 
				ifTrue: [ 
					anAssoc value anyOne ]
				ifFalse: [ 
					aLogger := (self class withRecordings: anAssoc value).
					aLogger name: anAssoc key name, ' from ', self name.
					aLogger initializeInterestingSubscriptionsWith: interestingAnnouncements.
					aLogger ] ];
		actionUpdateButton
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
MemoryLogger >> gtInterestingAnnouncementsFor: aView [
	<gtView>
	interestingAnnouncements ifNil: [ ^ aView empty ].

	^ aView columnedList
		title: 'Interesting announcements' translated;
		priority: 60;
		items: [ interestingAnnouncements ifNil: [ #() ] ifNotNil: [ :v | v asArray ] ];
		column: '#'
			text: [ :_ :anIndex | anIndex ]
			width: 40;
		column: 'Name' translated text: [ :each | each yourself ];
		actionUpdateButton
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
MemoryLogger >> gtRecordingsFor: aView [
	<gtView>
	| aCollectionSize |
	aCollectionSize := 0.
	
	^ aView columnedList
		title: 'Recordings' translated;
		priority: 50;
		withMultipleSelection;
		items: [ | aCollection | 
			aCollection := self recordings reverse.
			aCollectionSize := aCollection size.
			aCollection ];
		updateWhen: Announcement in: [ self announcer ];
		column: 'Count' text: [ :_ :anIndex | aCollectionSize - anIndex + 1 ] width: 40;
		column: 'Timestamp' translated text: [ :each | each timestamp asString ];
		column: 'Process' translated text: [ :each | each processId asString ];
		column: 'Type' translated text: [ :each | each name ] weight: 2;
		column: 'Contents' translated 
			text: [ :each | String streamContents: [ :s | each printOneLineContentsOn: s ] ] weight: 2;
		actionUpdateButton;
		"This view is forwarded to quite a lot, 
		but the underlying MemoryLogger (which can display grouped messages) is probably not accessible.
		Provide an inspection button to view the MemoryLogger."
		actionButtonIcon: BrGlamorousVectorIcons inspect
			tooltip: 'Inspect MemoryLogger' 
			action: [ :aButton | aButton phlow spawnObject: self ];
		send: [ :aValue | aValue isCollection 
			ifTrue: [ self class withRecordings: aValue  ] 
			ifFalse: [ aValue ] ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
MemoryLogger >> gtResetActionFor: anAction [
	<gtAction>
	^ anAction button
		icon: BrGlamorousVectorIcons bin;
		tooltip: 'Reset logger';
		priority: 3;
		action: [ :aButton | self reset ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
MemoryLogger >> gtStartActionFor: anAction [
	<gtAction>
	^ anAction button
		icon: BrGlamorousVectorIcons play;
		tooltip: 'Start logger';
		priority: 1;
		action: [ :aButton | self start ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
MemoryLogger >> gtStopActionFor: anAction [
	<gtAction>
	^ anAction button
		icon: BrGlamorousVectorIcons stop;
		tooltip: 'Stop logger';
		priority: 2;
		action: [ :aButton | self stop ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
MemoryLogger class >> saveBlocGlobalLogger [
	"Collect detailed events for 10 seconds and then save the file"

	| semaphore |

	semaphore := Semaphore new.
	[ BlSpaceRenderSignal dontIgnore.
	BlTaskExecutionSignal clearIgnored.
	10 seconds wait.
	BlSpaceRenderSignal ignore.
	BlTaskExecutionSignal ignoreRepeatedTasks.
	semaphore signal ]
		forkAt: Processor userSchedulingPriority + 5 named: 'Bloc Global Logger'.
	semaphore wait.
	MemoryLoggerFileWriter save: self instance stonFile: 'bloclog.stgz' asFileReference
]
