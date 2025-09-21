import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Lang;

class TuneView extends WatchUi.View {

    var notemap as NoteMap;

    function initialize() {
        View.initialize();

        notemap = new NoteMap(viewTune.title, viewTune.metre, viewTune.length, viewTune.key, viewTune.notes);
    }


    function onLayout(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_WHITE);
        dc.setPenWidth(1);
        notemap.drawNotes(dc);
    }

    function onShow() as Void {
    }

    function onUpdate(dc as Dc) as Void {
    }
    
    function onHide() as Void {
    }

}