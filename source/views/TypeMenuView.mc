import Toybox.Lang;
import Toybox.WatchUi;
using Toybox.System;

class TypeMenuView extends WatchUi.BehaviorDelegate {
    
    function initialize() {
        BehaviorDelegate.initialize();
    }

    function onSelect() {
        var menu = new WatchUi.Menu();
        menu.setTitle("Tune Type");
        menu.addItem("32 Jigs", :jig32);
        menu.addItem("32 Reels", :reel32);
        menu.addItem("48 Jigs", :jig48);
        menu.addItem("48 Reels", :reel48);
        menu.addItem("Slip Jigs", :slipjig);
        menu.addItem("Polkas", :polka);
        menu.addItem("Hornpipes", :hornpipe);
        menu.addItem("Waltzes", :waltz);
        menu.addItem("Marches", :march);
        menu.addItem("Special Sets", :special);
        menu.addItem("Show Jigs", :showjig);
        menu.addItem("Show Reels", :showreel);
        menu.addItem("Airs", :air);
        menu.addItem("Songs", :song);
        var delegate = new TypeMenuDelegate();
        WatchUi.pushView(menu, delegate, WatchUi.SLIDE_IMMEDIATE);
        return true;
    }
    
}