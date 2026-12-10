using Toybox.Graphics;
using Toybox.WatchUi;

class MealActionView
    extends WatchUi.View {

    var mealIndex = 0;
    var selectedAction = 0;


    function initialize(index) {

        View.initialize();

        mealIndex = index;
    }


    function onShow() {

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


        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            45,
            Graphics.FONT_SMALL,
            "MEAL "
            + (mealIndex + 1).toString(),
            Graphics.TEXT_JUSTIFY_CENTER
        );


        dc.drawText(
            cx,
            95,
            Graphics.FONT_MEDIUM,
            TrackerStorage
                .getMealCalories(mealIndex)
                .toString()
                + " kcal",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            145,
            Graphics.FONT_SMALL,
            "P "
            + TrackerStorage
                .getMealProtein(mealIndex)
                .toString()
            + "   C "
            + TrackerStorage
                .getMealCarbs(mealIndex)
                .toString()
            + "   F "
            + TrackerStorage
                .getMealFat(mealIndex)
                .toString(),
            Graphics.TEXT_JUSTIFY_CENTER
        );


        drawAction(
            dc,
            220,
            "EDIT",
            0
        );

        drawAction(
            dc,
            280,
            "DELETE",
            1
        );
    }


    function drawAction(
        dc,
        y,
        label,
        actionIndex
    ) {

        var cx =
            dc.getWidth() / 2;


        if (
            selectedAction
            == actionIndex
        ) {

            dc.setColor(
                Graphics.COLOR_WHITE,
                Graphics.COLOR_TRANSPARENT
            );

            dc.drawText(
                cx,
                y,
                Graphics.FONT_MEDIUM,
                "> " + label,
                Graphics.TEXT_JUSTIFY_CENTER
            );

        } else {

            dc.setColor(
                Graphics.COLOR_DK_GRAY,
                Graphics.COLOR_TRANSPARENT
            );

            dc.drawText(
                cx,
                y,
                Graphics.FONT_SMALL,
                label,
                Graphics.TEXT_JUSTIFY_CENTER
            );
        }
    }


    function moveSelection(direction) {

        selectedAction += direction;


        if (selectedAction < 0) {
            selectedAction = 0;
        }


        if (selectedAction > 1) {
            selectedAction = 1;
        }


        WatchUi.requestUpdate();
    }


    function performAction() {

        if (selectedAction == 0) {

            var editView =
                new MealEntryView();

            editView.loadForEdit(
                mealIndex
            );


            WatchUi.pushView(
                editView,
                new MealEntryDelegate(
                    editView
                ),
                WatchUi.SLIDE_UP
            );

        } else {

            TrackerStorage.deleteMeal(
                mealIndex
            );


            WatchUi.popView(
                WatchUi.SLIDE_DOWN
            );
        }
    }
}