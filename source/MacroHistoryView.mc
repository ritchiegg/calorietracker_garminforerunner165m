using Toybox.Graphics;
using Toybox.WatchUi;

class MacroHistoryView extends WatchUi.View {

    function initialize() {

        View.initialize();
    }


    function onShow() {

        TrackerStorage.ensureCurrentDay();

        WatchUi.requestUpdate();
    }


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
            24,
            Graphics.FONT_SMALL,
            "7 DAY MACROS",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =================================================
        // PROTEIN
        // =================================================

        drawMacroSection(
            dc,
            0,
            "PROTEIN",
            58,
            138
        );


        // =================================================
        // CARBS
        // =================================================

        drawMacroSection(
            dc,
            1,
            "CARBS",
            158,
            238
        );


        // =================================================
        // FAT
        // =================================================

        drawMacroSection(
            dc,
            2,
            "FAT",
            258,
            338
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
            359,
            Graphics.FONT_XTINY,
            "BACK = DEFICIT",
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }


    // =================================================
    // DRAW ONE MACRO HISTORY SECTION
    //
    // macroType:
    // 0 = protein
    // 1 = carbs
    // 2 = fat
    // =================================================

    function drawMacroSection(
        dc,
        macroType,
        label,
        top,
        bottom
    ) {

        var graphLeft = 63;
        var graphRight = 337;

        var graphTop = top + 24;
        var graphBottom = bottom;

        var graphHeight =
            graphBottom - graphTop;


        // =================================================
        // TODAY VALUE
        // =================================================

        var todayValue =
            getTodayMacro(
                macroType
            );


        // =================================================
        // FIND MAXIMUM VALUE
        // =================================================

        var maxValue = todayValue;


        for (
            var i = 0;
            i < 6;
            i += 1
        ) {

            var historyValue =
                getHistoryMacro(
                    macroType,
                    i
                );


            if (
                historyValue != null &&
                historyValue > maxValue
            ) {

                maxValue =
                    historyValue;
            }
        }


        // Prevent divide-by-zero
        if (maxValue < 1) {
            maxValue = 1;
        }


        // Add a little visual headroom
        maxValue =
            (maxValue * 115) / 100;


        if (maxValue < 1) {
            maxValue = 1;
        }


        // =================================================
        // LABEL
        // =================================================

        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            54,
            top,
            Graphics.FONT_XTINY,
            label,
            Graphics.TEXT_JUSTIFY_LEFT
        );


        // Today amount on right
        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            337,
            top,
            Graphics.FONT_XTINY,
            todayValue.toString() + " g",
            Graphics.TEXT_JUSTIFY_RIGHT
        );


        // =================================================
        // BASELINE
        // =================================================

        dc.setColor(
            Graphics.COLOR_DK_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawLine(
            graphLeft,
            graphBottom,
            graphRight,
            graphBottom
        );


        // =================================================
        // DRAW 6 PREVIOUS DAYS
        // =================================================

        var barWidth = 22;
        var spacing = 16;
        var startX = 70;


        for (
            var column = 0;
            column < 6;
            column += 1
        ) {

            var historyIndex =
                5 - column;


            var value =
                getHistoryMacro(
                    macroType,
                    historyIndex
                );


            var x =
                startX
                + column
                * (barWidth + spacing);


            if (value != null) {

                drawBar(
                    dc,
                    x,
                    graphBottom,
                    graphHeight,
                    barWidth,
                    value,
                    maxValue,
                    false
                );

            } else {

                // Tiny marker for missing day
                dc.setColor(
                    Graphics.COLOR_DK_GRAY,
                    Graphics.COLOR_TRANSPARENT
                );

                dc.fillRectangle(
                    x,
                    graphBottom - 2,
                    barWidth,
                    2
                );
            }
        }


        // =================================================
        // TODAY BAR
        // =================================================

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
            todayValue,
            maxValue,
            true
        );
    }


    // =================================================
    // DRAW ONE BAR
    // =================================================

    function drawBar(
        dc,
        x,
        graphBottom,
        graphHeight,
        barWidth,
        value,
        maxValue,
        isToday
    ) {

        var height =
            value
            * graphHeight
            / maxValue;


        if (
            height < 2 &&
            value > 0
        ) {

            height = 2;
        }


        if (height > graphHeight) {

            height = graphHeight;
        }


        if (isToday) {

            dc.setColor(
                Graphics.COLOR_WHITE,
                Graphics.COLOR_TRANSPARENT
            );

        } else {

            dc.setColor(
                Graphics.COLOR_LT_GRAY,
                Graphics.COLOR_TRANSPARENT
            );
        }


        if (height > 0) {

            dc.fillRectangle(
                x,
                graphBottom - height,
                barWidth,
                height
            );
        }
    }


    // =================================================
    // TODAY VALUE
    // =================================================

    function getTodayMacro(
        macroType
    ) {

        if (macroType == 0) {

            return TrackerStorage
                .getStoredNumber(
                    "protein"
                );

        } else if (
            macroType == 1
        ) {

            return TrackerStorage
                .getStoredNumber(
                    "carbs"
                );

        } else {

            return TrackerStorage
                .getStoredNumber(
                    "fat"
                );
        }
    }


    // =================================================
    // HISTORICAL VALUE
    // =================================================

    function getHistoryMacro(
        macroType,
        index
    ) {

        if (macroType == 0) {

            return TrackerStorage
                .getHistoryProtein(
                    index
                );

        } else if (
            macroType == 1
        ) {

            return TrackerStorage
                .getHistoryCarbs(
                    index
                );

        } else {

            return TrackerStorage
                .getHistoryFat(
                    index
                );
        }
    }
}