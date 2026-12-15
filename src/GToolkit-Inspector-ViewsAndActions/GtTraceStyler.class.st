Class {
	#name : #GtTraceStyler,
	#superclass : #BlTextStyler,
	#category : #'GToolkit-Inspector-ViewsAndActions-Convenience and Utilities'
}

{ #category : #private }
GtTraceStyler >> classParser [
	^ #word asPParser plus token , ' class' asPParser optional
		, ('(' asPParser , #word asPParser plus token , ')' asPParser) optional
]
