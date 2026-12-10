using Toybox.WatchUi;
using Toybox.Graphics;
using Toybox.Application;

class YesterdayMealEntryView extends WatchUi.View {

    var calories = 0;
    var protein = 0;
    var carbs = 0;
    var fat = 0;

    // 0 = calories
    // 1 = protein
    // 2 = carbs
    // 3 = fat
    var selectedField = 0;


    function initialize() {

        View.initialize();
    }


    function onShow() {

        // This forces yesterday to be archived first
        // if we just crossed midnight.
        TrackerStorage.ensureCurrentDay();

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


        // =================================================
        // TITLE
        // =================================================

        dc.setColor(
            Graphics.COLOR_LT_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            25,
            Graphics.FONT_XTINY,
            "ADD TO YESTERDAY",
            Graphics.TEXT_JUSTIFY_CENTER
        );


        // =================================================
        // CALORIES
        // =================================================

        drawField(
            dc,
            cx,
            75,
            "CALORIES",
            calories.toString() + " kcal",
            0
        );


        // =================================================
        // PROTEIN
        // =================================================

        drawField(
            dc,
            cx,
            140,
            "PROTEIN",
            protein.toString() + " g",
            1
        );


        // =================================================
        // CARBS
        // =================================================

        drawField(
            dc,
            cx,
            205,
            "CARBS",
            carbs.toString() + " g",
            2
        );


        // =================================================
        // FAT
        // =================================================

        drawField(
            dc,
            cx,
            270,
            "FAT",
            fat.toString() + " g",
            3
        );


        // =================================================
        // CONTROLS
        // =================================================

        dc.setColor(
            Graphics.COLOR_DK_GRAY,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawText(
            cx,
            340,
            Graphics.FONT_XTINY,
            "UP / DOWN  Adjust",
            Graphics.TEXT_JUSTIFY_CENTER
        );

        dc.drawText(
            cx,
            362,
            Graphics.FONT_XTINY,
            selectedField == 3
                ? "START  Save"
                : "START  Next",
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }


    // =================================================
    // DRAW FIELD
    // =================================================

    function drawField(
        dc,
        cx,
        y,
        label,
        value,
        fieldIndex
    ) {

        if (selectedField == fieldIndex) {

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
            cx,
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
            cx,
            y + 22,
            Graphics.FONT_SMALL,
            value,
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }


    // =================================================
    // INCREASE
    // =================================================

    function increase() {

        if (selectedField == 0) {

            calories += 10;

        } else if (selectedField == 1) {

            protein += 1;

        } else if (selectedField == 2) {

            carbs += 1;

        } else {

            fat += 1;
        }


        WatchUi.requestUpdate();
    }


    // =================================================
    // DECREASE
    // =================================================

    function decrease() {

        if (selectedField == 0) {

            calories -= 10;

            if (calories < 0) {
                calories = 0;
            }

        } else if (selectedField == 1) {

            protein -= 1;

            if (protein < 0) {
                protein = 0;
            }

        } else if (selectedField == 2) {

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


    // =================================================
    // NEXT FIELD
    // =================================================

    function nextField() {

        if (selectedField < 3) {

            selectedField += 1;

            WatchUi.requestUpdate();

            return;
        }


        saveToYesterday();
    }


    // =================================================
    // SAVE
    // =================================================

    function saveToYesterday() {

        TrackerStorage.ensureCurrentDay();


        // hist0 is yesterday
        var yesterdayDate =
            Application.Storage.getValue(
                "histDate0"
            );


        if (yesterdayDate == null) {

            WatchUi.showToast(
                "No yesterday data",
                null
            );

            WatchUi.popView(
                WatchUi.SLIDE_DOWN
            );

            return;
        }


        var oldCalories =
            getNumber("histCalories0");

        var oldProtein =
            getNumber("histProtein0");

        var oldCarbs =
            getNumber("histCarbs0");

        var oldFat =
            getNumber("histFat0");


        Application.Storage.setValue(
            "histCalories0",
            oldCalories + calories
        );

        Application.Storage.setValue(
            "histProtein0",
            oldProtein + protein
        );

        Application.Storage.setValue(
            "histCarbs0",
            oldCarbs + carbs
        );

        Application.Storage.setValue(
            "histFat0",
            oldFat + fat
        );


        WatchUi.showToast(
            "Added to yesterday",
            null
        );


        WatchUi.popView(
            WatchUi.SLIDE_DOWN
        );
    }


    // =================================================
    // STORAGE NUMBER HELPER
    // =================================================

    function getNumber(key) {

        var value =
            Application.Storage.getValue(
                key
            );


        if (value == null) {
            return 0;
        }


        return value;
    }
}