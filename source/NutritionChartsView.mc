using Toybox.Graphics;
using Toybox.WatchUi;
using Toybox.Application;

class NutritionChartsView extends WatchUi.View {

    var calorieGoal = 2000;


    function initialize() {

        View.initialize();
    }


    function onShow() {

        TrackerStorage.ensureCurrentDay();

        loadCalorieGoal();

        WatchUi.requestUpdate();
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


    function onUpdate(dc) {

        loadCalorieGoal();


        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_BLACK
        );

        dc.clear();


        var width = dc.getWidth();
        var cx = width / 2;


        // =================================================
        // LOAD TODAY'S DATA
        // =================================================

        var calories =
            TrackerStorage.getStoredNumber(
                "calories"
            );

        var protein =
            TrackerStorage.getStoredNumber(
                "protein"
            );

        var carbs =
            TrackerStorage.getStoredNumber(
                "carbs"
            );

        var fat =
            TrackerStorage.getStoredNumber(
                "fat"
            );


        // =================================================
        // TITLE
        // =================================================

        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            28,
            Graphics.FONT_SMALL,
            "TODAY",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =================================================
        // CALORIE PROGRESS
        // =================================================

        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            67,
            Graphics.FONT_XTINY,
            "CALORIES",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            91,
            Graphics.FONT_MEDIUM,
            calories.toString()
            + " / "
            + calorieGoal.toString(),
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // Calorie progress bar

        var calorieBarX = 70;
        var calorieBarY = 137;
        var calorieBarWidth = 250;
        var calorieBarHeight = 14;

        dc.setColor(
            Graphics.COLOR_DK_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawRectangle(
            calorieBarX,
            calorieBarY,
            calorieBarWidth,
            calorieBarHeight
        );


        var calorieFillWidth =
            (calorieBarWidth * calories)
            / calorieGoal;


        if (calorieFillWidth < 0) {
            calorieFillWidth = 0;
        }

        if (
            calorieFillWidth
            > calorieBarWidth
        ) {

            calorieFillWidth =
                calorieBarWidth;
        }


        if (calorieFillWidth > 0) {

            dc.setColor(
                Graphics.COLOR_WHITE,
                Graphics.COLOR_TRANSPARENT
            );

            dc.fillRectangle(
                calorieBarX,
                calorieBarY,
                calorieFillWidth,
                calorieBarHeight
            );
        }


        // Remaining calories

        var remaining =
            calorieGoal - calories;


        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            158,
            Graphics.FONT_XTINY,
            remaining.toString()
            + " kcal remaining",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =================================================
        // MACRO CALORIE SPLIT
        //
        // Protein = 4 kcal/g
        // Carbs   = 4 kcal/g
        // Fat     = 9 kcal/g
        // =================================================

        var proteinCalories =
            protein * 4;

        var carbCalories =
            carbs * 4;

        var fatCalories =
            fat * 9;

        var macroCalories =
            proteinCalories
            + carbCalories
            + fatCalories;


        var proteinPercent = 0;
        var carbPercent = 0;
        var fatPercent = 0;


        if (macroCalories > 0) {

            proteinPercent =
                (proteinCalories * 100)
                / macroCalories;

            carbPercent =
                (carbCalories * 100)
                / macroCalories;

            fatPercent =
                (fatCalories * 100)
                / macroCalories;
        }


        // =================================================
        // MACRO TITLE
        // =================================================

        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            198,
            Graphics.FONT_XTINY,
            "MACRO SPLIT",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =================================================
        // PROTEIN BAR
        // =================================================

        drawMacroBar(
            dc,
            222,
            "P",
            protein,
            proteinPercent
        );


        // =================================================
        // CARB BAR
        // =================================================

        drawMacroBar(
            dc,
            265,
            "C",
            carbs,
            carbPercent
        );


        // =================================================
        // FAT BAR
        // =================================================

        drawMacroBar(
            dc,
            308,
            "F",
            fat,
            fatPercent
        );


        // =================================================
        // FOOTER
        // =================================================

        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            357,
            Graphics.FONT_XTINY,
            "BACK = DASHBOARD",
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }


    // =================================================
    // DRAW ONE MACRO BAR
    // =================================================

    function drawMacroBar(
        dc,
        y,
        label,
        grams,
        percent
    ) {

        var barX = 115;
        var barWidth = 160;
        var barHeight = 10;


        // Macro label

        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            68,
            y - 8,
            Graphics.FONT_XTINY,
            label,
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // Background bar

        dc.setColor(
            Graphics.COLOR_DK_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawRectangle(
            barX,
            y,
            barWidth,
            barHeight
        );


        // Filled portion

        var fillWidth =
            (barWidth * percent)
            / 100;


        if (fillWidth < 0) {
            fillWidth = 0;
        }


        if (fillWidth > barWidth) {
            fillWidth = barWidth;
        }


        if (fillWidth > 0) {

            dc.setColor(
                Graphics.COLOR_WHITE,
                Graphics.COLOR_TRANSPARENT
            );

            dc.fillRectangle(
                barX,
                y,
                fillWidth,
                barHeight
            );
        }


        // Grams

        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            315,
            y - 10,
            Graphics.FONT_XTINY,
            grams.toString() + "g",
            Graphics.TEXT_JUSTIFY_RIGHT
        );


        // Percentage

        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            360,
            y - 10,
            Graphics.FONT_XTINY,
            percent.toString() + "%",
            Graphics.TEXT_JUSTIFY_RIGHT
        );
    }
}