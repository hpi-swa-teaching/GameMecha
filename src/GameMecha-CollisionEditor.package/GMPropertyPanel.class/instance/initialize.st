initialize-release
initialize

	super initialize.
	self
		hResizing: #rigid;
		width: 200 px;
		vResizing: #rigid;
		height: 300 px;
		listDirection: #topToBottom;
		listCentering: #topLeft;
		cellPositioning: #topLeft;
		layoutPolicy: TableLayout new;
		actualMorph: (GMResizeContainer new
			center: 0 @ 0;
			content: (Morph new extent: 0 @ 0);
			yourself);
		color: Color transparent.
	self initializeInputFields.
	self initializePanel