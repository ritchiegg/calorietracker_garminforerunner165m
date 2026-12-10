using Toybox.WatchUi;

class MealActionDelegate
    extends WatchUi.InputDelegate {

    var view;


    function initialize(v) {

        InputDelegate.initialize();

        view = v;
    }


    function onKey(keyEvent) {

        var key =
            keyEvent.getKey();


        if (
            key == WatchUi.KEY_UP
        ) {

            view.moveSelection(-1);

            return true;
        }


        if (
            key == WatchUi.KEY_DOWN
        ) {

            view.moveSelection(1);

            return true;
        }


        if (
            key == WatchUi.KEY_ENTER ||
            key == WatchUi.KEY_START
        ) {

            view.performAction();

            return true;
        }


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