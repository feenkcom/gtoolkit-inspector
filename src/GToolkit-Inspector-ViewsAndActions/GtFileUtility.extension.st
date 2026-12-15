Extension { #name : #GtFileUtility }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtFileUtility class >> imageElementFromFileReference: aFileReference [
	"It returns a text editor if an unsupported image"
	<return: #BlElement> 
	| image buffer |

	aFileReference exists ifFalse: [^ BlElement new asPannableElement].
	image := aFileReference fileSystem isDiskFileSystem ifTrue: 
		[ BrAsyncFileWidget new file: aFileReference ]
	ifFalse: 
		[ buffer := aFileReference binaryReadStreamDo: [ :s | s upToEnd ].
		BlSpartaBufferedImageElement buffer: buffer ].
	
	^ image
		constraintsDo: [ :c |
					c vertical matchParent.
					c horizontal matchParent. ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
GtFileUtility class >> imageFromFromFileReference: aFileReference [
	<return: #Form> 
	| buffer |

	buffer := aFileReference binaryReadStreamDo: [ :s | s upToEnd ].
	^ (SkiaImage 
		fromBuffer: buffer 
		start: 0 
		end: buffer size - 1) asForm
]
