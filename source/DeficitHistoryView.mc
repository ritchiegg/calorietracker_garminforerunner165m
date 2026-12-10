using Toybox.Graphics;
using Toybox.WatchUi;
using Toybox.ActivityMonitor;
using Toybox.Time;
using Toybox.Time.Gregorian;

class DeficitHistoryView extends WatchUi.View {

    function initialize() {
        View.initialize();
    }


    function onShow() {

        TrackerStorage.ensureCurrentDay();

        WatchUi.requestUpdate();
    }


    // =================================================
    // DATE HELPERS
    // =================================================

    function twoDigits(value) {

        if (value < 10) {
            return "0" + value.toString();
        }

        return value.toString();
    }


    function momentToDateKey(moment) {

        if (moment == null) {
            return null;
        }

        var info = Gregorian.info(
            moment,
            Time.FORMAT_SHORT
        );

        return info.year.toString()
            + "-"
            + twoDigits(info.month)
            + "-"
            + twoDigits(info.day);
    }


    // =================================================
    // FIND GARMIN BURN FOR A SPECIFIC DATE
    // =================================================

    function getGarminBurnForDate(dateKey) {

        var history =
            ActivityMonitor.getHistory();


        for (
            var i = 0;
            i < history.size();
            i += 1
        ) {

            var item = history[i];

            if (
                item.startOfDay != null &&
                item.calories != null
            ) {

                var garminDate =
                    momentToDateKey(
                        item.startOfDay
                    );


                if (
                    garminDate != null &&
                    garminDate.equals(
                        dateKey
                    )
                ) {

                    return item.calories;
                }
            }
        }


        return null;
    }


    // =================================================
    // MAIN DRAW
    // =================================================

    function onUpdate(dc) {

        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_BLACK
        );

        dc.clear();


        var width = dc.getWidth();
        var cx = width / 2;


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
            "7 DAY DEFICIT",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =================================================
        // DATA ARRAYS
        //
        // index 0 = 6 days ago
        // ...
        // index 5 = yesterday
        // index 6 = today
        // =================================================

        var deficits = [
            null,
            null,
            null,
            null,
            null,
            null,
            null
        ];


        // =================================================
        // HISTORICAL DAYS
        // =================================================

        for (
            var column = 0;
            column < 6;
            column += 1
        ) {

            var historyIndex =
                5 - column;


            var foodDate =
                TrackerStorage.getHistoryDate(
                    historyIndex
                );


            var consumed =
                TrackerStorage.getHistoryCalories(
                    historyIndex
                );


            if (
                foodDate != null &&
                consumed != null
            ) {

                var burned =
                    getGarminBurnForDate(
                        foodDate.toString()
                    );


                if (burned != null) {

                    deficits[column] =
                        burned - consumed;
                }
            }
        }


        // =================================================
        // TODAY
        // =================================================

        var info =
            ActivityMonitor.getInfo();


        var burnedToday =
            info.calories;


        if (burnedToday == null) {
            burnedToday = 0;
        }


        var consumedToday =
            TrackerStorage.getStoredNumber(
                "calories"
            );


        deficits[6] =
            burnedToday
            - consumedToday;


        // =================================================
        // FIND MAX ABSOLUTE VALUE
        //
        // We use this to scale both deficits and surpluses.
        // =================================================

        var maxAbs = 500;


        for (
            var i = 0;
            i < 7;
            i += 1
        ) {

            if (deficits[i] != null) {

                var value =
                    deficits[i];


                if (value < 0) {
                    value = 0 - value;
                }


                if (value > maxAbs) {
                    maxAbs = value;
                }
            }
        }


        // Add 15% visual breathing room
        maxAbs =
            (maxAbs * 115) / 100;


        if (maxAbs < 500) {
            maxAbs = 500;
        }


        // =================================================
        // GRAPH AREA
        // =================================================

        var graphLeft = 48;
        var graphRight = 345;

        var graphTop = 82;
        var graphBottom = 294;

        var zeroY =
            (graphTop + graphBottom) / 2;

