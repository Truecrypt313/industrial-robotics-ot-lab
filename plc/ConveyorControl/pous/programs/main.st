PROGRAM main
  VAR
    LocalVar : DINT;
    StartButton : BOOL AT %QX0.0 := FALSE;
    PackageSensor : BOOL AT %QX0.1 := FALSE;
    ConveyMotor : BOOL AT %QX0.2 := FALSE;
  END_VAR

ConveyMotor := StartButton AND NOT PackageSensor;


END_PROGRAM