using Toybox.WatchUi;
using Toybox.Graphics;
using Toybox.ActivityMonitor;
using Toybox.Application;

(:glance)
class CalorieTrackerGlanceView extends WatchUi.GlanceView {

    var calorieGoal = 2000;


    function initialize() {
        GlanceView.initialize();
    }


    // =================================================
    // LOAD XML LAYOUT
    // =================================================

    function onLayout(dc) {

        setLayout(
            Rez.Layouts.CalorieGlanceLayout(dc)
        );
    }


    // =================================================
    // LOAD SAVED CALORIE GOAL
    // =================================================

    function loadCalorieGoal() {

        var storedGoal =
            Application.Storage.getValue(
                "calorieGoal"
            );

        if (storedGoal != null) {
            calorieGoal = storedGoal;
        } else {
            calorieGoal = 2000;
        }
    }


    // =================================================
    // UPDATE GLANCE
    // =================================================

    function onUpdate(dc) {

        loadCalorieGoal();


        // -------------------------------------------------
        // CALORIES CONSUMED
        // -------------------------------------------------

        var consumed =
            Application.Storage.getValue("calories");

        if (consumed == null) {
            consumed = 0;
        }


        // -------------------------------------------------
        // GARMIN CALORIES BURNED
        // -------------------------------------------------

        var info =
            ActivityMonitor.getInfo();

        var burned =
            info.calories;

        if (burned == null) {
            burned = 0;
        }


        // -------------------------------------------------
        // BALANCE
        // -------------------------------------------------

        var balance =
            burned - consumed;


        // -------------------------------------------------
        // GET XML LABELS
        // -------------------------------------------------

        var titleLabel =
            View.findDrawableById("GlanceTitle")
            as WatchUi.Text;

        var caloriesLabel =
            View.findDrawableById("GlanceCalories")
            as WatchUi.Text;

        var balanceLabel =
            View.findDrawableById("GlanceBalance")
            as WatchUi.Text;


        // -------------------------------------------------
        // TITLE
        // -------------------------------------------------

        if (titleLabel != null) {

            titleLabel.setText(
                "Calories"
            );
        }


        // -------------------------------------------------
        // CONSUMED / GOAL
        // -------------------------------------------------

        if (caloriesLabel != null) {

            caloriesLabel.setText(
                consumed.toString()
                + " / "
                + calorieGoal.toString()
            );
        }


        // -------------------------------------------------
        // DEFICIT / SURPLUS VALUE
        // -------------------------------------------------

        if (balanceLabel != null) {

            if (balance >= 0) {

                balanceLabel.setColor(
                    Graphics.COLOR_GREEN
                );

                balanceLabel.setText(
                    "-"
                    + balance.toString()
                );

            } else {

                balanceLabel.setColor(
                    Graphics.COLOR_RED
                );

                balanceLabel.setText(
                    "+"
                    + (0 - balance).toString()
                );
            }
        }


        // -------------------------------------------------
        // DRAW XML LAYOUT
        // -------------------------------------------------

        GlanceView.onUpdate(dc);
    }
}