using Toybox.Graphics;
using Toybox.WatchUi;

class MealListView extends WatchUi.View {

    var selectedIndex = 0;
    var topIndex = 0;


    function initialize() {

        View.initialize();
    }


    function onShow() {

        var count =
            TrackerStorage.getMealCount();

        if (count == 0) {

            selectedIndex = 0;
            topIndex = 0;

        } else if (
            selectedIndex >= count
        ) {

            selectedIndex =
                count - 1;
        }

        WatchUi.requestUpdate();
    }


    function onUpdate(dc) {

        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_BLACK
        );

        dc.clear();


        var cx =
            dc.getWidth() / 2;

        var count =
            TrackerStorage.getMealCount();


        // TITLE
        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            32,
            Graphics.FONT_SMALL,
            "TODAY'S MEALS",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        if (count == 0) {

            dc.setColor(
                Graphics.COLOR_LT_GRAY,
                Graphics.COLOR_TRANSPARENT
            );

            dc.drawText(
                cx,
                170,
                Graphics.FONT_SMALL,
                "No meals yet",
                Graphics.TEXT_JUSTIFY_CENTER
            );

            return;
        }


        // Keep selected meal visible
        if (
            selectedIndex < topIndex
        ) {

            topIndex =
                selectedIndex;
        }

        if (
            selectedIndex
            > topIndex + 3
        ) {

            topIndex =
                selectedIndex - 3;
        }


        // Show four meals at once
        for (
            var row = 0;
            row < 4;
            row += 1
        ) {

            var index =
                topIndex + row;

            if (index >= count) {
                break;
            }


            var y =
                80 + (row * 65);


            if (
                index == selectedIndex
            ) {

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


            dc.drawText(
                60,
                y,
                Graphics.FONT_XTINY,
                index == selectedIndex
                    ? "> MEAL "
                        + (index + 1).toString()
                    : "  MEAL "
                        + (index + 1).toString(),
                Graphics.TEXT_JUSTIFY_LEFT
            );


            dc.drawText(
                330,
                y,
                Graphics.FONT_SMALL,
                TrackerStorage
                    .getMealCalories(index)
                    .toString()
                    + " kcal",
                Graphics.TEXT_JUSTIFY_RIGHT
            );


            dc.setColor(
                Graphics.COLOR_DK_GRAY,
                Graphics.COLOR_TRANSPARENT
            );

            dc.drawText(
                330,
                y + 27,
                Graphics.FONT_XTINY,
                "P"
                + TrackerStorage
                    .getMealProtein(index)
                    .toString()
                + " C"
                + TrackerStorage
                    .getMealCarbs(index)
                    .toString()
                + " F"
                + TrackerStorage
                    .getMealFat(index)
                    .toString(),
                Graphics.TEXT_JUSTIFY_RIGHT
            );
        }


        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            350,
            Graphics.FONT_XTINY,
            "START = OPTIONS",
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }


    function moveSelection(direction) {

        var count =
            TrackerStorage.getMealCount();


        if (count == 0) {
            return;
        }


        selectedIndex += direction;


        if (selectedIndex < 0) {
            selectedIndex = 0;
        }


        if (
            selectedIndex >= count
        ) {

            selectedIndex =
                count - 1;
        }


        WatchUi.requestUpdate();
    }


    function getSelectedIndex() {

        return selectedIndex;
    }
}