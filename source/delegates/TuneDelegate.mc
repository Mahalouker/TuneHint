import Toybox.WatchUi;
import Toybox.Lang;

class TuneDelegate extends WatchUi.BehaviorDelegate {

    function initialize() {
        BehaviorDelegate.initialize();
    }

    function onNextPage() {
        if (tuneIndex < nTunes - 1) {
            tuneIndex++;
            viewTune = tuneArr[tuneIndex];
            tuneView = new TuneView();
            WatchUi.switchToView(tuneView, new TuneDelegate(), WatchUi.SLIDE_IMMEDIATE);
        }
        return true;
    }

    function onPreviousPage() {
        if (tuneIndex > 0) {
            tuneIndex--;
            viewTune = tuneArr[tuneIndex];
            tuneView = new TuneView();
            WatchUi.switchToView(tuneView, new TuneDelegate(), WatchUi.SLIDE_IMMEDIATE);
        }
        return true;
    }

    function onBack() {
        WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
        return true;
    }
}