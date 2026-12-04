deserialization
calculatePropertiesAfterDeserialization

	super calculatePropertiesAfterDeserialization.
	self width: self width * RealEstateAgent scaleFactor.
	self height: self height * RealEstateAgent scaleFactor