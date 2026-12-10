using Toybox.Graphics;
using Toybox.WatchUi;
using Toybox.Application;

class CalorieHistoryView extends WatchUi.View {

    var calorieGoal = 2000;

    function initialize() {
        View.initialize();
    }

    function onShow() {

        TrackerStorage.ensureCurrentDay();

        loadCalorieGoal();

        WatchUi.requestUpdate();
    }


    // =============================================
    // LOAD SAVED CALORIE GOAL
    // =============================================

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


        // =============================================
        // TITLE
        // =============================================

        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            28,
            Graphics.FONT_SMALL,
            "7 DAY CALORIES",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =============================================
        // FIND GRAPH MAXIMUM
        // =============================================

        var todayCalories =
            TrackerStorage.getStoredNumber(
                "calories"
            );

        var maxValue = calorieGoal;

        if (todayCalories > maxValue) {
            maxValue = todayCalories;
        }


        // Check previous 6 days
        for (
            var i = 0;
            i < 6;
            i += 1
        ) {

            var value =
                TrackerStorage.getHistoryCalories(i);

            if (value != null) {

                if (value > maxValue) {
                    maxValue = value;
                }
            }
        }


        // Give graph a little space above highest value
        maxValue =
            (maxValue * 110) / 100;

        if (maxValue < calorieGoal) {
            maxValue = calorieGoal;
        }


        // =============================================
        // GRAPH AREA
        // =============================================

        var graphLeft = 48;
        var graphRight = 345;

        var graphTop = 82;
        var graphBottom = 292;

        var graphHeight =
            graphBottom - graphTop;


        // Axis
        dc.setColor(
            Graphics.COLOR_DK_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawLine(
            graphLeft,
            graphTop,
            graphLeft,
            graphBottom
        );

        dc.drawLine(
            graphLeft,
            graphBottom,
            graphRight,
            graphBottom
        );


        // =============================================
        // CALORIE GOAL LINE
        // =============================================

        var goalY =
            graphBottom
            - (
                calorieGoal
                * graphHeight
                / maxValue
            );


        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawLine(
            graphLeft,
            goalY,
            graphRight,
            goalY
        );


        dc.drawText(
            42,
            goalY - 8,
            Graphics.FONT_XTINY,
            calorieGoal.toString(),
            Graphics.TEXT_JUSTIFY_RIGHT
        );


        // =============================================
        // BAR SETTINGS
        // =============================================

        var barWidth = 26;
        var spacing = 14;

        var startX = 61;


        // =============================================
        // SIX PREVIOUS DAYS
        // =============================================

        for (
            var column = 0;
            column < 6;
            column += 1
        ) {

            var historyIndex =
                5 - column;

            var calories =
                TrackerStorage.getHistoryCalories(
                    historyIndex
                );

            var x =
                startX
                + column
                * (barWidth + spacing);


            if (calories != null) {

                drawBar(
                    dc,
                    x,
                    graphBottom,
                    graphHeight,
                    barWidth,
                    calories,
                    maxValue
                );

            } else {

                dc.setColor(
                    Graphics.COLOR_DK_GRAY,
                    Graphics.COLOR_TRANSPARENT
                );

                dc.drawRectangle(
                    x,
                    graphBottom - 3,
                    barWidth,
                    3
                );
            }


            dc.setColor(
                Graphics.COLOR_LT_GRAY,
                Graphics.COLOR_TRANSPARENT
            );

            dc.drawText(
                x + (barWidth / 2),
                302,
                Graphics.FONT_XTINY,
                (6 - column).toString(),
                Graphics.TEXT_JUSTIFY_CENTER
            );
        }


        // =============================================
        // TODAY
        // =============================================

        var todayX =
            startX
            + 6
            * (barWidth + spacing);


        drawBar(
            dc,
            todayX,
            graphBottom,
            graphHeight,
            barWidth,
            todayCalories,
            maxValue
        );


        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            todayX + (barWidth / 2),
            302,
            Graphics.FONT_XTINY,
            "T",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =============================================
        // FOOTER
        // =============================================

        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            332,
            Graphics.FONT_XTINY,
            "6 DAYS AGO          TODAY",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        dc.drawText(
            cx,
            357,
            Graphics.FONT_XTINY,
            "BACK = NUTRITION",
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }


    // =============================================
    // DRAW BAR
    // =============================================

    function drawBar(
        dc,
        x,
        graphBottom,
        graphHeight,
        barWidth,
        calories,
        maxValue
    ) {

        var height =
            calories
            * graphHeight
            / maxValue;


        if (height < 0) {
            height = 0;
        }


        if (height > graphHeight) {
            height = graphHeight;
        }


        if (height > 0) {

            dc.setColor(
                Graphics.COLOR_WHITE,
                Graphics.COLOR_TRANSPARENT
            );

            dc.fillRectangle(
                x,
                graphBottom - height,
                barWidth,
                height
            );
        }
    }
}