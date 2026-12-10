using Toybox.WatchUi;
using Toybox.Application;

class ResetTodayMenuDelegate
    extends WatchUi.Menu2InputDelegate {


    function initialize() {

        Menu2InputDelegate.initialize();
    }


    function onSelect(item) {

        var id =
            item.getId();


        if (id == null) {
            return;
        }


        var idText =
            id.toString();


        // =================================================
        // CONFIRM RESET
        // =================================================

        if (idText.equals("confirm_reset")) {

            resetToday();

            WatchUi.showToast(
                "Today reset",
                null
            );


            // Return to previous menu
            WatchUi.popView(
                WatchUi.SLIDE_DOWN
            );

            return;
        }


        // =================================================
        // CANCEL
        // =================================================

        if (idText.equals("cancel")) {

            WatchUi.popView(
                WatchUi.SLIDE_DOWN
            );

            return;
        }
    }


    // =====================================================
    // RESET TODAY'S FOOD DATA
    // =====================================================

    function resetToday() {

        // Daily totals
        Application.Storage.setValue(
            "calories",
            0
        );

        Application.Storage.setValue(
            "protein",
            0
        );

        Application.Storage.setValue(
            "carbs",
            0
        );

        Application.Storage.setValue(
            "fat",
            0
        );


        // Setting mealCount to zero makes the
        // Today's Meals list empty.
        //
        // Existing slots will simply be overwritten
        // when new meals are added.
        Application.Storage.setValue(
            "mealCount",
            0
        );
    }
}