Extension { #name : #SignalLogger }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
SignalLogger class >> startBlocGlobalLogger [

	BlSpaceRenderSignal ignore.
	BlTaskExecutionSignal ignoreRepeatedTasks.
	self startSingleGlobalLogger.

]
