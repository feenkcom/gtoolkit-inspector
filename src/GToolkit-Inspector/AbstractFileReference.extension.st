Extension { #name : #AbstractFileReference }

{ #category : #'*GToolkit-Inspector' }
AbstractFileReference >> gtChildren [
	self isDirectory ifFalse: [ ^ Array empty ].

	^ (self directories sorted: [:a :b | a basename < b basename ]) , 
		(self files sorted: [:a :b | a basename < b basename ]).
]

{ #category : #'*GToolkit-Inspector' }
AbstractFileReference >> gtSaveContents: newContents [
	| newFile |
	newFile := self , 'new'.
	newFile ensureDelete.
	newFile writeStreamDo: [ :stream | stream nextPutAll: newContents ].
	self ensureDelete.
	newFile renameTo: self basename.
	^ newFile
]
