using Toybox.WatchUi;

class CalorieTrackerDelegate extends WatchUi.BehaviorDelegate {

    function initialize() {
        BehaviorDelegate.initialize();
    }


    // =================================================
    // START -> ADD MEAL
    // =================================================

    function onSelect() {

        var mealView = new MealEntryView();

        WatchUi.pushView(
            mealView,
            new MealEntryDelegate(mealView),
            WatchUi.SLIDE_UP
        );

        return true;
    }


    // =================================================
    // DOWN -> TODAY'S MEALS
    // =================================================

    function onNextPage() {

        var listView = new MealListView();

        WatchUi.pushView(
            listView,
            new MealListDelegate(listView),
            WatchUi.SLIDE_UP
        );

        return true;
    }


    // =================================================
    // UP -> NUTRITION CHARTS
    // =================================================

    function onPreviousPage() {

        var chartView = new NutritionChartsView();

        WatchUi.pushView(
            chartView,
            new NutritionChartsDelegate(),
            WatchUi.SLIDE_DOWN
        );

        return true;
    }


    // =================================================
    // HOLD UP / MENU
    // =================================================

    function onMenu() {

        var menu =
            new WatchUi.Menu2({
                :title => "Calorie Tracker"
            });


        menu.addItem(
            new WatchUi.MenuItem(
                "Settings",
                "Goals & preferences",
                "settings",
                null
            )
        );


        menu.addItem(
            new WatchUi.MenuItem(
                "Add to Yesterday",
                "Late meal / correction",
                "yesterday",
                null
            )
        );


        menu.addItem(
            new WatchUi.MenuItem(
                "Reset Today",
                "Clear today's meals",
                "reset",
                null
            )
        );


        menu.addItem(
            new WatchUi.MenuItem(
                "About",
                "Calorie Tracker",
                "about",
                null
            )
        );


        WatchUi.pushView(
            menu,
            new CalorieTrackerMenuDelegate(),
            WatchUi.SLIDE_UP
        );

        return true;
    }
}