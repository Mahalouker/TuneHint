import Toybox.Lang;
import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Math;
using Rez.Drawables as Draw;

// Function that draws sloping quaver and semiquaver beams
function beams(
    beamPosArray as Array<Number>, stemPosArray as Array<Number>, i as Number, j as Number, increasing as Boolean,
    xPosArray as Array<Number>, noteLengthArray as Array<Float>, dc as Dc, upstem as Boolean
) as Boolean {

    // Initialize beamPosArray endpoints
    beamPosArray[i] = stemPosArray[i];
    beamPosArray[j-1] = stemPosArray[j-1];
    
    var incVar = 1; // increasing
    if (!increasing) {
        incVar = -1; // decreasing
    }
    var steVar = 1; // upstem
    if (!upstem) {
        steVar = -1; // downstem
    }

    // Bring 'far-apart' beam endpoints closer
    if ( incVar * (beamPosArray[i] - beamPosArray[j-1]) > 24) {
        if (incVar * steVar == 1) {
            beamPosArray[i] = beamPosArray[j-1] + steVar * 24;
        } else { // equals -1
            beamPosArray[j-1] = beamPosArray[i] + steVar * 24;
        }
    }


    // Set gradient of beam lines, then calculate beam shift upwards
    var m = (beamPosArray[j-1].toFloat() - beamPosArray[i].toFloat())/(xPosArray[j-1].toFloat() - xPosArray[i].toFloat());
    var beamShift = 0;
    for (var l = i + 1; l <= j - 2; l++) {
        beamPosArray[l] = Math.round((beamPosArray[i] + m * (xPosArray[l] - xPosArray[i]))).toNumber();
        if ( steVar * (beamPosArray[l] - stemPosArray[l]) > beamShift ) {
            beamShift = steVar * (beamPosArray[l] - stemPosArray[l]);
        }
    }

    // Shift all stems and the beam and draw
    var xShift = 5 + 5 * steVar;
    for (var l = i; l < j; l++) {
        beamPosArray[l] -= steVar * beamShift;
        dc.drawBitmap(xPosArray[l] + xShift, beamPosArray[l] + 20, WatchUi.loadResource(Draw.Stem) as Graphics.BitmapType);
        if (steVar * (stemPosArray[l] - beamPosArray[l]) > 39) {
            dc.drawBitmap(xPosArray[l] + xShift, beamPosArray[l] + 59, WatchUi.loadResource(Draw.Stem) as Graphics.BitmapType);
        }
    }

    if (!increasing) {
        incVar = 0; // decreasing
    }
    if (!upstem) {
        steVar = 0; // downstem
    }
    
    // Draw quaver beams
    xShift = 11 * steVar - (2 * steVar - 1) * incVar;
    var yShift = 52 - 32 * steVar;
    for (var yDelta = 0; yDelta < 7; yDelta++) {
        dc.drawLine(xPosArray[i] + xShift, beamPosArray[i] + yShift + yDelta, xPosArray[j-1] + xShift, beamPosArray[j-1] + yShift + yDelta);
    }

    // Check and draw semiquaver beams if required
    yShift = 43 - 14 * steVar;
    // FIRST NOTE
    if (noteLengthArray[i] == 0.0625.toFloat()) { // first note is semiquaver
        if (noteLengthArray[i+1] != 0.0625.toFloat()) { // next note is not semiquaver
            for (var yDelta = 0; yDelta < 7; yDelta++) {
                dc.drawLine(xPosArray[i] + xShift, beamPosArray[i] + yShift + yDelta,
                    (xPosArray[i] + xPosArray[i+1])/2 + xShift, (beamPosArray[i] + beamPosArray[i+1])/2 + yShift + yDelta);
            }
        } // else do nothing - next iteration will take care of beaming
    }

    // MIDDLE NOTES
    for (var l = i+1; l <= j-2; l++) {
        if (noteLengthArray[l] == 0.0625.toFloat()) { // current note is semiquaver
            if (noteLengthArray[l-1] == 0.0625.toFloat()) { // previous note is semiquaver
                for (var yDelta = 0; yDelta < 7; yDelta++) {
                    dc.drawLine(xPosArray[l-1] + xShift, beamPosArray[l-1] + yShift + yDelta,
                        xPosArray[l] + xShift, beamPosArray[l] + yShift + yDelta);
                }
            } else { // previous note is not semiquaver
                if (noteLengthArray[l+1] != 0.0625.toFloat()) { // next note is not semiquaver
                    for (var yDelta = 0; yDelta < 7; yDelta++) {
                        dc.drawLine((xPosArray[l-1] + xPosArray[l])/2 + xShift, (beamPosArray[l-1] + beamPosArray[l])/2 + yShift + yDelta,
                            xPosArray[l] + xShift, beamPosArray[l] + yShift + yDelta);
                    }
                } // else do nothing - next iteration will take care of beaming
            }
        }
    }

    // LAST NOTE
    if (noteLengthArray[j-1] == 0.0625.toFloat()) { // last note is semiquaver
        if (noteLengthArray[j-2] == 0.0625.toFloat()) { // penultimate note is semiquaver
            for (var yDelta = 0; yDelta < 7; yDelta++) {
                dc.drawLine(xPosArray[j-2] + xShift, beamPosArray[j-2] + yShift + yDelta,
                    xPosArray[j-1] + xShift, beamPosArray[j-1] + yShift + yDelta);
            }

        } else { // penultimate note is not semiquaver
            for (var yDelta = 0; yDelta < 7; yDelta++) {
                dc.drawLine((xPosArray[j-2] + xPosArray[j-1])/2 + xShift, (beamPosArray[j-2] + beamPosArray[j-1])/2 + yShift + yDelta,
                    xPosArray[j-1] + xShift, beamPosArray[j-1] + yShift + yDelta);
            }
        }
    } // else do nothing - last note is not semiquaver

    return true;
}