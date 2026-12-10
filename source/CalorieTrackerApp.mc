using Toybox.Application;
using Toybox.WatchUi;

class CalorieTrackerApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }


    function onStart(state) {
    }


    function onStop(state) {
    }


    // =================================================
    // FULL APP
    // =================================================

    function getInitialView() {

        return [
            new CalorieTrackerView(),
            new CalorieTrackerDelegate()
        ];
    }


    // =================================================
    // GLANCE
    // =================================================

    (:glance)
    function getGlanceView() {

        return [
            new CalorieTrackerGlanceView()
        ];
    }
}


function getApp() {

    return Application.getApp();
}