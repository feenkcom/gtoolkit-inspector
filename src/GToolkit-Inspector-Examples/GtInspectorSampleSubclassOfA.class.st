Class {
	#name : #GtInspectorSampleSubclassOfA,
	#superclass : #GtInspectorSampleA,
	#category : #'GToolkit-Inspector-Examples-Samples'
}

{ #category : #ui }
GtInspectorSampleSubclassOfA >> gtViewRemovedInSubclassFor: aView [
	<gtView>
	^ aView empty
]
