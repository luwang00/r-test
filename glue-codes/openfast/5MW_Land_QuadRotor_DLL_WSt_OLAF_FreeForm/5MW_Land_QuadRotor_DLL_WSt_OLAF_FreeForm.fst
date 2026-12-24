------- OpenFAST EXAMPLE INPUT FILE -------------------------------------------
Four NREL 5-MW rotors on one support structure: the model of 5MW_Land_QuadRotor_DLL_WSt_OLAF in the free-form input format
FreeForm      InputFormat     - Format of this file (switch) {Standard: module switches and input files; FreeForm: module and connection tables}
---------------------- SIMULATION CONTROL --------------------------------------
False         Echo            - Echo input data to <RootName>.ech (flag)
"FATAL"       AbortLevel      - Error level when simulation should abort (string) {"WARNING", "SEVERE", "FATAL"}
          5   TMax            - Total run time (s)
      0.025   DT              - Recommended module time step (s)
          3   ModCoupling     - Module coupling method (switch) {1=loose; 2=tight with fixed Jacobian updates (DT_UJac); 3=tight with automatic Jacobian updates}
          2   InterpOrder     - Interpolation order for input/output time history (-) {1=linear, 2=quadratic}
          1   NumCrctn        - Number of correction iterations (-) {0=explicit calculation, i.e., no corrections}
        1.0   RhoInf          - Numerical damping parameter for tight coupling generalized-alpha integrator (-) [0.0 to 1.0]
       1e-4   ConvTol         - Convergence iteration error tolerance for tight coupling generalized alpha integrator (-)
        100   MaxConvIter     - Maximum number of convergence iterations for tight coupling generalized alpha integrator (-)
      false   AutoRelax       - Adaptive under-relaxation for the tight-coupling iterative solver (flag) [default=true]
        0.5   RelaxFactor     - Constant or initial (if AutoRelax) under-relaxation factor for the tight-coupling iterative solver (-) [>0 and <=1; default=0.7 if AutoRelax=false; default=0.3 if AutoRelax=true]
      99999   DT_UJac         - Time between calls to get Jacobians (s)
    3000000   UJacSclFact     - Scaling factor used in Jacobians (-)
---------------------- FEATURE SWITCHES AND FLAGS ------------------------------
          0   MHK             - MHK turbine type (switch) {0=Not an MHK turbine; 1=Fixed MHK turbine; 2=Floating MHK turbine}
---------------------- ENVIRONMENTAL CONDITIONS --------------------------------
    9.80665   Gravity         - Gravitational acceleration (m/s^2)
      1.225   AirDens         - Air density (kg/m^3)
       1025   WtrDens         - Water density (kg/m^3)
  1.464E-05   KinVisc         - Kinematic viscosity of working fluid (m^2/s)
        335   SpdSound        - Speed of sound in working fluid (m/s)
     103500   Patm            - Atmospheric pressure (Pa) [used only for an MHK turbine cavitation check]
       1700   Pvap            - Vapour pressure of working fluid (Pa) [used only for an MHK turbine cavitation check]
        200   WtrDpth         - Water depth (m)
          0   MSL2SWL         - Offset between still-water level and mean sea level (m) [positive upward]
---------------------- MODULES --------------------------------------------------
        14   NumModules      - Number of module instances (-)
Name      Type          InputFile                                                     Options
(-)       (-)           (-)                                                           (-)
ED1       ElastoDyn     "QuadRotor_ElastoDyn_R1.dat"                                  
ED2       ElastoDyn     "QuadRotor_ElastoDyn_R2.dat"                                  
ED3       ElastoDyn     "QuadRotor_ElastoDyn_R3.dat"                                  
ED4       ElastoDyn     "QuadRotor_ElastoDyn_R4.dat"                                  
IfW1      InflowWind    "InflowWind.dat"                                              
AD1       AeroDyn       "QuadRotor_AeroDyn.dat"                                       
AD2       AeroDyn       "QuadRotor_AeroDyn.dat"                                       
AD3       AeroDyn       "QuadRotor_AeroDyn.dat"                                       
AD4       AeroDyn       "QuadRotor_AeroDyn.dat"                                       
SD1       SubDyn        "QuadRotor_SubDyn.dat"                                        
SrvD1     ServoDyn      "QuadRotor_ServoDyn_R1.dat"                                   ED1   ! controller of the turbine of ED1
SrvD2     ServoDyn      "QuadRotor_ServoDyn_R2.dat"                                   ED2   ! controller of the turbine of ED2
SrvD3     ServoDyn      "QuadRotor_ServoDyn_R3.dat"                                   ED3   ! controller of the turbine of ED3
SrvD4     ServoDyn      "QuadRotor_ServoDyn_R4.dat"                                   ED4   ! controller of the turbine of ED4
---------------------- CONNECTIONS ----------------------------------------------
        40   NumConnections  - Number of mesh connections (-)
