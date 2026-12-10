using Toybox.WatchUi;

class NutritionChartsDelegate
    extends WatchUi.InputDelegate {

    function initialize() {

        InputDelegate.initialize();
    }


    function onKey(keyEvent) {

        var key =
            keyEvent.getKey();


        // =============================================
        // DOWN = 7 DAY CALORIE HISTORY
        // =============================================

        if (
            key == WatchUi.KEY_DOWN
        ) {

            WatchUi.pushView(
                new CalorieHistoryView(),
                new CalorieHistoryDelegate(),
                WatchUi.SLIDE_UP
            );

            return true;
        }


        // =============================================
        // BACK = DASHBOARD
        // =============================================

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