        var halfHeight =
            zeroY - graphTop;


        // =================================================
        // ZERO LINE
        // =================================================

        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawLine(
            graphLeft,
            zeroY,
            graphRight,
            zeroY
        );


        dc.drawText(
            42,
            zeroY - 8,
            Graphics.FONT_XTINY,
            "0",
            Graphics.TEXT_JUSTIFY_RIGHT
        );


        // Positive label
        dc.setColor(
            Graphics.COLOR_DK_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            48,
            graphTop - 4,
            Graphics.FONT_XTINY,
            "DEFICIT",
            Graphics.TEXT_JUSTIFY_LEFT
        );


        // Negative label
        dc.drawText(
            48,
            graphBottom - 18,
            Graphics.FONT_XTINY,
            "SURPLUS",
            Graphics.TEXT_JUSTIFY_LEFT
        );


        // =================================================
        // DRAW SEVEN BARS
        // =================================================

        var barWidth = 26;
        var spacing = 14;
        var startX = 61;


        for (
            var column = 0;
            column < 7;
            column += 1
        ) {

            var x =
                startX
                + column
                * (barWidth + spacing);


            var deficit =
                deficits[column];


            if (deficit != null) {

                drawDeficitBar(
                    dc,
                    x,
                    zeroY,
                    halfHeight,
                    barWidth,
                    deficit,
                    maxAbs
                );

            } else {

                // No data marker
                dc.setColor(
                    Graphics.COLOR_DK_GRAY,
                    Graphics.COLOR_TRANSPARENT
                );

                dc.drawLine(
                    x,
                    zeroY,
                    x + barWidth,
                    zeroY
                );
            }


            // =============================================
            // DAY LABEL
            // =============================================

            dc.setColor(
                column == 6
                    ? Graphics.COLOR_WHITE
                    : Graphics.COLOR_LT_GRAY,
                Graphics.COLOR_TRANSPARENT
            );


            if (column == 6) {

                dc.drawText(
                    x + (barWidth / 2),
                    306,
                    Graphics.FONT_XTINY,
                    "T",
                    Graphics.TEXT_JUSTIFY_CENTER
                );

            } else {

                dc.drawText(
                    x + (barWidth / 2),
                    306,
                    Graphics.FONT_XTINY,
                    (6 - column).toString(),
                    Graphics.TEXT_JUSTIFY_CENTER
                );
            }
        }


        // =================================================
        // TODAY'S CURRENT BALANCE
        // =================================================

        var todayValue =
            deficits[6];


        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );


        dc.drawText(
            cx,
            330,
            Graphics.FONT_XTINY,
            "TODAY "
            + todayValue.toString()
            + " kcal",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );


        dc.drawText(
            cx,
            355,
            Graphics.FONT_XTINY,
            "BACK = CALORIES",
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }


    // =================================================
    // DRAW DEFICIT / SURPLUS BAR
    //
    // Positive = above zero
    // Negative = below zero
    // =================================================

    function drawDeficitBar(
        dc,
        x,
        zeroY,
        halfHeight,
        barWidth,
        value,
        maxAbs
    ) {

        var absValue = value;


        if (absValue < 0) {
            absValue = 0 - absValue;
        }


        var height =
            absValue
            * halfHeight
            / maxAbs;


        if (height < 2 && absValue > 0) {
            height = 2;
        }


        if (height > halfHeight) {
            height = halfHeight;
        }


        // =================================================
        // DEFICIT
        // =================================================

        if (value >= 0) {

            dc.setColor(
                Graphics.COLOR_WHITE,
                Graphics.COLOR_TRANSPARENT
            );


            dc.fillRectangle(
                x,
                zeroY - height,
                barWidth,
                height
            );

        } else {

            // =================================================
            // SURPLUS
            // =================================================

            dc.setColor(
                Graphics.COLOR_LT_GRAY,
                Graphics.COLOR_TRANSPARENT
            );


            dc.fillRectangle(
                x,
                zeroY,
                barWidth,
                height
            );
        }
    }
}