using Toybox.WatchUi;
using Toybox.Graphics;
using Toybox.ActivityMonitor;

class CalorieTrackerView extends WatchUi.View {

    function initialize() {
        View.initialize();
    }


    function onLayout(dc) {
    }


    function onShow() {
        WatchUi.requestUpdate();
    }


    function onUpdate(dc) {

        // =================================================
        // LOAD DATA
        // =================================================

        TrackerStorage.ensureCurrentDay();

        var caloriesConsumed =
            TrackerStorage.getStoredNumber("calories");

        var protein =
            TrackerStorage.getStoredNumber("protein");

        var carbs =
            TrackerStorage.getStoredNumber("carbs");

        var fat =
            TrackerStorage.getStoredNumber("fat");


        // =================================================
        // GARMIN CALORIES BURNED
        // =================================================

        var info =
            ActivityMonitor.getInfo();

        var caloriesBurned =
            info.calories;

        if (caloriesBurned == null) {
            caloriesBurned = 0;
        }


        // =================================================
        // ENERGY BALANCE
        // =================================================

        var balance =
            caloriesBurned - caloriesConsumed;


        // =================================================
        // RING PROGRESS
        //
        // Full circle = calories burned so far today
        //
        // Example:
        // Burned 2000
        // Consumed 1000
        // Ring = 50%
        // =================================================

        var progress = 0;


        if (caloriesBurned > 0) {

            progress =
                (caloriesConsumed * 100)
                / caloriesBurned;

        } else {

            // If Garmin burn is still zero but food
            // has been entered, show a full red ring.
            if (caloriesConsumed > 0) {
                progress = 100;
            }
        }


        if (progress < 0) {
            progress = 0;
        }


        if (progress > 100) {
            progress = 100;
        }


        // =================================================
        // SCREEN
        // =================================================

        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_BLACK
        );

        dc.clear();

        var width = dc.getWidth();
        var cx = width / 2;


        // =================================================
        // TODAY
        // =================================================

        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            18,
            Graphics.FONT_XTINY,
            "TODAY",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =================================================
        // CALORIE RING
        //
        // Background = calories burned
        // Filled arc = calories consumed
        // =================================================

        var ringCenterY = 122;
        var ringRadius = 64;

        dc.setPenWidth(8);


        // Background ring
        dc.setColor(
            Graphics.COLOR_DK_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawCircle(
            cx,
            ringCenterY,
            ringRadius
        );


        // =================================================
        // PROGRESS ARC
        // =================================================

        if (progress > 0) {

            // Surplus = red
            if (caloriesConsumed > caloriesBurned) {

                dc.setColor(
                    Graphics.COLOR_RED,
                    Graphics.COLOR_TRANSPARENT
                );

            } else {

                // Still within calories burned = green
                dc.setColor(
                    Graphics.COLOR_GREEN,
                    Graphics.COLOR_TRANSPARENT
                );
            }


            if (progress >= 100) {

                dc.drawCircle(
                    cx,
                    ringCenterY,
                    ringRadius
                );

            } else {

                var degrees =
                    (progress * 360) / 100;

                var endAngle =
                    90 - degrees;


                dc.drawArc(
                    cx,
                    ringCenterY,
                    ringRadius,
                    Graphics.ARC_CLOCKWISE,
                    90,
                    endAngle
                );
            }
        }


        dc.setPenWidth(1);


        // =================================================
        // CALORIES CONSUMED
        // =================================================

        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            95,
            Graphics.FONT_MEDIUM,
            caloriesConsumed.toString(),
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =================================================
        // DEFICIT / SURPLUS
        // =================================================

        var statusLabel = "";
        var balanceDisplay = balance;


        if (balance >= 0) {

            statusLabel =
                "CURRENT DEFICIT";

            dc.setColor(
                Graphics.COLOR_GREEN,
                Graphics.COLOR_TRANSPARENT
            );

        } else {

            statusLabel =
                "CURRENT SURPLUS";

            balanceDisplay =
                0 - balance;

            dc.setColor(
                Graphics.COLOR_RED,
                Graphics.COLOR_TRANSPARENT
            );
        }


        dc.drawText(
            cx,
            205,
            Graphics.FONT_XTINY,
            statusLabel,
            Graphics.TEXT_JUSTIFY_CENTER
        );


        dc.drawText(
            cx,
            225,
            Graphics.FONT_XTINY,
            balanceDisplay.toString()
                + " kcal",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =================================================
        // BURNED
        // =================================================

        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            247,
            Graphics.FONT_XTINY,
            "Burned "
                + caloriesBurned.toString()
                + " kcal",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =================================================
        // MACRO SEPARATORS
        // =================================================

        dc.setColor(
            Graphics.COLOR_DK_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawLine(
            150,
            290,
            150,
            326
        );

        dc.drawLine(
            240,
            290,
            240,
            326
        );


        // =================================================
        // MACROS
        // =================================================

        drawMacro(
            dc,
            105,
            286,
            "P",
            protein,
            Graphics.COLOR_BLUE
        );


        drawMacro(
            dc,
            195,
            286,
            "C",
            carbs,
            Graphics.COLOR_YELLOW
        );


        drawMacro(
            dc,
            285,
            286,
            "F",
            fat,
            Graphics.COLOR_RED
        );
    }


    // =================================================
    // MACRO
    // =================================================

    function drawMacro(
        dc,
        x,
        y,
        label,
        value,
        color
    ) {

        dc.setColor(
            color,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            x,
            y,
            Graphics.FONT_XTINY,
            label,
            Graphics.TEXT_JUSTIFY_CENTER
        );


        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            x,
            y + 26,
            Graphics.FONT_XTINY,
            value.toString() + "g",
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }


    function onHide() {
    }
}