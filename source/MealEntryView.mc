using Toybox.Graphics;
using Toybox.WatchUi;

class MealEntryView extends WatchUi.View {

    var calories = 0;
    var protein = 0;
    var carbs = 0;
    var fat = 0;

    var selectedField = 0;

    // -1 means adding a new meal
    var editIndex = -1;


    function initialize() {
        View.initialize();
    }


    // =================================================
    // LOAD EXISTING MEAL FOR EDITING
    // =================================================

    function loadForEdit(index) {

        editIndex = index;

        calories =
            TrackerStorage.getMealCalories(
                index
            );

        protein =
            TrackerStorage.getMealProtein(
                index
            );

        carbs =
            TrackerStorage.getMealCarbs(
                index
            );

        fat =
            TrackerStorage.getMealFat(
                index
            );

        selectedField = 0;
    }


    function onUpdate(dc) {

        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_BLACK
        );

        dc.clear();

        var cx =
            dc.getWidth() / 2;


        // TITLE
        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            28,
            Graphics.FONT_SMALL,
            editIndex >= 0
                ? "EDIT MEAL"
                : "ADD MEAL",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        drawField(
            dc,
            70,
            "CALORIES",
            calories,
            0,
            " kcal"
        );

        drawField(
            dc,
            135,
            "PROTEIN",
            protein,
            1,
            " g"
        );

        drawField(
            dc,
            200,
            "CARBS",
            carbs,
            2,
            " g"
        );

        drawField(
            dc,
            265,
            "FAT",
            fat,
            3,
            " g"
        );


        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            335,
            Graphics.FONT_XTINY,
            "UP/DOWN change",
            Graphics.TEXT_JUSTIFY_CENTER
        );

        dc.drawText(
            cx,
            357,
            Graphics.FONT_XTINY,
            selectedField == 3
                ? "START = SAVE"
                : "START = NEXT",
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }


    function drawField(
        dc,
        y,
        label,
        value,
        fieldIndex,
        suffix
    ) {

        var cx =
            dc.getWidth() / 2;


        if (
            selectedField == fieldIndex
        ) {

            dc.setColor(
                Graphics.COLOR_WHITE,
                Graphics.COLOR_TRANSPARENT
            );

        } else {

            dc.setColor(
                Graphics.COLOR_DK_GRAY,
                Graphics.COLOR_TRANSPARENT
            );
        }


        dc.drawText(
            cx,
            y,
            Graphics.FONT_XTINY,
            label,
            Graphics.TEXT_JUSTIFY_CENTER
        );


        if (
            selectedField == fieldIndex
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
            cx,
            y + 22,
            Graphics.FONT_SMALL,
            value.toString()
            + suffix,
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }


    function increase() {

        if (selectedField == 0) {

            calories += 10;

        } else if (
            selectedField == 1
        ) {

            protein += 1;

        } else if (
            selectedField == 2
        ) {

            carbs += 1;

        } else {

            fat += 1;
        }

        WatchUi.requestUpdate();
    }


    function decrease() {

        if (selectedField == 0) {

            calories -= 10;

            if (calories < 0) {
                calories = 0;
            }

        } else if (
            selectedField == 1
        ) {

            protein -= 1;

            if (protein < 0) {
                protein = 0;
            }

        } else if (
            selectedField == 2
        ) {

            carbs -= 1;

            if (carbs < 0) {
                carbs = 0;
            }

        } else {

            fat -= 1;

            if (fat < 0) {
                fat = 0;
            }
        }

        WatchUi.requestUpdate();
    }


    function nextField() {

        if (selectedField < 3) {

            selectedField += 1;

            WatchUi.requestUpdate();

        } else {

            saveMeal();

            WatchUi.popView(
                WatchUi.SLIDE_DOWN
            );
        }
    }


    function saveMeal() {

        if (editIndex >= 0) {

            TrackerStorage.updateMeal(
                editIndex,
                calories,
                protein,
                carbs,
                fat
            );

        } else {

            TrackerStorage.addMeal(
                calories,
                protein,
                carbs,
                fat
            );
        }
    }
}