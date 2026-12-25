PROGRAM main
  VAR
    LocalVar : DINT;
    StartButton : BOOL := FALSE;
    PackageSensor : BOOL := FALSE;
    ConveyMotor : BOOL := FALSE;
  END_VAR

ConveyMotor := StartButton AND NOT PackageSensor;


END_PROGRAM