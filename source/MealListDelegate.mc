using Toybox.WatchUi;

class MealListDelegate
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

            if (
                TrackerStorage.getMealCount()
                == 0
            ) {
                return true;
            }


            var actionView =
                new MealActionView(
                    view.getSelectedIndex()
                );


            WatchUi.pushView(
                actionView,
                new MealActionDelegate(
                    actionView
                ),
                WatchUi.SLIDE_UP
            );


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