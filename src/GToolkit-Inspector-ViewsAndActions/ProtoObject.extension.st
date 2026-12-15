Extension { #name : #ProtoObject }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ProtoObject >> gtActionCopyClassNameInspectFor: anAction [
	<gtAction>
	^ anAction button
		priority: 80;
		target: GtPhlowObjectContextMenuTarget;
		icon: BrGlamorousVectorIcons clipboard;
		tooltip: 'Copy class name';
		menuItemGroup: BrMenuItemGroupConfiguration editing;
		menuItemPreview: self class instanceSide name;
		action: [ :aButton |
			Clipboard clipboardText: self class instanceSide name ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ProtoObject >> gtActionCopyDisplayTextInspectFor: anAction [
	<gtAction>
	^ anAction button
		priority: 85;
		target: GtPhlowObjectContextMenuTarget;
		icon: BrGlamorousVectorIcons clipboard;
		tooltip: 'Copy display text';
		menuItemGroup: BrMenuItemGroupConfiguration editing;
		menuItemPreview: [ self gtDisplayText ];
		action: [ :aButton |
			Clipboard clipboardText: self gtDisplayText ]
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ProtoObject >> gtActionInspectFor: anAction [
	<gtAction>
	^ anAction button
		priority: 76;
		target: GtPhlowObjectContextMenuTarget;
		icon: BrGlamorousVectorIcons inspect;
		tooltip: 'Inspect current object';
		id: GtInspectorInspectButtonId;
		menuItemGroup: BrMenuItemGroupConfiguration navigation;
		menuItemPreview: self gtDisplayText;
		action: [ :aButton |
			aButton phlow spawnObject: self ];
		primaryModifierAction: [ :aButton |
			BlSpace new
				withCommonSettings;
				objectInPager: self;
				showFrom: aButton ]
			mouseCursor: BlCopyCursor new
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ProtoObject >> gtActionObjectDropdownFor: anAction [
	<gtAction>
	^ anAction dropdown
		priority: 120;
		target: GtPhlowObjectActionTarget;
		id: GtInspectorDropdownButtonId;
		tooltip: 'Display object related actions';
		icon: BrGlamorousVectorIcons hamburger;
		menuItemsForObject: self fromTarget: GtPhlowObjectContextMenuTarget
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ProtoObject >> gtIcon [
	^ BrGlamorousVectorIcons empty
]

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
ProtoObject >> gtInspectorVariableNodesIn: aCollection [
	 self class allSlots do: [ :slot | 
	 	aCollection add: (GtInspectorProtoObjectNode 
	 		hostObject: self  index: slot index slotName: slot name) ]
]
