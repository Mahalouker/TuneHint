import Toybox.Lang;
import Toybox.Graphics;
import Toybox.WatchUi;
using Rez.Drawables as Draw;

// Function that draws horizontal quaver and semiquaver beams
function beamsHor(
    stemPosArray as Array<Number>, i as Number, j as Number,
    xPosArray as Array<Number>, noteLengthArray as Array<Float>, dc as Dc, upstem as Boolean
) as Boolean {

    var steVar = 1; // upstem
    if (!upstem) {
        steVar = -1; // downstem
    }

    // Find position of most 'extreme' stem
    var stemPosExt = stemPosArray[i];
    var l = i + 1;
    while (l < j) {
        if (steVar * stemPosArray[l] < steVar * stemPosExt) {
            stemPosExt = stemPosArray[l];
        }
        l++;
    }

    // Extend stems further if necessary
    var xShift = 5 + 5 * steVar;
    l = i;
    while (l < j) {
        dc.drawBitmap(xPosArray[l] + xShift, stemPosExt + 20, WatchUi.loadResource(Draw.Stem) as Graphics.BitmapType);
        if (steVar * (stemPosArray[l] - stemPosExt) > 39) {
            dc.drawBitmap(xPosArray[l] + xShift, stemPosExt + 20 + 39 * steVar, WatchUi.loadResource(Draw.Stem) as Graphics.BitmapType);
        }
        l++;
    }

    

    // Draw quaver beams
    if (!upstem) {
        steVar = 0; // downstem
    }
    var yShift = 52 - 32 * steVar;
    for (var yDelta = 0; yDelta < 7; yDelta++) {
        dc.drawLine(xPosArray[i] + xShift, stemPosExt + yShift + yDelta, xPosArray[j-1] + xShift, stemPosExt + yShift + yDelta);
    }

     // Check and draw semiquaver beams if required
     yShift = 43 - 14 * steVar;
    // FIRST NOTE
    if (noteLengthArray[i] == 0.0625.toFloat()) { // first note is semiquaver
        if (noteLengthArray[i+1] != 0.0625.toFloat()) { // next note is not semiquaver
            for (var yDelta = 0; yDelta < 7; yDelta++) {
                dc.drawLine(xPosArray[i] + xShift, stemPosExt + yShift + yDelta,
                    (xPosArray[i] + xPosArray[i+1])/2 + xShift, stemPosExt + yShift + yDelta);
            }
        }
    }
    
    
    // MIDDLE NOTES
    for (l = i+1; l <= j-2; l++) {
        if (noteLengthArray[l] == 0.0625.toFloat()) { // current note is semiquaver
            if (noteLengthArray[l-1] == 0.0625.toFloat()) { // previous note is semiquaver
                for (var yDelta = 0; yDelta < 7; yDelta++) {
                    dc.drawLine(xPosArray[l-1] + xShift, stemPosExt + yShift + yDelta,
                        xPosArray[l] + xShift, stemPosExt + yShift + yDelta);
                }
            } else { // previous note is not semiquaver
                if (noteLengthArray[l+1] != 0.0625.toFloat()) { // next note is not semiquaver
                    for (var yDelta = 0; yDelta < 7; yDelta++) {
                        dc.drawLine((xPosArray[l-1] + xPosArray[l])/2 + xShift, stemPosExt + yShift + yDelta,
                            xPosArray[l] + xShift, stemPosExt + yShift + yDelta);
                    }
                } // else do nothing - next iteration will take care of this
            }
        }
    }
    
    // LAST NOTE
    if (noteLengthArray[j-1] == 0.0625.toFloat()) { // last note is semiquaver
        if (noteLengthArray[j-2] == 0.0625.toFloat()) { // penultimate note is semiquaver
            for (var yDelta = 0; yDelta < 7; yDelta++) {
                dc.drawLine(xPosArray[j-2] + xShift, stemPosExt + yShift + yDelta,
                    xPosArray[j-1] + xShift, stemPosExt + yShift + yDelta);
            }
        } else { // penultimate note is not semiquaver
            for (var yDelta = 0; yDelta < 7; yDelta++) {
                dc.drawLine((xPosArray[j-2] + xPosArray[j-1])/2 + xShift, stemPosExt + yShift + yDelta,
                    xPosArray[j-1] + xShift, stemPosExt + yShift + yDelta);
            }
        }
    } // else do nothing - last note is not semiquaver

    return true;
}