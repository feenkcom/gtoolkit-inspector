Extension { #name : #Class }

{ #category : #'*GToolkit-Inspector' }
Class >> itOrItsSuperclassesDefineGTViews [
	"Says whether this class or its superclasses define a dedicated gtView.
	ProtoObject and Object are excluded because they are too generic"
	^ self withAllSuperclasses \ { ProtoObject . Object } anySatisfy: [ :c | 
		(Pragma allNamed: #gtView in: c) notEmpty ]
]
