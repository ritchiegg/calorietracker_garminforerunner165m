using Toybox.WatchUi;
using Toybox.Graphics;
using Toybox.Application;

class SettingsView extends WatchUi.View {

    var calorieGoal = 2000;
    var proteinGoal = 100;

    // 0 = calories
    // 1 = protein
    var selectedField = 0;


    function initialize() {

        View.initialize();

        var storedCalories =
            Application.Storage.getValue("calorieGoal");

        var storedProtein =
            Application.Storage.getValue("proteinGoal");


        if (storedCalories != null) {
            calorieGoal = storedCalories;
        }

        if (storedProtein != null) {
            proteinGoal = storedProtein;
        }
    }


    function onUpdate(dc) {

        var w = dc.getWidth();
        var centerX = w / 2;


        // =================================================
        // BACKGROUND
        // =================================================

        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_BLACK
        );

        dc.clear();


        // =================================================
        // TITLE
        // =================================================

        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            centerX,
            28,
            Graphics.FONT_XTINY,
            "DAILY GOALS",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =================================================
        // CALORIE GOAL
        // =================================================

        if (selectedField == 0) {

            dc.setColor(
                Graphics.COLOR_GREEN,
                Graphics.COLOR_TRANSPARENT
            );

        } else {

            dc.setColor(
                Graphics.COLOR_LT_GRAY,
                Graphics.COLOR_TRANSPARENT
            );
        }


        dc.drawText(
            centerX,
            90,
            Graphics.FONT_XTINY,
            "CALORIES",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            centerX,
            116,
            Graphics.FONT_MEDIUM,
            calorieGoal.toString(),
            Graphics.TEXT_JUSTIFY_CENTER
        );


        dc.setColor(
            Graphics.COLOR_DK_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            centerX,
            158,
            Graphics.FONT_XTINY,
            "kcal",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =================================================
        // PROTEIN GOAL
        // =================================================

        if (selectedField == 1) {

            dc.setColor(
                Graphics.COLOR_GREEN,
                Graphics.COLOR_TRANSPARENT
            );

        } else {

            dc.setColor(
                Graphics.COLOR_LT_GRAY,
                Graphics.COLOR_TRANSPARENT
            );
        }


        dc.drawText(
            centerX,
            210,
            Graphics.FONT_XTINY,
            "PROTEIN",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            centerX,
            236,
            Graphics.FONT_MEDIUM,
            proteinGoal.toString(),
            Graphics.TEXT_JUSTIFY_CENTER
        );


        dc.setColor(
            Graphics.COLOR_DK_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            centerX,
            278,
            Graphics.FONT_XTINY,
            "g",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =================================================
        // CONTROLS
        // =================================================

        dc.setColor(
            Graphics.COLOR_DK_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            centerX,
            330,
            Graphics.FONT_XTINY,
            "UP / DOWN  Adjust",
            Graphics.TEXT_JUSTIFY_CENTER
        );

        dc.drawText(
            centerX,
            352,
            Graphics.FONT_XTINY,
            selectedField == 0
                ? "START  Next"
                : "START  Save",
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }


    // =================================================
    // INCREASE
    // =================================================

    function increase() {

        if (selectedField == 0) {

            calorieGoal += 50;

            if (calorieGoal > 5000) {
                calorieGoal = 5000;
            }

        } else {

            proteinGoal += 5;

            if (proteinGoal > 300) {
                proteinGoal = 300;
            }
        }

        WatchUi.requestUpdate();
    }


    // =================================================
    // DECREASE
    // =================================================

    function decrease() {

        if (selectedField == 0) {

            calorieGoal -= 50;

            if (calorieGoal < 500) {
                calorieGoal = 500;
            }

        } else {

            proteinGoal -= 5;

            if (proteinGoal < 0) {
                proteinGoal = 0;
            }
        }

        WatchUi.requestUpdate();
    }


    // =================================================
    // NEXT / SAVE
    // =================================================

    function nextField() {

        if (selectedField == 0) {

            selectedField = 1;

            WatchUi.requestUpdate();

            return;
        }


        saveGoals();
    }


    // =================================================
    // SAVE
    // =================================================

    function saveGoals() {

        Application.Storage.setValue(
            "calorieGoal",
            calorieGoal
        );

        Application.Storage.setValue(
            "proteinGoal",
            proteinGoal
        );

        WatchUi.popView(
            WatchUi.SLIDE_DOWN
        );
    }
}