Class {
	#name : #BaselineOfGToolkitInspectorCore,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitInspectorCore
}

{ #category : #baseline }
BaselineOfGToolkitInspectorCore >> baseline: spec [
	<baseline>
	spec for: #'common' do: [
		spec
			baseline: 'Brick' with: [
				spec repository: 'github://feenkcom/Brick:v0.9.232/src' ].
		spec
			baseline: 'GToolkitPhlow' with: [
				spec repository: 'github://feenkcom/gtoolkit-phlow:v0.9.275/src' ].

		spec package: 'GToolkit-Inspector' with: [
			spec requires: #(#Brick #GToolkitPhlow) ].
	]
]
