using Toybox.WatchUi;

class DeficitHistoryDelegate
    extends WatchUi.InputDelegate {

    function initialize() {

        InputDelegate.initialize();
    }


    function onKey(keyEvent) {

        var key =
            keyEvent.getKey();


        // =================================================
        // DOWN = 7 DAY MACROS
        // =================================================

        if (
            key == WatchUi.KEY_DOWN
        ) {

            WatchUi.pushView(
                new MacroHistoryView(),
                new MacroHistoryDelegate(),
                WatchUi.SLIDE_UP
            );

            return true;
        }


        // =================================================
        // BACK = 7 DAY CALORIES
        // =================================================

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