using Toybox.WatchUi;

class MacroHistoryDelegate
    extends WatchUi.InputDelegate {

    function initialize() {

        InputDelegate.initialize();
    }


    function onKey(keyEvent) {

        var key =
            keyEvent.getKey();


        // BACK = DEFICIT HISTORY
        if (
            key == WatchUi.KEY_ESC
        ) {

            WatchUi.popView(
                WatchUi.SLIDE_DOWN
            );

            return true;
        }


        return false;
    }
}