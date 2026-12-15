Extension { #name : #MessageTally }

{ #category : #'*GToolkit-Inspector' }
MessageTally >> addReceiver: aMessageTally [
	receivers := receivers copyWith: aMessageTally
]

{ #category : #'*GToolkit-Inspector' }
MessageTally >> applyFilter: aGtMessageTallyFilter [
	^ aGtMessageTallyFilter filter: self
]

{ #category : #'*GToolkit-Inspector' }
MessageTally >> changeToOuterMethod [
	method := method method
]

{ #category : #'*GToolkit-Inspector' }
MessageTally >> children [
	^ self sonsOver: 0
]

{ #category : #'*GToolkit-Inspector' }
MessageTally >> displayIdentifierOn: aStream [
	<gtPharoPatch: #Pharo>
	
	class displayStringOn: aStream.
	self method methodClass ~~ class 
		ifTrue: [ aStream nextPut: $(; print: self method methodClass; nextPut: $) ].
	aStream 
		nextPutAll: '>>';
		store: self method selector
]

{ #category : #'*GToolkit-Inspector' }
MessageTally >> filterCopy [
	^ self copy filterPostCopy
]

{ #category : #'*GToolkit-Inspector' }
MessageTally >> filterPostCopy [
	receivers := Array new: 0.
	senders := nil
]

{ #category : #'*GToolkit-Inspector' }
MessageTally >> gtDisplayIdentifierOn: aStream [
	class displayStringOn: aStream.
	self method methodClass ~~ class 
		ifTrue: [ aStream nextPut: $(; print: self method methodClass; nextPut: $) ].
	aStream 
		nextPutAll: '>>';
		store: self method selector
]

{ #category : #'*GToolkit-Inspector' }
MessageTally >> gtTextReport [
	^ String streamContents: [ :stream | self report: stream ]
]

{ #category : #'*GToolkit-Inspector' }
MessageTally >> localTally [
	^ self children 
		inject: self tally
		into: [ :diff :each | diff - each tally ]
]

{ #category : #'*GToolkit-Inspector' }
MessageTally >> localTime [
	^ self children
		inject: self time 
		into: [ :diff :each | diff - each time ]
]

{ #category : #'*GToolkit-Inspector' }
MessageTally class >> on: aBlock [

	"This utility method constructs a tally object and returns it without
	triggering the construction of the default report"

	^ MessageTally new
		  spyEvery: 1 on: aBlock;
		  yourself
]

{ #category : #'*GToolkit-Inspector' }
MessageTally >> package [
	^ method package
]

{ #category : #'*GToolkit-Inspector' }
MessageTally >> setMethod: aCompiledMethod [
	method := aCompiledMethod
]
