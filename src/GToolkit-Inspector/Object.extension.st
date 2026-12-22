Extension { #name : #Object }

{ #category : #'*GToolkit-Inspector' }
Object >> gtDisplayString [
    "This offers a means to customize how the object is shown in the GlamorousToolkit UI.
    Do not override this method. Override gtDisplayOn: instead"

    self gtDisplayStringLimitedTo: 1000
]

{ #category : #'*GToolkit-Inspector' }
Object >> gtDisplayStringLimitedTo: limit [
    "This offers a means to customize how the object is shown in the GlamorousToolkit UI.
    Do not override this method. Override gtDisplayOn: instead"

    | limitedString |
    limitedString := String streamContents: [:s | self gtDisplayOn: s] limitedTo: limit.
    limitedString size < limit ifTrue: [^ limitedString].
    ^ limitedString , ' ...'
]

{ #category : #'*GToolkit-Inspector' }
Object >> gtDisplayText [
	^ [ self gtDisplayString asRopedText ]
		on: Error 
		do: [ :e | e printString asRopedText foreground: Color red ]
]

{ #category : #'*GToolkit-Inspector' }
Object >> gtInspectorIcon [
	^ self iconOrThumbnailOfSize: 16
]

{ #category : #'*GToolkit-Inspector' }
Object >> gtInspectorVariableValuePairs [
	"This is a helper method that returns a collection of 
		variable_name -> value
	for the current object.
	Subclasses can override it to specialize what appears in the variables presentation"
	| bindings |
	bindings := OrderedCollection new.
	self gtInspectorVariableNodesIn: bindings.
	^ bindings collect: [ :aNode | aNode key -> aNode value ]
]

{ #category : #'*GToolkit-Inspector' }
Object >> gtSystemIconName [
	^ self systemIconName
]
