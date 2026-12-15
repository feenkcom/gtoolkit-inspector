Extension { #name : #BlTextParagraphSegment }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
BlTextParagraphSegment >> gtMetricsFor: aView [
	<gtView>

	^ (self metrics gtItemsFor: aView)
			title: 'Metrics'
]
