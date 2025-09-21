import Toybox.System;
import Toybox.Lang;
import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Math;
using Rez.Drawables as Draw;

class NoteMap extends ABCtune {

    function initialize(
        T as String, M as String, L as String, K as String, N as String
    ) {
        ABCtune.initialize(T, M, L, K, N);
    }

    // Display the notes from ABCtune object
    function drawNotes(dc as Dc) as Boolean {

        // Draw HUD
        // Background and staff
        dc.drawBitmap(0, 0, WatchUi.loadResource(Draw.TuneBackground) as Graphics.BitmapType);
        // Title
        if (self.title.length() <= 18) {
            dc.drawText(107, 0, Graphics.FONT_MEDIUM, self.title, Graphics.TEXT_JUSTIFY_CENTER);
        } else { // split long titles
            var splitIndex = 18;
            var stringTop = "";
            var stringBottom = "";
            for (splitIndex = 18; splitIndex >= 0; splitIndex--) {
                var splitChar = self.title.substring(splitIndex, splitIndex + 1);
                if (splitChar != null) {
                    if (splitChar.equals(" ")) {
                        stringTop = self.title.substring(0, splitIndex);
                        stringBottom = self.title.substring(splitIndex + 1, self.title.length());
                        break;
                    }
                }
            }
            if (stringTop == null) {stringTop = "";}
            if (stringBottom == null) {stringBottom = "";}
            dc.drawText(107, 0, Graphics.FONT_MEDIUM, stringTop, Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(107, 20, Graphics.FONT_MEDIUM, stringBottom, Graphics.TEXT_JUSTIFY_CENTER);
        }
        // Metre
        if (self.metre.equals("4/4")) { 
            dc.drawBitmap(65, 155, WatchUi.loadResource(Draw.FourFour) as Graphics.BitmapType);
        } else if (self.metre.equals("6/8")) {
            dc.drawBitmap(65, 155, WatchUi.loadResource(Draw.SixEight) as Graphics.BitmapType);
        } else if (self.metre.equals("9/8")) {
            dc.drawBitmap(65, 155, WatchUi.loadResource(Draw.NineEight) as Graphics.BitmapType);
        } else if (self.metre.equals("3/4")) {
            dc.drawBitmap(65, 155, WatchUi.loadResource(Draw.ThreeFour) as Graphics.BitmapType);
        } else if (self.metre.equals("7/8")) {
            dc.drawBitmap(65, 155, WatchUi.loadResource(Draw.SevenEight) as Graphics.BitmapType);
        } else if (self.metre.equals("2/4")) {
            dc.drawBitmap(65, 155, WatchUi.loadResource(Draw.TwoFour) as Graphics.BitmapType);
        }

        // Key
        dc.drawText(107, 155, Graphics.FONT_MEDIUM, self.key, Graphics.TEXT_JUSTIFY_CENTER);
        if (!self.key.equals("")) {
            // Create dictionary of key signatures to their numbers of flats/sharps
            var keyAccidentals = {
                "C#"=>7,    "A#m"=>7,	"G#Mix"=>7,     "D#Dor"=>7,	    "E#Phr"=>7,	    "F#Lyd"=>7,	    "B#Loc"=>7,
                "F#"=>6,    "D#m"=>6,	"C#Mix"=>6,	    "G#Dor"=>6,	    "A#Phr"=>6,	    "BLyd"=>6,	    "E#Loc"=>6,
                "B"=>5,     "G#m"=>5,	"F#Mix"=>5,	    "C#Dor"	=>5,    "D#Phr"=>5,	    "ELyd"=>5,	    "A#Loc"=>5,
                "E"=>4,     "C#m"=>4,	"BMix"=>4,	    "F#Dor"=>4,	    "G#Phr"=>4,	    "ALyd"=>4,  	"D#Loc"=>4,
                "A"=>3,	    "F#m"=>3,	"EMix"=>3,	    "BDor"=>3,	    "C#Phr"=>3,	    "DLyd"=>3,	    "G#Loc"=>3,
                "D"=>2,	    "Bm"=>2,	"AMix"=>2,	    "EDor"=>2,	    "F#Phr"=>2,	    "GLyd"=>2,	    "C#Loc"=>2,
                "G"=>1,	    "Em"=>1,	"DMix"=>1,	    "ADor"=>1,	    "BPhr"=>1,	    "CLyd"=>1,  	"F#Loc"=>1,
                "C"=>0,	    "Am"=>0,	"GMix"=>0,	    "DDor"=>0,	    "EPhr"=>0,	    "FLyd"=>0,	    "BLoc"=>0,
                "F"=>-1,	"Dm"=>-1,	"CMix"=>-1,	    "GDor"=>-1,	    "APhr"=>-1,	    "BbLyd"=>-1,	"ELoc"=>-1,
                "Bb"=>-2,   "Gm"=>-2,	"FMix"=>-2,     "CDor"=>-2,	    "DPhr"=>-2,	    "EbLyd"=>-2,	"ALoc"=>-2,
                "Eb"=>-3,	"Cm"=>-3,	"BbMix"=>-3,    "FDor"=>-3,	    "GPhr"=>-3,	    "AbLyd"=>-3,	"DLoc"=>-3,
                "Ab"=>-4,	"Fm"=>-4,	"EbMix"=>-4,    "BbDor"=>-4,	"CPhr"=>-4,	    "DbLyd"=>-4,	"GLoc"=>-4,
                "Db"=>-5,	"Bbm"=>-5,	"AbMix"=>-5,    "EbDor"=>-5,	"FPhr"=>-5,	    "GbLyd"=>-5,	"CLoc"=>-5,
                "Gb"=>-6,	"Ebm"=>-6,  "DbMix"=>-6,    "AbDor"=>-6,	"BbPhr"=>-6,	"CbLyd"=>-6,	"FLoc"=>-6,
                "Cb"=>-7,   "Abm"=>-7,  "GbMix"=>-7,    "DbDor"=>-7,    "EbPhr"=>-7,    "FbLyd"=>-7,    "BbLoc"=>-7
            } as Dictionary<String, Number>;

            var numAccidentals = keyAccidentals.get(self.key);
            if (numAccidentals == null) {
                numAccidentals = 0;
            }
            if (numAccidentals != 0) {
                dc.drawText(143, 152, Graphics.FONT_NUMBER_MILD, (numAccidentals.abs()).toString(), Graphics.TEXT_JUSTIFY_CENTER);
            }
            if (numAccidentals > 0) { 
                dc.drawBitmap(151, 155, WatchUi.loadResource(Draw.Sharp) as Graphics.BitmapType);
            } else if (numAccidentals < 0) {
                dc.drawBitmap(151, 155, WatchUi.loadResource(Draw.Flat) as Graphics.BitmapType);
            } else {
                dc.drawBitmap(147, 155, WatchUi.loadResource(Draw.Natural) as Graphics.BitmapType);
            }
        }

        // Store notes of tune in a character array its length
        var noteArray = self.notes.toCharArray();
        var arrayLength = noteArray.size();

        // Define slow and fast pointers to search noteArray
        var slowPointer = 0;
        var fastPointer = 0;

        // Create character arrays of identifiers
        var noteChars = [
            'A', 'B', 'C', 'D', 'E', 'F', 'G', 'a', 'b', 'c', 'd', 'e', 'f', 'g'
        ] as Array<Char>;
        var octaveChars = [',', '\''] as Array<Char>;
        var multiplierChars = [
            '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '/'
        ] as Array<Char>;

        // Create dictionary mapping notes to their y position
        var notePos = {
            'b'=>24, 'a'=>30, 'g'=>36, 'f'=>42, 'e'=>48, 'd'=>54, 'c'=>60,
            'B'=>66, 'A'=>72, 'G'=>78, 'F'=>84, 'E'=>90, 'D'=>96, 'C'=>102
        } as Dictionary<Char, Number>;

        // Set denominator of unit note length with default value 8
        var denUNL = 8;
        if (self.length.equals("1/4")) {
            denUNL = 4;
        } else if (self.length.equals("1/16")) {
            denUNL = 16;
        }

        // Beaming variables
        var beamGroupNumber = 1;
        var prevnoteLengthFloat = 0.toFloat();
        var noteLengthFloat;
        var xPosArray = [0] as Array<Number>;
        var yPosArray = [0] as Array<Number>;
        var noteLengthArray = [0.toFloat()] as Array<Float>;
        var bGNArray = [0] as Array<Number>;

        // Tie array
        var tieArray = [false] as Array<Boolean>;

        // Initialise horizontal placement of drawables
        var xPos = -20;

        // Read elements of noteArray and create corresponding drawables
        while (fastPointer != arrayLength) {

            // NOTE
            if (contains(noteChars, noteArray[fastPointer])) {
                slowPointer = fastPointer;
                xPos = xPos + 20;
                var yPos = notePos.get(noteArray[fastPointer]);
                if (yPos == null) {
                    break;
                }

                // OCTAVE
                fastPointer++;
                var octaveShift = 0;
                while (fastPointer != arrayLength) {
                    if (noteArray[fastPointer] == ',') {
                        octaveShift--;
                    } else if (noteArray[fastPointer] == '\'') {
                        octaveShift++;
                    } else {
                        break;
                    }
                    fastPointer++;
                }
                yPos -= 42 * octaveShift;

                // ACCIDENTALS
                if (slowPointer > 0) {
                    if (noteArray[slowPointer - 1] == '_') { // flat
                        dc.drawBitmap(xPos, yPos - 10 + 20, WatchUi.loadResource(Draw.Flat) as Graphics.BitmapType);
                        xPos += 10;
                    } else if (noteArray[slowPointer - 1] == '^') { // sharp
                        dc.drawBitmap(xPos, yPos - 8 + 20, WatchUi.loadResource(Draw.Sharp) as Graphics.BitmapType);
                        xPos += 13;
                    } else if (noteArray[slowPointer - 1] == '=') { // natural
                        dc.drawBitmap(xPos, yPos - 9 + 20, WatchUi.loadResource(Draw.Natural) as Graphics.BitmapType);
                        xPos += 11;
                    }
                }

                // NOTE LENGTH
                // Find note length construct
                var multiplierArray = ['*'] as Array<Char>;
                while (fastPointer != arrayLength && contains(multiplierChars, noteArray[fastPointer])) {
                    multiplierArray.add(noteArray[fastPointer]);
                    fastPointer++;
                }
                // Determine multiplier from construct
                var multiplierArraySize = multiplierArray.size();
                var numMultiplier = 1;
                var denMultiplier = 2;
                if (multiplierArraySize == 1) { // no explicit multiplier
                    denMultiplier = 1;
                } else {
                    var multiplierString = "";
                    var multiplierChar;
                    if (!contains(multiplierArray, '/')) { // only numbers - concatanate characters and convert to number
                        for (var i = 1; i < multiplierArraySize; i++) {
                            multiplierChar = multiplierArray[i];
                            multiplierString += multiplierChar.toString();
                        }
                        numMultiplier = multiplierString.toNumber();
                        denMultiplier = 1;
                    } else if (multiplierArray[1] == '/' &&
                                multiplierArray[multiplierArraySize - 1] == '/')
                    { // assume only '/' characters
                                denMultiplier = 2;
                                for (var i = 2; i < multiplierArraySize; i++) {
                                    denMultiplier *= 2;
                                }
                    } else { // have a a fractional multiplier - assume fraction reduced and one '/' sign otherwise this will break
                        // determine numerator
                        var i = 1;
                        while (multiplierArray[i] != '/') {
                            multiplierChar = multiplierArray[i];
                            multiplierString += multiplierChar.toString();
                            i++;
                        }
                        if (multiplierArray[1] != '/') {
                            numMultiplier = multiplierString.toNumber();
                        }
                        // determine denominator
                        multiplierString = "";
                        i++;
                        while (i != multiplierArraySize) { // determine denominator
                            multiplierChar = multiplierArray[i];
                            multiplierString = multiplierString + multiplierChar.toString();
                            i++;
                            denMultiplier = multiplierString.toNumber();
                        }
                        if (multiplierArray[multiplierArraySize - 1] != '/') {
                            denMultiplier = multiplierString.toNumber();
                        }
                    }
                }
                // Determine note length and hence draw relevant notehead
                // Weird bypass
                if (numMultiplier == null) {numMultiplier = 1;}
                if (denMultiplier == null) {denMultiplier = 2;}
                
                var numGCD = 1;
                while (numGCD < denUNL && numMultiplier % (2 * numGCD) == 0) {
                    numGCD *= 2;
                }
                numMultiplier /= numGCD;               // new fraction numerator
                denMultiplier *= (denUNL / numGCD);    // new fraction denominator
                var noteLengthString = numMultiplier.format("%d") + "/" + denMultiplier.format("%d");  // a string!
                noteLengthFloat = numMultiplier.toFloat() / denMultiplier.toFloat();  // a float!

                // NOTEHEAD
                if (noteLengthFloat < 0.5) { // Filled notehead
                    dc.drawBitmap(xPos, yPos + 20, WatchUi.loadResource(Draw.NoteheadFill) as Graphics.BitmapType);
                } else { // Hollow notehead
                    dc.drawBitmap(xPos, yPos + 20, WatchUi.loadResource(Draw.NoteheadHollow) as Graphics.BitmapType);
                }

                // BEAM GROUPS
                if (prevnoteLengthFloat >= 0.25 || noteLengthFloat >= 0.25) {
                    beamGroupNumber++;
                }
                prevnoteLengthFloat = noteLengthFloat;
                xPosArray.add(xPos);
                yPosArray.add(yPos);
                noteLengthArray.add(noteLengthFloat);
                bGNArray.add(beamGroupNumber);

                // TIE ARRAY
                if (fastPointer != arrayLength && noteArray[fastPointer] == '-') {
                    fastPointer++;
                    tieArray.add(true);
                } else {
                    tieArray.add(false);
                }

                // LEDGER LINES
                if (yPos <= 30) { // High ledger lines
                    dc.drawBitmap(xPos - 2, 34 + 20, WatchUi.loadResource(Draw.LedgerLine) as Graphics.BitmapType);
                    if (yPos <= 18) {
                        dc.drawBitmap(xPos - 2, 22 + 20, WatchUi.loadResource(Draw.LedgerLine) as Graphics.BitmapType);
                        if (yPos <= 6) {
                            dc.drawBitmap(xPos - 2, 10 + 20, WatchUi.loadResource(Draw.LedgerLine) as Graphics.BitmapType);
                        } 
                    }
                } else if (yPos >= 102) { // Low ledger lines
                    dc.drawBitmap(xPos - 2, 106 + 20, WatchUi.loadResource(Draw.LedgerLine) as Graphics.BitmapType);
                    if (yPos >= 114) {
                        dc.drawBitmap(xPos - 2, 118 + 20, WatchUi.loadResource(Draw.LedgerLine) as Graphics.BitmapType);
                    }
                }

                // DOT (single)
                if (numMultiplier == 3) {
                    dc.drawBitmap(xPos + 14, yPos + 20, WatchUi.loadResource(Draw.Dot) as Graphics.BitmapType);
                    xPos += 6;
                }

            // BARLINE
            } else if (noteArray[fastPointer] == '|') {
                xPos += 20;
                fastPointer++;
                beamGroupNumber++;
                dc.drawBitmap(xPos, 66, WatchUi.loadResource(Draw.Barline) as Graphics.BitmapType);
                xPos -= 10; 
                slowPointer = fastPointer;

            // REST
            } else if (noteArray[fastPointer] == 'z') {

                // Calculate rest value
                fastPointer++;
                var restDenominator = denUNL;
                if (noteArray[fastPointer] == '2') {
                    restDenominator /= 2;
                    fastPointer++;
                } else if (noteArray[fastPointer] == '/') {
                    restDenominator *= 2;
                    fastPointer++;
                } else if (noteArray[fastPointer] == '4') {
                    restDenominator /= 4;
                    fastPointer++;
                }

                // Display rest
                if (restDenominator == 4) {
                    xPos += 20;
                    dc.drawBitmap(xPos, 71, WatchUi.loadResource(Draw.CrotchetRest) as Graphics.BitmapType);
                } else if (restDenominator == 8) {
                    xPos += 20;
                    dc.drawBitmap(xPos, 81, WatchUi.loadResource(Draw.QuaverRest) as Graphics.BitmapType);
                }
                slowPointer = fastPointer;

             // INDENT
            } else if (fastPointer == 0 && noteArray[0] == ' ') {
                xPos += 10;
                fastPointer++;
                slowPointer++;

            // NONE OF THE ABOVE
            } else {
                if (noteArray[fastPointer] == ' ') {
                    beamGroupNumber++;
                }
                fastPointer++;
                slowPointer++;
            }
        }

        var numberOfNotes = xPosArray.size() - 1;
        var stemPosArray = [0] as Array<Number>;
        // Intialize array of y beam position coordinates with zeros
        var beamPosArray = [0] as Array<Number>;
        for (var k = 1; k <= numberOfNotes; k++) {
            beamPosArray.add(0);
        }
        if (numberOfNotes == 0) {
            return true;
        } else {
            // Draw quaver and semiquaver stems/flags/beams
            var i = 1;  // slow pointer
            var j = 2;  // fast pointer
            while (i != numberOfNotes + 1) {
                // find indices corresponding to next beam group
                while (j != numberOfNotes + 1 && bGNArray[j] == bGNArray[i]) {
                    j++;
                }
                // beam group has indices i to j-1 (and non-empty)
                var maxIdx = i;
                var maxDisplacement = (yPosArray[i] - 66).abs();
                if (yPosArray[i] <= 66) {
                    maxDisplacement++;
                }
                var curDisplacement;
                for (var k = i+1; k < j; k++) {
                    curDisplacement = (yPosArray[k] - 66).abs();
                    if (yPosArray[k] <= 66) {
                        curDisplacement++;
                    }
                    if (curDisplacement > maxDisplacement) {
                        maxDisplacement = curDisplacement;
                        maxIdx = k;
                    }
                }
                // maxIdx and maxDisplacement correspond to the most 'extreme' note in the beam group
                // draw stems and beams for indices i to j-1
                var upstems = false;
                if (yPosArray[maxIdx] > 66) {
                    upstems = true;
                }
                
                // TIE
                for (var k = i; k < j; k++) {
                    if (tieArray[k]) {
                        if (upstems) {
                            if (xPosArray[k+1] - xPosArray[k] <= 20) {
                                dc.drawBitmap(xPosArray[k] + 7, yPosArray[k] + 31, WatchUi.loadResource(Draw.UpstemTie) as Graphics.BitmapType);
                            } else {
                                dc.drawBitmap(xPosArray[k] + 7, yPosArray[k] + 31, WatchUi.loadResource(Draw.UpstemLongTie) as Graphics.BitmapType);
                            }
                            
                        } else { // downstems
                            if (xPosArray[k+1] - xPosArray[k] <= 20) {
                                dc.drawBitmap(xPosArray[k] + 7, yPosArray[k] + 14, WatchUi.loadResource(Draw.DownstemTie) as Graphics.BitmapType);
                            } else {
                                dc.drawBitmap(xPosArray[k] + 7, yPosArray[k] + 14, WatchUi.loadResource(Draw.DownstemLongTie) as Graphics.BitmapType);
                            }
                        }
                    }
                }
                
                quavers(beamPosArray, stemPosArray, i, j, xPosArray, yPosArray, noteLengthArray, dc, upstems);
                // prepare for next loop
                i = j;
                j++;
            }
        }

        return true;
    }
}