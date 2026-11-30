Class {
	#name : #GtActionCreatorExamples,
	#superclass : #Object,
	#category : #'GToolkit-Inspector-Examples'
}

{ #category : #examples }
GtActionCreatorExamples >> actionBlockArgumentAvoidsVariables [
	"The argument of the action block is not named like a temporary of the action source or an instance variable of the class (Symbols)"

	<gtExample>
	<return: #ByteString>
	| source |
	source := (GtActionCreator actionCreatorForSource: '| button | button := 3. button + 1' in: Object)
			actionBlockSource.
	self assert: (source beginsWith: '[ :button1 |').
	self
		assert: ((GtActionCreator actionCreatorForSource: '42' in: BlMouseDragState) actionBlockSource
				beginsWith: '[ :button1 |').
	^ source
]

{ #category : #'as yet unclassified' }
GtActionCreatorExamples >> createActionExample [
	<gtExample>
	| creator pattern |
	creator := GtActionCreator
			actionCreatorForSource: 'self primeFactors'
			in: Integer.
	pattern := RBPatternParser
			parseMethod: 'gtPrimeFactorsFor: `var <gtAction> ^`var button icon: `@icon; tooltip: `@tooltip; action: [:button | button phlow spawnObject: self primeFactors]'.
	self
		assert: (pattern match: (RBParser parseMethod: creator source) inContext: Dictionary new).

	^ creator
]
