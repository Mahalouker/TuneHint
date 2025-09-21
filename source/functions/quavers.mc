import Toybox.Lang;
import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.System;
using Rez.Drawables as Draw;

// Function that draws stems and beams
function quavers(
    beamPosArray as Array<Number>, stemPosArray as Array<Number>, i as Number, j as Number,
    xPosArray as Array<Number>, yPosArray as Array<Number>, noteLengthArray as Array<Float>, dc as Dc, upstem as Boolean
) as Boolean {

    // Extend stems of extreme notes
    var k = i;
    if (upstem) {
        for (k = i; k < j; k++) {
            stemPosArray.add(yPosArray[k] - 37);
            dc.drawBitmap(xPosArray[k] + 10, stemPosArray[k] + 20, WatchUi.loadResource(Draw.Stem) as Graphics.BitmapType);
            if (yPosArray[k] >= 114) {// extend stem for lower notes
                stemPosArray[k] = 71;
                dc.drawBitmap(xPosArray[k] + 10, stemPosArray[k] + 20, WatchUi.loadResource(Draw.Stem) as Graphics.BitmapType);
            }
        }
    } else { // downstem
        for (k = i; k < j; k++) {
            stemPosArray.add(yPosArray[k] + 8);
            dc.drawBitmap(xPosArray[k], stemPosArray[k] + 20, WatchUi.loadResource(Draw.Stem) as Graphics.BitmapType);
            if (yPosArray[k] <= 18) {// extend stem for higher notes
                stemPosArray[k] = 32;
                dc.drawBitmap(xPosArray[k], stemPosArray[k] + 20, WatchUi.loadResource(Draw.Stem) as Graphics.BitmapType);
            }
        }
    }
    
    if (j - i == 1 && noteLengthArray[i] < 0.25) { // draw flag if group size is 1
        if (noteLengthArray[i] < 0.125) { // semiquaver flag
            if (upstem) { 
                dc.drawBitmap(xPosArray[i] + 12, stemPosArray[i] + 20, WatchUi.loadResource(Draw.SemiquaverFlagUp) as Graphics.BitmapType);
            } else { // downstem
                dc.drawBitmap(xPosArray[i] + 2, stemPosArray[i] + 2 + 20, WatchUi.loadResource(Draw.SemiquaverFlagDown) as Graphics.BitmapType);
            }
        } else { // quaver flag
            if (upstem) {
                dc.drawBitmap(xPosArray[i] + 12, stemPosArray[i] + 20, WatchUi.loadResource(Draw.QuaverFlagUp) as Graphics.BitmapType);
            } else { // downstem
                dc.drawBitmap(xPosArray[i] + 2, stemPosArray[i] + 2 + 20, WatchUi.loadResource(Draw.QuaverFlagDown) as Graphics.BitmapType);
            } 
        }
    } else if (noteLengthArray[i] < 0.25) { // draw beam if group size is > 2
        // Check if stem height is monotone
        var monotone = true;
        var directionSet = false;
        var increasing = true;
        k = i;

        // See if stem heights is initially decreasing or increasing
        while (k < j-1 && directionSet == false) {
            if (stemPosArray[k] - stemPosArray[k+1] > 0) { // increasing
                directionSet = true;
            } else if (stemPosArray[k] - stemPosArray[k+1] < 0) { // decreasing
                increasing = false;
                directionSet = true;
            }
            k++;
        }

        // Have found direction so check heights remain monotone
        if (increasing) {
            while (k < j-1) {
                if (stemPosArray[k] - stemPosArray[k+1] < 0) {
                    monotone = false;
                    break;
                }
                k++;
            }
        } else { // decreasing
            while (k < j-1) {
                if (stemPosArray[k] - stemPosArray[k+1] > 0) {
                    monotone = false;
                    break;
                }
                k++;
            }
        }

        // Draw beams
        if (monotone == false) { // horizontal
            beamsHor(stemPosArray, i, j, xPosArray, noteLengthArray, dc , upstem);
        } else { // increasing or decreasing
            beams(beamPosArray, stemPosArray, i, j, increasing, xPosArray, noteLengthArray, dc, upstem);
        }
    }

    return true;
}