"
I provide the Lepiter inspector playground as the playground embedded in a multiple views tool content element. See {{gtMethod:GtPhlowEmbeddedPlayground class>>#inspectorPlayground}}.
"
Class {
	#name : #GtInspectorEmbeddedPlayground,
	#superclass : #GtPhlowEmbeddedPlayground,
	#category : #'GToolkit-Inspector'
}

{ #category : #api }
GtInspectorEmbeddedPlayground >> createElement [
	| aPlaygroundElement |
	aPlaygroundElement := (GtInspector environment
			at: GtInspector embeddedPlaygroundName) new.
	aPlaygroundElement collapse.
	^ aPlaygroundElement
]

{ #category : #api }
GtInspectorEmbeddedPlayground >> updateElement: aPlaygroundElement forObject: anObject [
	aPlaygroundElement objectHolder: (GtInspectorObject new object: anObject)
]
