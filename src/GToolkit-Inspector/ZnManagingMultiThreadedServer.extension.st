Extension { #name : #ZnManagingMultiThreadedServer }

{ #category : #'*GToolkit-Inspector' }
ZnManagingMultiThreadedServer >> gtOverview [
	^ {
		{ 'running' . self isRunning . process }.
		{ 'listening' . self isListening . serverSocket }.
		{ 'port' . self port }.
		{ 'local url' . self localUrl }.
		{ 'delegate' . self delegate }.
		{ 'log level' . logLevel }
	}
]
