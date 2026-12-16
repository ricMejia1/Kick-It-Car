# Kick-It Car

Texas A&M MXET 375 Team 4 built a small electromechanical vehicle to investigate how a push could spin a generator, store charge in a capacitor, and return that energy to the drivetrain. The team modeled the charging and discharging phases, produced prototype parts, and compared modeled voltage behavior with measurements.

![Physical Kick-It Car prototype](media/kick-it-car-prototype.jpg)

| Material | Review entry point |
| --- | --- |
| Dynamics | [Simulink and Simscape models](models/) and [MATLAB script](models/combined_car_simulation_with_current.m) |
| Mechanical design | [STEP](mechanical/step/) and [STL](mechanical/stl/) part revisions |
| Evidence | [Test limitations and provenance](docs/evidence.md) |

Start with `EOM_Model_Block_Diagram_Final.slx`. The model uses Simscape electrical and mechanical blocks. The separate Mechanical Explorer model remains in the offline archive. It contains workstation paths and depends on Chasis v31.step, Wheel v6.step, and Magnet spinner v6.step. Those exact STEP revisions were unavailable for this review. Nearby STL files and earlier STEP parts are different revisions. Individual STEP and STL files can represent different part revisions.

The report describes capacitor voltage trends and a physical prototype. The prototype did not produce sustained motor-driven motion in the reported tests. The model and bench observations represent different operating conditions.
