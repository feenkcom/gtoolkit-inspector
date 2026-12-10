"
Examples of {{gtClass:GtInspectorEmbeddedPlayground}}.
"
Class {
	#name : #GtInspectorEmbeddedPlaygroundExamples,
	#superclass : #Object,
	#category : #'GToolkit-Inspector-Examples'
}

{ #category : #examples }
GtInspectorEmbeddedPlaygroundExamples >> createdElementIsCollapsedPlayground [
	<gtExample>
	<return: #BlElement>
	| anElement |
	anElement := GtInspectorEmbeddedPlayground new createElement.
	self
		assert: anElement class
		equals: (GtInspector environment at: GtInspector embeddedPlaygroundName).
	self assert: anElement isCollapsed.
	^ anElement
]

{ #category : #examples }
GtInspectorEmbeddedPlaygroundExamples >> currentIsInspectorPlayground [
	<gtExample>
	<return: #GtInspectorEmbeddedPlayground>
	| aPlayground |
	aPlayground := GtPhlowEmbeddedPlayground current.
	self assert: aPlayground class equals: GtInspectorEmbeddedPlayground.
	^ aPlayground
]

{ #category : #examples }
GtInspectorEmbeddedPlaygroundExamples >> updateSetsObjectHolder [
	<gtExample>
	<return: #BlElement>
	| anElement anObject |
	anObject := Object new.
	anElement := GtInspectorEmbeddedPlayground new createElement.
	GtInspectorEmbeddedPlayground new updateElement: anElement forObject: anObject.
	self assert: anElement objectHolder object == anObject.
	^ anElement
]
