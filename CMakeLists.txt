cmake_minimum_required(VERSION 3.21)

project(FitnessTrackerHmi VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.9 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.9)

qt_add_executable(FitnessTrackerHmi
    src/main.cpp
)

qt_add_qml_module(FitnessTrackerHmi
    URI FitnessTracker
    VERSION 1.0
    QML_FILES
        qml/ActivityCard.qml
        qml/ActivityPage.qml
        qml/AppBottomNav.qml
        qml/AppSidebar.qml
        qml/CoachPage.qml
        qml/DashboardPage.qml
        qml/GoalsPage.qml
        qml/HealthPage.qml
        qml/Main.qml
        qml/MetricTile.qml
        qml/ProgressLine.qml
        qml/ProgressRing.qml
        qml/RouteMap.qml
        qml/SectionPanel.qml
        qml/TrendBar.qml
        qml/WorkoutPlanDetail.qml
        qml/WorkoutPlanTile.qml
    RESOURCES
        icons/activity.png
        icons/coach.png
        icons/coach.svg
        icons/dashboard.png
        icons/goals.png
        icons/health.png
)

set_target_properties(FitnessTrackerHmi PROPERTIES
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(FitnessTrackerHmi
    PRIVATE Qt6::Quick
)
