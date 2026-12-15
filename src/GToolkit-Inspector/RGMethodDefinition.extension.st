Extension { #name : #RGMethodDefinition }

{ #category : #'*GToolkit-Inspector' }
RGMethodDefinition >> gtDefaultInspectorTool [
	^ GtPhlowCompositeTool new
		addTool: (GtMethodDefinitionPhlowTool forMethodDefinition: self);
		addTool: super gtDefaultInspectorTool
]
