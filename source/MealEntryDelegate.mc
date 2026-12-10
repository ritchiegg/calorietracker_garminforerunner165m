using Toybox.WatchUi;

class MealEntryDelegate extends WatchUi.InputDelegate {

    var view as MealEntryView;

    function initialize(v as MealEntryView) {
        InputDelegate.initialize();
        view = v;
    }

    function onKey(keyEvent) {

        var key = keyEvent.getKey();

        if (key == WatchUi.KEY_UP) {
            view.increase();
            return true;
        }

        if (key == WatchUi.KEY_DOWN) {
            view.decrease();
            return true;
        }

        if (
            key == WatchUi.KEY_ENTER ||
            key == WatchUi.KEY_START
        ) {
            view.nextField();
            return true;
        }

        if (key == WatchUi.KEY_ESC) {
            WatchUi.popView(WatchUi.SLIDE_DOWN);
            return true;
        }

        return false;
    }
}