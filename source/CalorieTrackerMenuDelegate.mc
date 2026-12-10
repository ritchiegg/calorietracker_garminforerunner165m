using Toybox.WatchUi;

class CalorieTrackerMenuDelegate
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
        // SETTINGS
        // =================================================

        if (idText.equals("settings")) {

            var settingsView =
                new SettingsView();

            WatchUi.pushView(
                settingsView,
                new SettingsDelegate(settingsView),
                WatchUi.SLIDE_UP
            );

            return;
        }


        // =================================================
        // ADD TO YESTERDAY
        // =================================================

        if (idText.equals("yesterday")) {

            var yesterdayView =
                new YesterdayMealEntryView();

            WatchUi.pushView(
                yesterdayView,
                new YesterdayMealEntryDelegate(
                    yesterdayView
                ),
                WatchUi.SLIDE_UP
            );

            return;
        }


        // =================================================
        // RESET TODAY
        // =================================================

        if (idText.equals("reset")) {

            var resetMenu =
                new WatchUi.Menu2({
                    :title => "Reset Today?"
                });


            resetMenu.addItem(
                new WatchUi.MenuItem(
                    "Yes, reset",
                    "Clear today's meals",
                    "confirm_reset",
                    null
                )
            );


            resetMenu.addItem(
                new WatchUi.MenuItem(
                    "Cancel",
                    "Keep today's data",
                    "cancel",
                    null
                )
            );


            WatchUi.pushView(
                resetMenu,
                new ResetTodayMenuDelegate(),
                WatchUi.SLIDE_UP
            );

            return;
        }


        // =================================================
        // ABOUT
        // =================================================

        if (idText.equals("about")) {

            WatchUi.showToast(
                "Calorie Tracker",
                null
            );

            return;
        }
    }
}