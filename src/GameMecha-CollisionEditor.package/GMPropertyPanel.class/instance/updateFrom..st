event handling
updateFrom: aMorph
	
	aMorph isNil ifTrue: [
		self xPosInputField contents: ''.
		self yPosInputField contents: ''.
		self xSizeInputField contents: ''.
		self ySizeInputField contents: ''.
		self rotationInputField contents: ''.
		^ self].
	
	self actualMorph: aMorph.
	self xPosInputField contents: (self actualMorph center x / RealEstateAgent scaleFactor) rounded printString.
	self yPosInputField contents: (self actualMorph center y / RealEstateAgent scaleFactor) rounded printString.
	self xSizeInputField contents: (self actualMorph content width / RealEstateAgent scaleFactor) rounded printString.
	self ySizeInputField contents: (self actualMorph content height / RealEstateAgent scaleFactor) rounded printString.
	self rotationInputField contents: self actualMorph rotation radiansToDegrees ceiling printString.
	
	