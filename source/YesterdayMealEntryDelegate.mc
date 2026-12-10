using Toybox.WatchUi;

class YesterdayMealEntryDelegate
    extends WatchUi.InputDelegate {

    var view as YesterdayMealEntryView;


    function initialize(
        v as YesterdayMealEntryView
    ) {

        InputDelegate.initialize();

        view = v;
    }


    function onKey(keyEvent) {

        var key =
            keyEvent.getKey();


        // UP
        if (key == WatchUi.KEY_UP) {

            view.increase();

            return true;
        }


        // DOWN
        if (key == WatchUi.KEY_DOWN) {

            view.decrease();

            return true;
        }


        // START
        if (
            key == WatchUi.KEY_ENTER ||
            key == WatchUi.KEY_START
        ) {

            view.nextField();

            return true;
        }


        // BACK = cancel
        if (key == WatchUi.KEY_ESC) {

            WatchUi.popView(
                WatchUi.SLIDE_DOWN
            );

            return true;
        }


        return false;
    }
}