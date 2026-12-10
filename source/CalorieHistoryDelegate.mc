using Toybox.WatchUi;

class CalorieHistoryDelegate
    extends WatchUi.InputDelegate {

    function initialize() {

        InputDelegate.initialize();
    }


    function onKey(keyEvent) {

        var key =
            keyEvent.getKey();


        // =================================================
        // DOWN = DEFICIT HISTORY
        // =================================================

        if (
            key == WatchUi.KEY_DOWN
        ) {

            WatchUi.pushView(
                new DeficitHistoryView(),
                new DeficitHistoryDelegate(),
                WatchUi.SLIDE_UP
            );

            return true;
        }


        // =================================================
        // BACK = NUTRITION CHART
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