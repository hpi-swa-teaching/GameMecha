serialization
recoverPropertiesAfterSerialization

	super recoverPropertiesAfterSerialization.
	self width: self width * RealEstateAgent scaleFactor.
	self height: self height * RealEstateAgent scaleFactor