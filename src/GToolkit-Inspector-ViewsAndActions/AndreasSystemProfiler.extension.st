Extension { #name : #AndreasSystemProfiler }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
AndreasSystemProfiler >> gtMessagesTreeIn: aView [
	<gtView>
	^ aView forward
		title: 'Tree';
		object: [ tallyRoot ];
		view: #gtMessagesTreeIn:
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
AndreasSystemProfiler >> gtTextReportFor: aView [
	<gtView>
	^ aView textEditor
		title: 'Text report';
		aptitude: BrGlamorousCodeEditorAptitude;
		priority: 60;
		text: [ String streamContents: [:s | self report: s ] ]
]