ED1.Blade(1)       <->  AD1.Blade(1)        ! blade motion to AeroDyn, aerodynamic loads back to the blade
ED1.Blade(2)       <->  AD1.Blade(2)
ED1.Blade(3)       <->  AD1.Blade(3)
ED1.Hub            <->  AD1.Hub             ! hub motion to AeroDyn, hub loads back
ED1.Nacelle        <->  AD1.Nacelle         ! nacelle motion to AeroDyn, nacelle loads back
ED1.Platform       <->  SD1.TP(1)           ! platform motion to a SubDyn transition piece, reaction back to ElastoDyn
ED2.Blade(1)       <->  AD2.Blade(1)
ED2.Blade(2)       <->  AD2.Blade(2)
ED2.Blade(3)       <->  AD2.Blade(3)
ED2.Hub            <->  AD2.Hub
ED2.Nacelle        <->  AD2.Nacelle
ED2.Platform       <->  SD1.TP(2)
ED3.Blade(1)       <->  AD3.Blade(1)
ED3.Blade(2)       <->  AD3.Blade(2)
ED3.Blade(3)       <->  AD3.Blade(3)
ED3.Hub            <->  AD3.Hub
ED3.Nacelle        <->  AD3.Nacelle
ED3.Platform       <->  SD1.TP(3)
ED4.Blade(1)       <->  AD4.Blade(1)
ED4.Blade(2)       <->  AD4.Blade(2)
ED4.Blade(3)       <->  AD4.Blade(3)
ED4.Hub            <->  AD4.Hub
ED4.Nacelle        <->  AD4.Nacelle
ED4.Platform       <->  SD1.TP(4)
SD1.StructNodes    <->  AD1.GS              ! support structure motion to AeroDyn, aerodynamic loads back to SubDyn
ED4.BladeRoot(1)   ->   AD4.BladeRoot(1)    ! blade root motion to AeroDyn (motion only)
ED4.BladeRoot(2)   ->   AD4.BladeRoot(2)
ED4.BladeRoot(3)   ->   AD4.BladeRoot(3)
SD1.StructNodes    ->   AD4.GS
ED3.BladeRoot(1)   ->   AD3.BladeRoot(1)
ED3.BladeRoot(2)   ->   AD3.BladeRoot(2)
ED3.BladeRoot(3)   ->   AD3.BladeRoot(3)
SD1.StructNodes    ->   AD3.GS
ED2.BladeRoot(1)   ->   AD2.BladeRoot(1)
ED2.BladeRoot(2)   ->   AD2.BladeRoot(2)
ED2.BladeRoot(3)   ->   AD2.BladeRoot(3)
SD1.StructNodes    ->   AD2.GS
ED1.BladeRoot(1)   ->   AD1.BladeRoot(1)
ED1.BladeRoot(2)   ->   AD1.BladeRoot(2)
ED1.BladeRoot(3)   ->   AD1.BladeRoot(3)
---------------------- OUTPUT --------------------------------------------------
False         SumPrint        - Print summary data to "<RootName>.sum" (flag)
          1   SttsTime        - Amount of time between screen status messages (s)
     999999   ChkptTime       - Amount of time between creating checkpoint files for potential restart (s)
    default   DT_Out          - Time step for tabular output (s) (or "default")
          0   TStart          - Time to begin tabular output (s)
          2   OutFileFmt      - Format for tabular (time-marching) output file (switch) {1: text file [<RootName>.out], 2: binary file [<RootName>.outb], 3: both 1 and 2, 4: uncompressed binary [<RootName>.outb, 5: both 1 and 4}
True          TabDelim        - Use tab delimiters in text tabular output file? (flag) {uses spaces if false}
"G0"          OutFmt          - Format used for text tabular output, excluding the time channel.  Resulting field should be 10 characters. (quoted string)
---------------------- LINEARIZATION -------------------------------------------
False         Linearize       - Linearization analysis (flag)
False         CalcSteady      - Calculate a steady-state periodic operating point before linearization? [unused if Linearize=False] (flag)
          3   TrimCase        - Controller parameter to be trimmed {1:yaw; 2:torque; 3:pitch} [used only if CalcSteady=True] (-)
      0.001   TrimTol         - Tolerance for the rotational speed convergence [used only if CalcSteady=True] (-)
       0.01   TrimGain        - Proportional gain for the rotational speed error (>0) [used only if CalcSteady=True] (rad/(rad/s) for yaw or pitch; Nm/(rad/s) for torque)
          0   Twr_Kdmp        - Damping factor for the tower [used only if CalcSteady=True] (N/(m/s))
          0   Bld_Kdmp        - Damping factor for the blades [used only if CalcSteady=True] (N/(m/s))
          2   NLinTimes       - Number of times to linearize (-) [>=1] [unused if Linearize=False]
     30, 60   LinTimes        - List of times at which to linearize (s) [1 to NLinTimes] [used only when Linearize=True and CalcSteady=False]
          1   LinInputs       - Inputs included in linearization (switch) {0=none; 1=standard; 2=all module inputs (debug)} [unused if Linearize=False]
          1   LinOutputs      - Outputs included in linearization (switch) {0=none; 1=from OutList(s); 2=all module outputs (debug)} [unused if Linearize=False]
False         LinOutJac       - Include full Jacobians in linearization output (for debug) (flag) [unused if Linearize=False; used only if LinInputs=LinOutputs=2]
False         LinOutMod       - Write module-level linearization output files in addition to output for full system? (flag) [unused if Linearize=False]
---------------------- VISUALIZATION ------------------------------------------
          0   WrVTK           - VTK visualization data output: (switch) {0=none; 1=initialization data only; 2=animation; 3=mode shapes}
          1   VTK_type        - Type of VTK visualization data: (switch) {1=surfaces; 2=basic meshes (lines/points); 3=all meshes (debug)} [unused if WrVTK=0]
false         VTK_fields      - Write mesh fields to VTK data files? (flag) {true/false} [unused if WrVTK=0]
          1   VTK_fps         - Frame rate for VTK output (frames per second){will use closest integer multiple of DT} [used only if WrVTK=2 or WrVTK=3]
