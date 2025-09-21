import Toybox.Lang;
import Toybox.WatchUi;
using Toybox.System;

var typeSymbol as Symbol = :defaultSymbol;
var setSymbols as Array<Symbol> = [:defaultSymbol] as Array<Symbol>;
var setNames as Array<String> = ["Default String"] as Array<String>;

class TypeMenuDelegate extends WatchUi.MenuInputDelegate {

    function initialize() {
        MenuInputDelegate.initialize();
    }

    function onMenuItem(item) {
        var menu = new WatchUi.Menu();
        typeSymbol = item;

        if (typeSymbol == :jig32) {
            set32Jigs();
            menu.setTitle("32 Jigs");
        } else if (typeSymbol == :reel32) {
            set32Reels();
            menu.setTitle("32 Reels");
        } else if (typeSymbol == :jig48) {
            set48Jigs();
            menu.setTitle("48 Jigs");
        } else if (typeSymbol == :reel48) {
            set48Reels();
            menu.setTitle("48 Reels");
        } else if (typeSymbol == :slipjig) {
            setSlipJigs();
            menu.setTitle("Slip Jigs");
        } else if (typeSymbol == :polka) {
            setPolkas();
            menu.setTitle("Polkas");
        } else if (typeSymbol == :hornpipe) {
            setHornpipes();
            menu.setTitle("Hornpipes");
        } else if (typeSymbol == :waltz) {
            setWaltzes();
            menu.setTitle("Waltzes");
        } else if (typeSymbol == :march) {
            setMarches();
            menu.setTitle("Marches");
        } else if (typeSymbol == :special) {
            setSpecial();
            menu.setTitle("Special Sets");
        } else if (typeSymbol == :showjig) {
            setShowJigs();
            menu.setTitle("Show Jigs");
        } else if (typeSymbol == :showreel) {
            setShowReels();
            menu.setTitle("Show Reels");
        } else if (typeSymbol == :air) {
            setAirs();
            menu.setTitle("Airs");
        } else if (typeSymbol == :song) {
            setSongs();
            menu.setTitle("Song");
        }

        for (var i = 0; i < setSymbols.size(); i++) {
            menu.addItem(setNames[i], setSymbols[i]);
        }
        var delegate = new SetMenuDelegate();
        WatchUi.pushView(menu, delegate, WatchUi.SLIDE_IMMEDIATE);
    }

    function set32Jigs() as Void {
        setSymbols = [
            :Carol, :Cat, :Cumberland, :Rainbow, :Flora, :Irish, :Old, :Rory, :Soundcheck, :Dragon, :Knife, :Star
        ] as Array<Symbol>;
        setNames = [
            "Carol Gibson's", "Cat that Ate the Candle", "Cumberland Set", "Dance Above the Rainbow",
            "Flora MacAulay's", "Irish Jigs", "Old Favourite", "Rory Gallagher's", "Soundcheck Jigs",
            "Muckin' out the Dragon", "Pull the Knife", "Star Hunters"
        ] as Array<String>;
    }

    function set32Reels() as Void {
        setSymbols = [
            :Double, :Clocks, :English, :Irish, :Scots1, :Scots5, :Molecule, :ShetReels, :Transatlantic
        ] as Array<Symbol>;
        setNames = [
            "Double Flats", "Killin' Clocks", "Mostly English Reels", "Mostly Irish Reels", "Scottish Reels 1",
            "Scottish Reels 5", "Shetland Molecule", "Shetland Reels", "Transatlantic Reels" 
        ] as Array<String>;
    }

    function set48Jigs() as Void {
        setSymbols = [
            :Dusty, :Peggys
        ] as Array<Symbol>;
        setNames = [
            "Dusty Windowsills", "Peggy's Nettles"
        ] as Array<String>;
    }
    
    function set48Reels() as Void {
        setSymbols = [
            :Durrow
        ] as Array<Symbol>;
        setNames = [
            "Trip to Durrow"
        ] as Array<String>;
    }
    
    function setSlipJigs() as Void {
        setSymbols = [
            :Fox, :Whiskey
        ] as Array<Symbol>;
        setNames = [
            "Foxhunters", "Whiskey Exiles"
        ] as Array<String>;
    }
    
    function setPolkas() as Void {
        setSymbols = [
            :Angus, :Animal, :Oxo
        ] as Array<Symbol>;
        setNames = [
            "Angus Polkas", "Animal Polkas", "Oxo Reels"
        ] as Array<String>;
    }
    
    function setHornpipes() as Void {
        setSymbols = [
            :Downwards, :Morning, :Uttoxeter
        ] as Array<Symbol>;
        setNames = [
            "Downwards Robertson", "Morning Star", "Uttoxeter Swing"
        ] as Array<String>;
    }
    
    function setWaltzes() as Void {
        setSymbols = [
            :Belle, :Farquhar, :Northumbrian, :Rosza
        ] as Array<Symbol>;
        setNames = [
            "Belle Mere's", "Farquhar and Hettie's", "Northumbrian Waltzes", "Rosza"
        ] as Array<String>;
    }
    
    function setMarches() as Void {
        setSymbols = [
            :Marches1, :Marches2
        ] as Array<Symbol>;
        setNames = [
            "Marches 1", "Marches 2"
        ] as Array<String>;
    }
    
    function setSpecial() as Void {
        setSymbols = [
            :Canadian, :Dashing, :Gay, :Special, :Strip
        ] as Array<Symbol>;
        setNames = [
            "Canadian Barn Dance", "Dashing White Sergeant", "Gay Gordons", "Special Dances", "Strip The Willow"
        ] as Array<String>;
    }
    
    function setShowJigs() as Void {
        setSymbols = [
            :Darth, :Holm, :Horizonto, :Zycanthos
        ] as Array<Symbol>;
        setNames = [
            "Darth Vader's Fence", "Holm Sweet Home", "Horizonto", "Zycanthos"
        ] as Array<String>;
    }
    
    function setShowReels() as Void {
        setSymbols = [
            :Boxing, :Congress, :Islay, :Knockdhu, :Lovers, :Maggies, :Tee
        ] as Array<Symbol>;
        setNames = [
            "Boxing Flight", "Congress", "Islay in da Mornin'", "Knockdhu", "Lovers' Reels",
            "Maggie's Pancakes", "Tee Reels"
        ] as Array<String>;
    }
    
    function setAirs() as Void {
        setSymbols = [
            :Ashokan, :Inisheer
        ] as Array<Symbol>;
        setNames = [
            "Ashokan Farewell", "Inisheer"
        ] as Array<String>;
    }
    
    function setSongs() as Void {
        setSymbols = [
            :Auld, :Happy
        ] as Array<Symbol>;
        setNames = [
            "Auld Lang Syne", "Happy Birthday"
        ] as Array<String>;
    }
    
}
