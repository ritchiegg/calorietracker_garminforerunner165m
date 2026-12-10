using Toybox.Application;
using Toybox.Time;
using Toybox.Time.Gregorian;

module TrackerStorage {

    const MAX_HISTORY_DAYS = 30;
    const MAX_MEALS = 20;


    // =================================================
    // ONE-TIME DEVELOPMENT RESET
    // =================================================

    function performOneTimeDevReset() {

        var resetDone =
            Application.Storage.getValue(
                "devResetV1"
            );

        // Already reset before
        if (resetDone != null) {
            return false;
        }


        // Delete today's totals
        Application.Storage.deleteValue(
            "calories"
        );

        Application.Storage.deleteValue(
            "protein"
        );

        Application.Storage.deleteValue(
            "carbs"
        );

        Application.Storage.deleteValue(
            "fat"
        );

        Application.Storage.deleteValue(
            "mealCount"
        );


        // Delete all meal records
        clearMealSlots();


        // Delete old history
        clearHistorySlots();


        // Start clean from today
        Application.Storage.setValue(
            "currentDate",
            getTodayKey()
        );


        // Prevent this reset happening again
        Application.Storage.setValue(
            "devResetV1",
            true
        );


        return true;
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


    function getTodayKey() {

        var today = Gregorian.info(
            Time.now(),
            Time.FORMAT_SHORT
        );

        return today.year.toString()
            + "-"
            + twoDigits(today.month)
            + "-"
            + twoDigits(today.day);
    }


    // =================================================
    // DAILY ROLLOVER
    // =================================================

    function ensureCurrentDay() {

        // Perform our clean reset exactly once
        if (performOneTimeDevReset()) {
            return;
        }


        var today =
            getTodayKey();

        var storedDate =
            Application.Storage.getValue(
                "currentDate"
            );


        // First ever launch
        if (storedDate == null) {

            Application.Storage.setValue(
                "currentDate",
                today
            );

            return;
        }


        // Same day
        if (
            storedDate.toString().equals(
                today
            )
        ) {

            return;
        }


        // =================================================
        // SAVE PREVIOUS DAY INTO HISTORY
        // =================================================

        var oldCalories =
            getStoredNumber("calories");

        var oldProtein =
            getStoredNumber("protein");

        var oldCarbs =
            getStoredNumber("carbs");

        var oldFat =
            getStoredNumber("fat");


        // Move history back one position
        for (
            var i = MAX_HISTORY_DAYS - 1;
            i > 0;
            i -= 1
        ) {

            var previousIndex =
                i - 1;

            var previousDate =
                Application.Storage.getValue(
                    "histDate"
                    + previousIndex.toString()
                );


            if (previousDate != null) {

                Application.Storage.setValue(
                    "histDate"
                    + i.toString(),
                    previousDate
                );

                Application.Storage.setValue(
                    "histCalories"
                    + i.toString(),
                    Application.Storage.getValue(
                        "histCalories"
                        + previousIndex.toString()
                    )
                );

                Application.Storage.setValue(
                    "histProtein"
                    + i.toString(),
                    Application.Storage.getValue(
                        "histProtein"
                        + previousIndex.toString()
                    )
                );

                Application.Storage.setValue(
                    "histCarbs"
                    + i.toString(),
                    Application.Storage.getValue(
                        "histCarbs"
                        + previousIndex.toString()
                    )
                );

                Application.Storage.setValue(
                    "histFat"
                    + i.toString(),
                    Application.Storage.getValue(
                        "histFat"
                        + previousIndex.toString()
                    )
                );
            }
        }


        // Save yesterday as history slot 0
        Application.Storage.setValue(
            "histDate0",
            storedDate.toString()
        );

        Application.Storage.setValue(
            "histCalories0",
            oldCalories
        );

        Application.Storage.setValue(
            "histProtein0",
            oldProtein
        );

        Application.Storage.setValue(
            "histCarbs0",
            oldCarbs
        );

        Application.Storage.setValue(
            "histFat0",
            oldFat
        );


        // =================================================
        // RESET TODAY
        // =================================================

        Application.Storage.setValue(
            "calories",
            0
        );

        Application.Storage.setValue(
            "protein",
            0
        );

        Application.Storage.setValue(
            "carbs",
            0
        );

        Application.Storage.setValue(
            "fat",
            0
        );

        Application.Storage.setValue(
            "mealCount",
            0
        );

        clearMealSlots();

        Application.Storage.setValue(
            "currentDate",
            today
        );
    }


    // =================================================
    // ADD MEAL
    // =================================================

    function addMeal(
        calories,
        protein,
        carbs,
        fat
    ) {

        ensureCurrentDay();

        var count =
            getMealCount();


        if (count >= MAX_MEALS) {
            return;
        }


        Application.Storage.setValue(
            "mealCalories"
            + count.toString(),
            calories
        );

        Application.Storage.setValue(
            "mealProtein"
            + count.toString(),
            protein
        );

        Application.Storage.setValue(
            "mealCarbs"
            + count.toString(),
            carbs
        );

        Application.Storage.setValue(
            "mealFat"
            + count.toString(),
            fat
        );


        Application.Storage.setValue(
            "mealCount",
            count + 1
        );


        Application.Storage.setValue(
            "calories",
            getStoredNumber("calories")
            + calories
        );

        Application.Storage.setValue(
            "protein",
            getStoredNumber("protein")
            + protein
        );

        Application.Storage.setValue(
            "carbs",
            getStoredNumber("carbs")
            + carbs
        );

        Application.Storage.setValue(
            "fat",
            getStoredNumber("fat")
            + fat
        );
    }


    // =================================================
    // EDIT MEAL
    // =================================================

    function updateMeal(
        index,
        calories,
        protein,
        carbs,
        fat
    ) {

        var oldCalories =
            getMealCalories(index);

        var oldProtein =
            getMealProtein(index);

        var oldCarbs =
            getMealCarbs(index);

        var oldFat =
            getMealFat(index);


        Application.Storage.setValue(
            "calories",
            getStoredNumber("calories")
            - oldCalories
            + calories
        );

        Application.Storage.setValue(
            "protein",
            getStoredNumber("protein")
            - oldProtein
            + protein
        );

        Application.Storage.setValue(
            "carbs",
            getStoredNumber("carbs")
            - oldCarbs
            + carbs
        );

        Application.Storage.setValue(
            "fat",
            getStoredNumber("fat")
            - oldFat
            + fat
        );


        Application.Storage.setValue(
            "mealCalories"
            + index.toString(),
            calories
        );

        Application.Storage.setValue(
            "mealProtein"
            + index.toString(),
            protein
        );

        Application.Storage.setValue(
            "mealCarbs"
            + index.toString(),
            carbs
        );

        Application.Storage.setValue(
            "mealFat"
            + index.toString(),
            fat
        );
    }


    // =================================================
    // DELETE MEAL
    // =================================================

    function deleteMeal(index) {

        var count =
            getMealCount();


        if (
            index < 0 ||
            index >= count
        ) {

            return;
        }


        var removedCalories =
            getMealCalories(index);

        var removedProtein =
            getMealProtein(index);

        var removedCarbs =
            getMealCarbs(index);

        var removedFat =
            getMealFat(index);


        // Remove meal from daily totals
        Application.Storage.setValue(
            "calories",
            getStoredNumber("calories")
            - removedCalories
        );

        Application.Storage.setValue(
            "protein",
            getStoredNumber("protein")
            - removedProtein
        );

        Application.Storage.setValue(
            "carbs",
            getStoredNumber("carbs")
            - removedCarbs
        );

        Application.Storage.setValue(
            "fat",
            getStoredNumber("fat")
            - removedFat
        );


        // Shift following meals forward
        for (
            var i = index;
            i < count - 1;
            i += 1
        ) {

            var nextIndex =
                i + 1;


            Application.Storage.setValue(
                "mealCalories"
                + i.toString(),
                getMealCalories(
                    nextIndex
                )
            );

            Application.Storage.setValue(
                "mealProtein"
                + i.toString(),
                getMealProtein(
                    nextIndex
                )
            );

            Application.Storage.setValue(
                "mealCarbs"
                + i.toString(),
                getMealCarbs(
                    nextIndex
                )
            );

            Application.Storage.setValue(
                "mealFat"
                + i.toString(),
                getMealFat(
                    nextIndex
                )
            );
        }


        // Remove final duplicate slot
        var lastIndex =
            count - 1;


        Application.Storage.deleteValue(
            "mealCalories"
            + lastIndex.toString()
        );

        Application.Storage.deleteValue(
            "mealProtein"
            + lastIndex.toString()
        );

        Application.Storage.deleteValue(
            "mealCarbs"
            + lastIndex.toString()
        );

        Application.Storage.deleteValue(
            "mealFat"
            + lastIndex.toString()
        );


        Application.Storage.setValue(
            "mealCount",
            count - 1
        );
    }


    // =================================================
    // MEAL GETTERS
    // =================================================

    function getMealCount() {

        var count =
            Application.Storage.getValue(
                "mealCount"
            );

        if (count == null) {
            return 0;
        }

        return count;
    }


    function getMealCalories(index) {

        return getStoredNumber(
            "mealCalories"
            + index.toString()
        );
    }


    function getMealProtein(index) {

        return getStoredNumber(
            "mealProtein"
            + index.toString()
        );
    }


    function getMealCarbs(index) {

        return getStoredNumber(
            "mealCarbs"
            + index.toString()
        );
    }


    function getMealFat(index) {

        return getStoredNumber(
            "mealFat"
            + index.toString()
        );
    }


    // =================================================
    // GENERIC NUMBER GETTER
    // =================================================

    function getStoredNumber(key) {

        var value =
            Application.Storage.getValue(
                key
            );

        if (value == null) {
            return 0;
        }

        return value;
    }


    // =================================================
    // CLEAR MEALS
    // =================================================

    function clearMealSlots() {

        for (
            var i = 0;
            i < MAX_MEALS;
            i += 1
        ) {

            Application.Storage.deleteValue(
                "mealCalories"
                + i.toString()
            );

            Application.Storage.deleteValue(
                "mealProtein"
                + i.toString()
            );

            Application.Storage.deleteValue(
                "mealCarbs"
                + i.toString()
            );

            Application.Storage.deleteValue(
                "mealFat"
                + i.toString()
            );
        }
    }


    // =================================================
    // CLEAR HISTORY
    // =================================================

    function clearHistorySlots() {

        for (
            var i = 0;
            i < MAX_HISTORY_DAYS;
            i += 1
        ) {

            Application.Storage.deleteValue(
                "histDate"
                + i.toString()
            );

            Application.Storage.deleteValue(
                "histCalories"
                + i.toString()
            );

            Application.Storage.deleteValue(
                "histProtein"
                + i.toString()
            );

            Application.Storage.deleteValue(
                "histCarbs"
                + i.toString()
            );

            Application.Storage.deleteValue(
                "histFat"
                + i.toString()
            );
        }
    }


    // =================================================
    // HISTORY GETTERS
    // =================================================

    function getHistoryDate(index) {

        return Application.Storage.getValue(
            "histDate"
            + index.toString()
        );
    }


    function getHistoryCalories(index) {

        return Application.Storage.getValue(
            "histCalories"
            + index.toString()
        );
    }


    function getHistoryProtein(index) {

        return Application.Storage.getValue(
            "histProtein"
            + index.toString()
        );
    }


    function getHistoryCarbs(index) {

        return Application.Storage.getValue(
            "histCarbs"
            + index.toString()
        );
    }


    function getHistoryFat(index) {

        return Application.Storage.getValue(
            "histFat"
            + index.toString()
        );
    }
}