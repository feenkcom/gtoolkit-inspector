Class {
	#name : #BaselineOfGToolkitInspectorCore,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitInspectorCore
}

{ #category : #baseline }
BaselineOfGToolkitInspectorCore >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'Brick'
					with: [ spec repository: 'github://feenkcom/Brick:main/src' ];
				baseline: 'GToolkitPhlow'
					with: [ spec repository: 'github://feenkcom/gtoolkit-phlow:main/src' ];
				baseline: 'GToolkitPager'
					with: [ spec repository: 'github://feenkcom/gtoolkit-pager:main/src' ];
				baseline: 'Filewatcher'
					with: [ spec repository: 'github://feenkcom/filewatcher:main/src' ];
				baseline: 'GToolkitSpotter'
					with: [ spec repository: 'github://feenkcom/gtoolkit-spotter:main/src' ];
				baseline: 'GToolkitCompleter'
					with: [ spec repository: 'github://feenkcom/gtoolkit-completer:main/src' ];
				baseline: 'GToolkit4Pharo'
					with: [ spec repository: 'github://feenkcom/gt4pharo:main/src' ];
				baseline: 'GToolkitExamples'
					with: [ spec repository: 'github://feenkcom/gtoolkit-examples:main/src' ];
				baseline: 'Unicode'
					with: [ spec repository: 'github://feenkcom/pharo-unicode/src' ].

			spec
				package: 'GToolkit-Inspector'
				with: [ spec requires: #('Brick' 'GToolkitPhlow') ] ]
]
