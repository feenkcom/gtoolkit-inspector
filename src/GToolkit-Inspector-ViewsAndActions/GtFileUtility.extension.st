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
