import Toybox.Lang;
import Toybox.WatchUi;
using Toybox.System;

var tuneArr as Array<ABCtune> = [new ABCtune("", "", "", "", "")] as Array<ABCtune>;
var nTunes as Number = 0;
var viewTune as ABCtune = new ABCtune("", "", "", "", "");
var tuneView as WatchUi.View = new HomeView();
var tuneIndex as Number = 0;

class SetMenuDelegate extends WatchUi.MenuInputDelegate {

    function initialize() {
        MenuInputDelegate.initialize();
    }
    
    function onMenuItem(item) {
        // Set correct tuneArr
        if (typeSymbol == :jig32) {
            if (item == :Carol) {
                tuneArr = [
                    new ABCtune("Carol Gibson's Patter", "6/8", "1/8", "D", "|d2d cAA|FGA GFD|"),
                    new ABCtune("Inver Bank", "6/8", "1/8", "Bm", "|f3 edc|B3 cAG|F3 cAG|"),
                    new ABCtune("The Donegal Lass", "6/8", "1/8", "AMix", "|Ace aed|cdB A3|"),
                    new ABCtune("Dram Behind the Curtain", "6/8", "1/8", "E", "|E2F GFG|B2c efg|")
                ] as Array<ABCtune>;
            } else if (item == :Cat) {
                tuneArr = [
                    new ABCtune("Cat that Ate the Candle", "6/8", "1/8", "G", "|A|B2G AGE|GAG GBd|"),
                    new ABCtune("Swallow Tail", "6/8", "1/8", "Em", "EF|GEE BEE|GEG BAG|"),
                    new ABCtune("Bridge", "6/8", "1/8", "Em", "|GEE BEE|e2 B2 G2|FDD ADD|"),
                    new ABCtune("Dribbles of Brandy", "6/8", "1/8", "Em", "|EGE G2A|B2e dBG|"),
                    new ABCtune("Jump at the Sun", "6/8", "1/8", "Em", "|EGB ^A2B|EGB ^A2B|")
                ] as Array<ABCtune>;
            } else if (item == :Cumberland) {
                tuneArr = [
                    new ABCtune("The Cumberland Reel", "6/8", "1/8", "D", "|A|f2e d2c|d2B A2F|"),
                    new ABCtune("Cock o' the North", "6/8", "1/8", "AMix", "|e|cAc B2A|Ace f2e|"),
                    new ABCtune("Atholl Highlanders", "6/8", "1/8", "A", "|e3 ecA|ecA Bcd|")
                ] as Array<ABCtune>;
            } else if (item == :Rainbow) {
                tuneArr = [
                    new ABCtune("The Hogmanay", "6/8", "1/8", "G", "G2A|B2B BcB|A2G G2A|"),
                    new ABCtune("Balls to Hall", "6/8", "1/8", "Em", "E2F|GEE AEE|BEE cBA|"),
                    new ABCtune("Jiggery Pokerwork", "6/8", "1/8", "Em", "|E2F GFE|B2c A3|A2B G2B|"),
                    new ABCtune("Dance Above the Rainbow", "6/8", "1/8", "D", "|DED DFA|dcB A2A|")
                ] as Array<ABCtune>;
            } else if (item == :Flora) {
                tuneArr = [
                    new ABCtune("The Famous Baravan", "6/8", "1/8", "D", "|d2c dAB|d2c def|"),
                    new ABCtune("The Surquoy", "6/8", "1/8", "Dm", "|DAA BAA|dAA BAA|"),
                    new ABCtune("Dr Flora MacAulay of Caradale", "6/8", "1/8", "A", "|Acc c2B|Acc ecB|"),
                    new ABCtune("All the Rage", "6/8", "1/8", "E", "|e|fgg gfe|fgg g2e|")
                ] as Array<ABCtune>;
            } else if (item == :Irish) {
                tuneArr = [
                    new ABCtune("Lark in the Morning", "6/8", "1/8", "D", "|AFA AFA|BGB BdB|"),
                    new ABCtune("The Lilting Banshee", "6/8", "1/8", "ADor", "|EAA EAA|BAB G2A|"),
                    new ABCtune("The Connaught Man's Rambles", "6/8", "1/8", "D", "|A|FAA dAA|BAB dAG|"),
                    new ABCtune("The Kesh", "6/8", "1/8", "G", "|D|G3 GAB|ABA ABd|")
                ] as Array<ABCtune>;
            } else if (item == :Old) {
                tuneArr = [
                    new ABCtune("Banks of Allen", "6/8", "1/8", "A", " a|ccc cBA|cee e2a|"),
                    new ABCtune("Kilfenora Jig", "6/8", "1/8", "A", "|c2c cBc|ecB A2c|"),
                    new ABCtune("Scarce o' Tatties", "6/8", "1/8", "ADor", "|Aee efg|edB dBG|"),
                    new ABCtune("Old Rosin the Beau", "6/8", "1/8", "A", "|E|ABA ABc|ez2 f3|")
                ] as Array<ABCtune>;
            } else if (item == :Rory) {
                tuneArr = [
                    new ABCtune("Smash the Windows", "6/8", "1/8", "D", "|A|DED F2A|d2f ecA|"),
                    new ABCtune("The Tar Road to Sligo", "6/8", "1/8", "Bm", "|e|fdB Bcd|ecA BAG|"),
                    new ABCtune("Humours of Glendart", "6/8", "1/8", "D", "|A|BAF ADD|FEF DFA|"),
                    new ABCtune("Rory Gallagher", "6/8", "1/8", "A", "|eaa faa|eae fec|")
                ] as Array<ABCtune>;
            } else if (item == :Soundcheck) {
                tuneArr = [
                    new ABCtune("The Blackthorn Stick", "6/8", "1/8", "G", "|d|gfg ege|dBG AGE|"),
                    new ABCtune("The Rakes of Kildare", "6/8", "1/8", "ADor", "|E|EAA AGA|ABd e2f|"),
                    new ABCtune("The Tenpenny Bit", "6/8", "1/8", "ADor", "|eAA eAA|BAB GBd|"),
                    new ABCtune("Kenmuir's Up and Awa'", "6/8", "1/8", "G", "|D|GBd gdB|ded d2B|")
                ] as Array<ABCtune>;
            } else if (item == :Dragon) {
                tuneArr = [
                    new ABCtune("Muckin' o' Geordie's Byre", "6/8", "1/8", "D", "|B|ABA AFA|d2e f2a|"),
                    new ABCtune("The Midlothian Pipe Band", "6/8", "1/8", "G", "|GA|B2D DED|E2G G2e|"),
                    new ABCtune("Irish Washerwoman", "6/8", "1/8", "G", "|dc|BGG DGG|BGB dcB|"),
                    new ABCtune("The Soup Dragon", "6/8", "1/8", "Bm", "|e|fBB BAB|eff fed|")
                ] as Array<ABCtune>;
            } else if (item == :Knife) {
                tuneArr = [
                    new ABCtune("Seanamhach Tubestation", "6/8", "1/8", "DDor", "|dcA A2c|deg a3|"),
                    new ABCtune("Pull the Knife and Stick it Again", "6/8", "1/8", "Bm", "|B3 dcB|AFB AFA|"),
                    new ABCtune("Felix the Wrestler", "6/8", "1/8", "A", "|e|c2A ABA|ecA AB=c"),
                    new ABCtune("Stool of Repentance", "6/8", "1/8", "A", "g|a2e c2e|agf edc|")
                ] as Array<ABCtune>;
            } else if (item == :Star) {
                tuneArr = [
                    new ABCtune("Charlie Hunter's", "6/8", "1/8", "D", "|DFA DGB|Adf a2g|"),
                    new ABCtune("The Moon and the Seven Stars", "6/8", "1/8", "D", "|d2A A2F|GAB A2A|Bcd efg|"),
                    new ABCtune("Checkmate", "6/8", "1/8", "Dm", "|DFD d2d|BGE A3|"),
                    new ABCtune("The Beggarman", "6/8", "1/8", "DMix", "|f2d g2e|f2d edB|")
                ] as Array<ABCtune>;
            }
        } else if (typeSymbol == :reel32) {
            if (item == :Double) {
                tuneArr = [
                    new ABCtune("The First Rule of Box Club", "4/4", "1/8", "CDor", "|ECB,C G,2B,C-|CEFE G2FE|"),
                    new ABCtune("The Old Maid of Galway", "4/4", "1/8", "Gm", "|GD D/D/D GDFD|CDB,C DGGF|"),
                    new ABCtune("Helium Disciples", "4/4", "1/8", "Bb", "BA|B2FD B,DFD|EB,EF G2FE|"),
                    new ABCtune("Anne Lacey's", "4/4", "1/8", "Gm", "|G2GF GBGA|BGFD CBDF|")
                ] as Array<ABCtune>;
            } else if (item == :Clocks) {
                tuneArr = [
                    new ABCtune("McMahon's", "4/4", "1/8", "G", "|G3D EDB,D|GFGB d2Bd|"),
                    new ABCtune("Killin' Clocks", "4/4", "1/8", "G", "|G2BG AdBA|G2GE GABd|"),
                    new ABCtune("The Sligo Maid", "4/4", "1/8", "ADor", "|A2BA Bdef|gedB AGEF|"),
                    new ABCtune("Siobhán O'Donnell's", "4/4", "1/8", "A", "|ABce a2ba|f3a fece|")
                ] as Array<ABCtune>;
            } else if (item == :English) {
                tuneArr = [
                    new ABCtune("Helseyside", "4/4", "1/8", "G", "GA|B2dB AGAB|GABc d2ef|"),
                    new ABCtune("Foul Weather Call", "4/4", "1/8", "Em", " ef|gfed e2a2|gfed dcBA|"),
                    new ABCtune("Pigen i Gult", "4/4", "1/8", "D", "|A,2DF A2cc|d2fe dcBA|"),
                    new ABCtune("Skirmish", "4/4", "1/8", "D", " de|f4 edce|d2fd ABAG")
                ] as Array<ABCtune>;
            } else if (item == :Irish) {
                tuneArr = [
                    new ABCtune("Cooley's Reel", "4/4", "1/8", "Em", "GF|EBBA B2EB|B2AB DBAG|"),
                    new ABCtune("The Teetotaler's", "4/4", "1/8", "G", "DE|G2GF GABc|dBEB dBAc|"),
                    new ABCtune("The Road to Rio", "4/4", "1/8", "G", "GE|DEGA BABd|egg2 agef|"),
                    new ABCtune("Spootiskerry", "4/4", "1/8", "G", "DE|G2DE GDEG|DEGA B2AB|")
                ] as Array<ABCtune>;
            } else if (item == :Scots1) {
                tuneArr = [
                    new ABCtune("Lass o' Paties Mill", "4/4", "1/8", "D", "A2|GFED F2A2|d3e f2A2"),
                    new ABCtune("Jean Milligan", "4/4", "1/8", "A", "E2|A2cB A2ce|fefg a2gf|"),
                    new ABCtune("Soldier's Joy", "4/4", "1/8", "D", "FG|AFDF AFDF|A2d2 d2cB|"),
                    new ABCtune("The De'il Amang the Tailors", "4/4", "1/8", "A", " g2|a2eg a2eg|a2ea fedc|")
                ] as Array<ABCtune>;
            } else if (item == :Scots5) {
                tuneArr = [
                    new ABCtune("Staten Island", "4/4", "1/8", "D", "A2|FDFG A2A2|dfed dcBA|"),
                    new ABCtune("Fairy Dance", "4/4", "1/8", "D", "de|f2fd f2fd|f2fd cdeg|"),
                    new ABCtune("Mrs McLeod", "4/4", "1/8", "A", " cB|A2a2 fefa|c2cB c2cB|"),
                    new ABCtune("High Road to Linton", "4/4", "1/8", "A", "|ceef a2ae|f2fe a2ae|"),
                    new ABCtune("The Drunken Piper", "4/4", "1/8", "ADor", "|AAAB e2ef|edBd e2g2|")
                ] as Array<ABCtune>;
            } else if (item == :Molecule) {
                tuneArr = [
                    new ABCtune("MacLeod's Farewell", "4/4", "1/8", "D", "DE|F2BF AFEF|D2DE FABD|"),
                    new ABCtune("Donegal Highland", "4/4", "1/8", "D", "|B2BA A3B|defd edBA|"),
                    new ABCtune("Tour de Harris", "4/4", "1/8", "A", "|BcAc Bcec|BcAc BAFE|"),
                    new ABCtune("The Shetland Molecule", "4/4", "1/8", "A", "AB|cAFA E2AB|ce e/e/e fecB|"),
                    new ABCtune("The Reconciliation", "4/4", "1/8", "A", "|A2 c/B/A eAfA|eAfA ecBc|")
                ] as Array<ABCtune>;
            } else if (item == :ShetReels) {
                tuneArr = [
                    new ABCtune("Far frae Hame", "4/4", "1/8", "G", "DE|GEDE G2GA|B2BA Bcd2|"),
                    new ABCtune("The Moul Head", "4/4", "1/8", "G", "BA|GEED B,DDE|GDGA BddB|"),
                    new ABCtune("Willafjord", "4/4", "1/8", "D", " B2|A2FA- ADFA|B2GB- BDGB|"),
                    new ABCtune("St Anne's Reel", "4/4", "1/8", "D", "de|fedc edcB|A2FA DAFA|")
                ] as Array<ABCtune>;
            } else if (item == :Transatlantic) {
                tuneArr = [
                    new ABCtune("Sophie's Dancing Feet", "4/4", "1/8", "D", "|FGAF GABG|FAdf afdf|"),
                    new ABCtune("Union Street Session", "4/4", "1/8", "D", "|d2AG F2DF|EA, A,/A,/A, GFED|"),
                    new ABCtune("Brenda Stubbert's", "4/4", "1/8", "Am", "|A/A/A BA GAAB|A/A/A BA edde|"),
                    new ABCtune("Cape Breton Fiddlers' Welcome...", "4/4", "1/8", "A", "|AFEF ECB,C|A,B,CE FECE|")
                ] as Array<ABCtune>;
            }
        } else if (typeSymbol == :jig48) {
            if (item == :Dusty) {
                tuneArr = [
                    new ABCtune("Katie's Fancy", "6/8", "1/8", "G", "|DEF G2A|Bgf efg|"),
                    new ABCtune("The Dusty Windowsills", "6/8", "1/8", "ADor", "|A2B cBA|eAB cBA|"),
                    new ABCtune("The Wishing Well", "6/8", "1/8", "D", "F|DFA d2e|fdB BAF|")
                ] as Array<ABCtune>;
            } else if (item == :Peggys) {
                tuneArr = [
                    new ABCtune("Banish Misfortune", "6/8", "1/8", "DMix", "|fed cAG|A2d cAG|"),
                    new ABCtune("The Coming of Spring", "6/8", "1/8", "EDor", "|BEE B2A|BdB BAG|"),
                    new ABCtune("Peggy's Nettles", "6/8", "1/8", "A", "|ecB A2B|cef ecA|")
                ] as Array<ABCtune>;
            }
        } else if (typeSymbol == :reel48) {
            if (item == :Durrow) {
                tuneArr = [
                    new ABCtune("The Trip to Durrow", "4/4", "1/8", "D", "|D2DF ACFA|dfed B3c|"),
                    new ABCtune("The Cup of Tea", "4/4", "1/8", "EDor", "|BAGF GEEF|GEBE GEEA|"),
                    new ABCtune("The Musical Priest", "4/4", "1/8", "Bm", "BA|FBBA BABd|cbAf ecBA|"),
                    new ABCtune("McFadden's Handsome Daughter", "4/4", "1/8", "A", "|E3F A2cA|BABc ecBA|")
                ] as Array<ABCtune>;
            }
        } else if (typeSymbol == :slipjig) {
            if (item == :Fox) {
                tuneArr = [
                    new ABCtune("The Foxhunters", "9/8", "1/8", "D", "|FDF F2D G2E|FDF F2D E2D|"),
                    new ABCtune("The Butterfly", "9/8", "1/8", "Em", "|B2E G2E F3|B2E G2E FED|"),
                    new ABCtune("The Rabbit", "9/8", "1/8", "G", "|d2B BAG A2B|G2B BAG ABc|"),
                    new ABCtune("Soggy's", "9/8", "1/8", "A", "|E2E cEB BAE|F2F B2c AFE|"),
                    new ABCtune("Farewell to Whalley Range", "9/8", "1/8", "F#m", "|F2c BAF F2E|F2c BAc fec|")
                ] as Array<ABCtune>;
            } else if (item == :Whiskey) {
                tuneArr = [
                    new ABCtune("Comb Your Hair and Curl It", "9/8", "1/8", "EDor", "|B2E E2F G2A|Bcd e2c d3|"),
                    new ABCtune("Barney Brannigan", "9/8", "1/8", "D", "|F2A ABA ABA|F2A ABA Bcd|"),
                    new ABCtune("Slide from Grace", "9/8", "1/8", "Bm", "|d2B BAB def|d2B BAF A2B|"),
                    new ABCtune("The Exile's Jig", "9/8", "1/8", "EDor", "|edB B2A G2E|E2e e2d efg|"),
                    new ABCtune("The Humours of Whiskey", "9/8", "1/8", "Bm", "|gfe fBB fBB|gfe fBB fga|")
                ] as Array<ABCtune>;
            }
        } else if (typeSymbol == :polka) {
            if (item == :Angus) {
                tuneArr = [
                    new ABCtune("Angus Polka 1", "2/4", "1/8", "D", "|Af Bg|Af fe/f/|g/f/e/d c/d/e/f/|"),
                    new ABCtune("Angus Polka 2", "2/4", "1/8", "A", "|Ec c3/2B/|AF FA/F/|EA A/G/A/B/"),
                    new ABCtune("Paddy's", "2/4", "1/8", "A", "|E2 A3/2B/|ce c2|BA cB|"),
                    new ABCtune("The Vatersay Ambulance", "2/4", "1/8", "A", "|a2 ae|fe ce|B3/2e/ ce|")
                ] as Array<ABCtune>;
            } else if (item == :Animal) {
                tuneArr = [
                    new ABCtune("Salmon Tails", "2/4", "1/8", "G", "|GE DG|G3/2G/ GA|Bd AB/A|"),
                    new ABCtune("Bourree Les Moutons", "2/4", "1/8", "G", "D|Ez Fz|G3/2 d|c3/2B/ Ac|"),
                    new ABCtune("The Jubilant Goat", "2/4", "1/8", "G", "|GD/E/ GA|Bd dg|eg/e dB"),
                    new ABCtune("Le Petit Coin", "2/4", "1/8", "G", "B/c/|de dB/c/|de d2|")
                ] as Array<ABCtune>;
            } else if (item == :Oxo) {
                tuneArr = [
                    new ABCtune("Quebec", "2/4", "1/8", "A", "|A3/2B cc|dB c2|cB BA|"),
                    new ABCtune("Dennis Murphy's Polka", "2/4", "1/8", "D", "|f/g/f/e/ d3/2B/|AD FA|"),
                    new ABCtune("The £42 Cheque", "2/4", "1/8", "D", "|AD BD|A3/2G/ FD|G/F/E BE|"),
                    new ABCtune("John Ryan's Polka", "2/4", "1/8", "D", "|dd B/c/d/B/|AF AF|")
                ] as Array<ABCtune>;
            }
        } else if (typeSymbol == :hornpipe) {
            if (item == :Downwards) {
                tuneArr = [
                    new ABCtune("Dave Shepherd's Hornpipe No. 2", "4/4", "1/8", "Am", "|A2AB c2c2|dBcd e2ee-|efed c2ed|"),
                    new ABCtune("Robertson's", "4/4", "1/8", "G", "GA|B2AB d2BA|GAGE- GDGA|"),
                    new ABCtune("Onwards and Downwards", "4/4", "1/8", "EDor", "|Beed g2ed|edBA B2AB|")
                ] as Array<ABCtune>;
            } else if (item == :Morning) {
                tuneArr = [
                    new ABCtune("The Morning Star", "4/4", "1/8", "G", "GA|B2BA BGEF|GABd efed|"),
                    new ABCtune("Pibddawns Gwyr Wrecsam", "4/4", "1/8", "G", " dc|B2g2 gdBG|c2e2 e2ge|"),
                    new ABCtune("Time Will End", "4/4", "1/8", "G", "|G2gf e3 e-|edBd A2GA|")
                ] as Array<ABCtune>;
            } else if (item == :Uttoxeter) {
                tuneArr = [
                    new ABCtune("Uttoxeter Swing", "4/4", "1/8", "Em", "|E2EF G2GB|A2AG FED2|"),
                    new ABCtune("Harmony 1", "4/4", "1/8", "Em", "|B2BA G2GE|F2FG ABc2|"),
                    new ABCtune("Harmony 2", "4/4", "1/8", "Em", "|e2ed B2ed-|dAde fe d/e/f|"),
                    new ABCtune("King of the Fairies", "4/4", "1/8", "EDor", "|B,2|EDEF GFGA|B2B2 G2GA|"),
                    new ABCtune("Paul's Hornpipe", "4/4", "1/8", "D", "|d2ef g2fe|f2ed- dcBA|")
                ] as Array<ABCtune>;
            }
        } else if (typeSymbol == :waltz) {
            if (item == :Belle) {
                tuneArr = [
                    new ABCtune("Belle Mere's Waltz", "3/4", "1/8", "F", "F3/2D/|C3 D F2|F3 G A2|f3 g a2|"),
                    new ABCtune("Sunday River", "3/4", "1/8", "F", "FG|A2 c3 A|G4 FG|A2 c3 A|")
                ] as Array<ABCtune>;
            } else if (item == :Farquhar) {
                tuneArr = [
                    new ABCtune("Farquhar and Hetties", "3/4", "1/8", "D", " ag|f a3 f2|d3 f ed|"),
                    new ABCtune("The Stonsay", "3/4", "1/8", "A", " ed|c3 B cd|e2 c2 A2|")
                ] as Array<ABCtune>;
            } else if (item == :Northumbrian) {
                tuneArr = [
                    new ABCtune("Sweet Helseyside", "3/4", "1/8", "G", " d2|g4 d2|B3 A G2|f4 e2|c4 Bc|"),
                    new ABCtune("Elsey's Waltz", "3/4", "1/8", "D", "AG|F3 E F2|D2 F2 A2|B2 G2 d2|"),
                    new ABCtune("Rothbury Hills", "3/4", "1/8", "G", " d2|g3 f g2|d3 B g2|A3 B A2|")
                ] as Array<ABCtune>;
            } else if (item == :Rosza) {
                tuneArr = [
                    new ABCtune("Rosza", "3/4", "1/8", "Dm", "BAF|D2 DFAd|f2 fdAD|"),
                    new ABCtune("Flatworld", "3/4", "1/8", "Am", "e de|ce Be Ac|F2 AB cA|")
                ] as Array<ABCtune>;
            }
        } else if (typeSymbol == :march) {
            if (item == :Marches1) {
                tuneArr = [
                    new ABCtune("Untitled March", "4/4", "1/8", "A", " e2|c3B A2c2|BcBA F2AF"),
                    new ABCtune("Tartan Bonnets", "4/4", "1/8", "A", "|A3B c2e2|dcde f2g2|"),
                    new ABCtune("Stony Brawl", "4/4", "1/8", "AMix", "|e3d c2A2|Bcdc B2A2|")
                ] as Array<ABCtune>;
            } else if (item == :Marches2) {
                tuneArr = [
                    new ABCtune("The Headlands", "4/4", "1/16", "A", " e3d|d2c2B2A2 Ac3 E3A|F2A2d2f2 e4 e2fg|"),
                    new ABCtune("Battle of Waterloo", "4/4", "1/16", "AMix", " e2dB|A3A A2B2 A2G2G2A2|c3d ec d4 e2fg|"),
                    new ABCtune("Flett Fae Flotta", "4/4", "1/16", "A", " f3e|c2e2c2B2 c4A3c|e3f e2c2 e4 c2e2|")
                ] as Array<ABCtune>;
            }
        } else if (typeSymbol == :special) {
            if (item == :Canadian) {
                tuneArr = [
                    new ABCtune("John MacFadyen of Melfort", "4/4", "1/16", "A", " a3f|e6A2 e3d c3B|A3a ga3 fa3 e3c|")
                ] as Array<ABCtune>;
            } else if (item == :Dashing) {
                tuneArr = [
                    new ABCtune("The Dashing White Sergeant", "4/4", "1/8", "D", " A,|D2D2 DEFG|A^GAB A2fe|"),
                    new ABCtune("Petronella", "4/4", "1/8", "D", " dA|F2AF E2AF|D2D2 D2FA|"),
                    new ABCtune("The Deveron Reel", "4/4", "1/8", "D", " a2|D2D2 FEDF|A2A2 BAFA|")
                ] as Array<ABCtune>;
            }  else if (item == :Gay) {
                tuneArr = [
                    new ABCtune("Scotland the Brave", "4/4", "1/8", "G", " D2|G2 G3/2A/ BGBd|g2 g3/2f/ fdBG|"),
                    new ABCtune("Mairi's Wedding", "4/4", "1/8", "G", "|D3/2D/ DE GAB2|AGEG BABd|"),
                    new ABCtune("Murdo's Wedding March", "4/4", "1/8", "G", " d|G2GA G2Bd|g2ec d4|"),
                    new ABCtune("Wings", "4/4", "1/8", "G", " d|G2 G3/2A/ B3d|e3/2d/ eg d2Bd|"),
                    new ABCtune("Loch Ruan", "4/4", "1/8", "G", " DE|G2Dd B2AG|A2Bc E2A3/2G/|"),
                    new ABCtune("Kelso Accordion and Fiddle Club", "4/4", "1/8", "G", "GA|B2AG D2G3/2F/|EAGE D2GA|")
                ] as Array<ABCtune>;
            } else if (item == :Special) {
                tuneArr = [
                    new ABCtune("Horse's Bransle", "2/4", "1/8", "G", "|G3/2A/ BB|cB Ac|BA GF|E2 D2|"),
                    new ABCtune("Cherkessia Kfula", "2/4", "1/8", "G", "|B B2 A|GF D2|G G2 B|c2 c2|"),
                    new ABCtune("The Swedish Masquerade", "4/4", "1/8", "G", " D2|G4 G3G|G4 A2c2|B2 B3B|")
                ] as Array<ABCtune>;
            } else if (item == :Strip) {
                tuneArr = [
                    new ABCtune("The Jig of Slurs", "6/8", "1/8", "D", "|Add dcd|Bdd Add|Bdd Add"),
                    new ABCtune("Paddy's Leather Breeches", "6/8", "1/8", "Bm", "|BBB f2e|fBB f2e|BBB f2e|"),
                    new ABCtune("Rory Macleod", "6/8", "1/8", "A", "|c2A cee|fee faa|c2A cee|")
                ] as Array<ABCtune>;
            }
        } else if (typeSymbol == :showjig) {
            if (item == :Darth) {
                tuneArr = [
                    new ABCtune("Grant Wood Reversed into My ...", "7/8", "1/8", "D", "|a2 ga fed|e2 ef B3|"),
                    new ABCtune("Luke Skywalker Walks on Sunshine", "7/8", "1/8", "A", "|A2 BA cea|f2 af ecB|")
                ] as Array<ABCtune>;
            } else if (item == :Holm) {
                tuneArr = [
                    new ABCtune("Vanagon", "3/4", "1/8", "A", "AB|c3 e ef|e3 e ag|"),
                    new ABCtune("The Holm Band Tune", "6/8", "1/8", "A", "|AGA cBA|F2A d2f|")
                ] as Array<ABCtune>;
            } else if (item == :Horizonto) {
                tuneArr = [
                    new ABCtune("Horizonto", "6/8", "1/8", "Am", "|efd ecd|BcA BGA|"),
                    new ABCtune("Dalton's Delight", "6/8", "1/8", "Em", "F|E2E FEF|G2B G2F|")
                ] as Array<ABCtune>;
            } else if (item == :Zycanthos) {
                tuneArr = [
                    new ABCtune("Zycanthos Jig", "6/8", "1/8", "Am", "|a2a gag|e2a- agg|"),
                    new ABCtune("Jig in A", "6/8", "1/8", "Am", "|EAA AGA|Bdd dcd|")
                ] as Array<ABCtune>;
            }
        } else if (typeSymbol == :showreel) {
            if (item == :Boxing) {
                tuneArr = [
                    new ABCtune("Box Club Reel", "4/4", "1/8", "Bm", "|:fedf edBA|BdAB- BdBA|"),
                    new ABCtune("John Morrison Of Assynt House", "4/4", "1/8", "ADor", "|:AAAB AAAB|e2e2 dBBd|"),
                    new ABCtune("St. Andrew's Flight",  "4/4", "1/8", "Em", "|:B2BA BdAF|EFED E4|"),
                    new ABCtune("Catharsis", "4/4", "1/8", "Gm", "|:DGGF DGGF|DFGA B/A/G AF")
                ] as Array<ABCtune>;
            } else if (item == :Congress) {
                tuneArr = [
                    new ABCtune("Prince of Wales", "4/4", "1/8", "A", "|:c2 BA A3B|ceeA fece|"),
                    new ABCtune("The Congress Reel", "4/4", "1/8", "ADor", "|:eAAA A2 Bd|eaaf gedg|"),
                    new ABCtune("Elzic's Farewell", "4/4", "1/8", "ADor", "|:e3e eAdA|c3d cAGE|"),
                    new ABCtune("Jock Broon's 70th", "4/4", "1/8", "AMix", "|:e3e efed|cA A/A/A EAce|")
                ] as Array<ABCtune>;
            } else if (item == :Islay) {
                tuneArr = [
                    new ABCtune("Intro", "4/4", "1/8", "ADor", "|Aa-a^g azz2|Gg-gf gzz2|"),
                    new ABCtune("Sleep Soond in da Mornin", "4/4", "1/8", "ADor", "|Aa-a^g a2 ef|gedB GABG|"),
                    new ABCtune("Islay Ranter's Reel no. 2", "4/4", "1/8", "ADor", "|EAAG ABcd|e2 ed eBAf|")
                ] as Array<ABCtune>;
            } else if (item == :Knockdhu) {
                tuneArr = [
                    new ABCtune("Captain Campbell", "4/4", "1/16", "Am", "|:EA3 A3B c3A B3G|DG3 G3A B3d cBAG|"),
                    new ABCtune("Knockdhu", "4/4", "1/8", "Am", "|:A,2 ED CA,A,G,|A,CEG A2 E^F|"),
                    new ABCtune("Frank's", "4/4", "1/8", "A", "|:AcBA F2 AF|EFAB cABc")
                ] as Array<ABCtune>;
            } else if (item == :Lovers) {
                tuneArr = [
                    new ABCtune("The Clumsy Lover", "4/4", "1/8", "A", "|ce e/e/e fedc|df f/f/f =gfed|"),
                    new ABCtune("The Amorous Lover", "4/4", "1/8", "AMix", "|A2cd cAcd|AccA B2BG|"),
                    new ABCtune("The Road to Errogie", "4/4", "1/8", "A", "|EA A/A/A BABc|eA A/A/A Bcec|")
                ] as Array<ABCtune>;
            } else if (item == :Maggies) {
                tuneArr = [
                    new ABCtune("Maggie's Pancakes", "4/4", "1/8", "Bm", "|fB B/B/B fgfe|dB B/B/B GBdB|"),
                    new ABCtune("The Otter's Holt", "4/4", "1/8", "Bm", "|fBBA FEFB|AFEF ABde|"),
                    new ABCtune("Hull's Reel", "4/4", "1/8", "E", "|BEEc B2Bc|BEEB cBBce|"),
                    new ABCtune("MacArthur's Road", "4/4", "1/8", "E", "|BG G/G/G Bcef|g/g/g ge fece|")
                ] as Array<ABCtune>;
            } else if (item == :Tee) {
                tuneArr = [
                    new ABCtune("Tam Lin Reel", "4/4", "1/8", "Am", "|E2AE cEAE|F2AF cFAF|"),
                    new ABCtune("Tongadale Reel", "4/4", "1/8", "Am", "AB|cBcB AEAB|cBcB AFAc|"),
                ] as Array<ABCtune>;
            }
        } else if (typeSymbol == :air) {
            if (item == :Ashokan) {
                tuneArr = [
                    new ABCtune("Ashokan Farewell", "3/4", "1/8", "D", " Ac|d3 c BA|F4 EF|G3 F ED|")
                ] as Array<ABCtune>;
            } else if (item == :Inisheer) {
                tuneArr = [
                    new ABCtune("Inisheer", "3/4", "1/8", "G", "A Bd|B3 A Bd|B3 A Bd|"),
                    new ABCtune("Slow Air", "3/4", "1/8", "D", "FE|D3 E FA|E4 FE|D2 d2 c2|")
                ] as Array<ABCtune>;
            }
        } else if (typeSymbol == :song) {
            if (item == :Auld) {
                tuneArr = [
                    new ABCtune("Auld Lang Syne", "4/4", "1/8", "F", " C2|F3E F2A2|G3F G2A3/2G/|")
                ] as Array<ABCtune>;
            } else if (item == :Happy) {
                tuneArr = [
                    new ABCtune("Happy Birthday", "3/4", "1/4", "G", "D/D/|d B G|F E c/c/|B G A|")
                ] as Array<ABCtune>;
            }
        }
        
        nTunes = tuneArr.size();
        tuneIndex = 0;
        viewTune = tuneArr[tuneIndex];
        tuneView = new TuneView();
        WatchUi.pushView(tuneView, new TuneDelegate(), WatchUi.SLIDE_IMMEDIATE);
    }
}