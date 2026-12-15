"
Please describe the package using the class comment of the included manifest class. The manifest class also includes other additional metadata for the package. These meta data are used by other tools such as the SmalllintManifestChecker and the critics Browser
"
Class {
	#name : #ManifestGToolkitInspectorExamples,
	#superclass : #PackageManifest,
	#category : #'GToolkit-Inspector-Examples-Manifest'
}

{ #category : #dependencies }
ManifestGToolkitInspectorExamples class >> mustOnlyDependOn [
	^ {
		'Beacon-Signals'.
		'Bloc'.
		'Bloc-Scripter'.
		'Bloc-Text-Elements'.
		'Brick'.
		'Collections-Sequenceable'.
		'Collections-Strings'.
		'Colors'.
		'GToolkit-Inspector'.
		'GToolkit-Inspector-ViewsAndActions'.
		'GToolkit-Phlow'.
		'Kernel'.
	}
]

{ #category : #testing }
ManifestGToolkitInspectorExamples class >> shouldValidateBaseline [
	^ true
]
