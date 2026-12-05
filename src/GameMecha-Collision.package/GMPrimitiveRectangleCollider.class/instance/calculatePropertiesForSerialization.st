serialization
calculatePropertiesForSerialization

	super calculatePropertiesForSerialization.
	self width: self width / RealEstateAgent scaleFactor.
	self height: self height / RealEstateAgent scaleFactor