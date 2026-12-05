initialize-release
initializeCollider
	"Here we create the collider from a Game Mecha Collider asset. Note that the GitAssetloader should just be created once and cached (semi-) globally in your project. Assets 	can be added by going to Apps -> GitAssetBrowser. There you can add the assets. If you reuse assets often, it would also make sense to cache the colliders instead of loading 	them over and over again."
	
	"| colliderAsset assetLoader |
	assetLoader := GitAssetLoader for: 'GameMecha'.
	colliderAsset := assetLoader loadAsset: 'assets/collider/DemoGameColliderAsset.GMC'.
	self collider: (GMCollider newFromAsset: colliderAsset withOwner: self)"
	

	"Sadly, we can't use the above as an example here since it does not work with the way the gameMecha branch is loaded into the image. The example above requires cloning 	the gameMecha repo. It will work perfectly fine for your projects."
		
	"The following is a bandade solution to make the game playable when loading the branch via Metacello"

	self collider: (GMPrimitiveRectangleCollider new
		parent: self;
		width: self width;
		height: self height;
		yourself)