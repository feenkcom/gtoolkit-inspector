Extension { #name : #MCOrganizationDefinition }

{ #category : #'*GToolkit-Inspector-ViewsAndActions' }
MCOrganizationDefinition >> gtViewCategoriesIn: aView [
	<gtView>
	^ aView list
		title: 'Categories';
		priority: 20;
		items: [ self categories ]
]
