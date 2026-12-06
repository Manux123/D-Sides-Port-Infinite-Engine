import openfl.display.Bitmap;

function postSoundTrayCreate(bg:Bitmap, backingBar:Bitmap, bars:Array<Bitmap>, graphicScale:Float) {
    bg.y -= 20;
    backingBar.x = -2;
    backingBar.y -= 25;
	for (bar in bars) {
		bar.x = -2;
        bar.y -= 25;
	}
}
