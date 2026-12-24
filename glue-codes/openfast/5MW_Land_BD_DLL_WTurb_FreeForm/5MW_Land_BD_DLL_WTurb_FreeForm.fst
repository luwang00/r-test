------- OpenFAST EXAMPLE INPUT FILE -------------------------------------------
NREL 5.0 MW Baseline Wind Turbine (Onshore) with BeamDyn blades: the model of 5MW_Land_BD_DLL_WTurb in the free-form input format
FreeForm      InputFormat     - Format of this file (switch) {Standard: module switches and input files; FreeForm: module and connection tables}
---------------------- SIMULATION CONTROL --------------------------------------
True          Echo            - Echo input data to <RootName>.ech (flag)
"FATAL"       AbortLevel      - Error level when simulation should abort (string) {"WARNING", "SEVERE", "FATAL"}
         20   TMax            - Total run time (s)
       0.01   DT              - Recommended module time step (s)
          3   ModCoupling     - Module coupling method (switch) {1=loose; 2=tight with fixed Jacobian updates (DT_UJac); 3=tight with automatic Jacobian updates}
          2   InterpOrder     - Interpolation order for input/output time history (-) {1=linear, 2=quadratic}
          0   NumCrctn        - Number of correction iterations (-) {0=explicit calculation, i.e., no corrections}
        0.0   RhoInf          - Numerical damping parameter for tight coupling generalized-alpha integrator (-) [0.0 to 1.0]
       1e-4   ConvTol         - Convergence iteration error tolerance for tight coupling generalized alpha integrator (-)
          6   MaxConvIter     - Maximum number of convergence iterations for tight coupling generalized alpha integrator (-)
      false   AutoRelax       - Adaptive under-relaxation for the tight-coupling iterative solver (flag) [default=true]
        1.0   RelaxFactor     - Constant or initial (if AutoRelax) under-relaxation factor for the tight-coupling iterative solver (-) [>0 and <=1; default=0.7 if AutoRelax=false; default=0.3 if AutoRelax=true]
      99999   DT_UJac         - Time between calls to get Jacobians (s)
    1000000   UJacSclFact     - Scaling factor used in Jacobians (-)
---------------------- FEATURE SWITCHES AND FLAGS ------------------------------
          0   MHK             - MHK turbine type (switch) {0=Not an MHK turbine; 1=Fixed MHK turbine; 2=Floating MHK turbine}
---------------------- ENVIRONMENTAL CONDITIONS --------------------------------
    9.80665   Gravity         - Gravitational acceleration (m/s^2)
      1.225   AirDens         - Air density (kg/m^3)
          0   WtrDens         - Water density (kg/m^3)
  1.464E-05   KinVisc         - Kinematic viscosity of working fluid (m^2/s)
        335   SpdSound        - Speed of sound in working fluid (m/s)
     103500   Patm            - Atmospheric pressure (Pa) [used only for an MHK turbine cavitation check]
       1700   Pvap            - Vapour pressure of working fluid (Pa) [used only for an MHK turbine cavitation check]
          0   WtrDpth         - Water depth (m)
          0   MSL2SWL         - Offset between still-water level and mean sea level (m) [positive upward]
---------------------- MODULES --------------------------------------------------
         7   NumModules      - Number of module instances (-)
Name      Type          InputFile                                                     Options
(-)       (-)           (-)                                                           (-)
ED1       ElastoDyn     "NRELOffshrBsline5MW_Onshore_ElastoDyn_BDoutputs.dat"         
BD1       BeamDyn       "../5MW_Baseline/NRELOffshrBsline5MW_BeamDyn.dat"             
BD2       BeamDyn       "../5MW_Baseline/NRELOffshrBsline5MW_BeamDyn.dat"             
BD3       BeamDyn       "../5MW_Baseline/NRELOffshrBsline5MW_BeamDyn.dat"             
IfW1      InflowWind    "../5MW_Baseline/NRELOffshrBsline5MW_InflowWind_12mps.dat"    
AD1       AeroDyn       "NRELOffshrBsline5MW_Onshore_AeroDyn.dat"                     
SrvD1     ServoDyn      "NRELOffshrBsline5MW_Onshore_ServoDyn.dat"                    ED1   ! controller of the turbine of ED1
---------------------- CONNECTIONS ----------------------------------------------
        12   NumConnections  - Number of mesh connections (-)
ED1.BladeRoot(1)   <->  BD1.Root            ! blade root motion to BeamDyn, root reaction back to ElastoDyn
ED1.BladeRoot(2)   <->  BD2.Root
ED1.BladeRoot(3)   <->  BD3.Root
ED1.Hub            <->  AD1.Hub             ! hub motion to AeroDyn, hub loads back
ED1.Nacelle        <->  AD1.Nacelle         ! nacelle motion to AeroDyn, nacelle loads back
ED1.Tower          <->  AD1.Tower           ! tower motion to AeroDyn, tower loads back
BD1.Blade          <->  AD1.Blade(1)        ! blade motion to AeroDyn, aerodynamic loads back to the blade
BD2.Blade          <->  AD1.Blade(2)
BD3.Blade          <->  AD1.Blade(3)
ED1.BladeRoot(1)   ->   AD1.BladeRoot(1)    ! blade root motion to AeroDyn (motion only)
ED1.BladeRoot(2)   ->   AD1.BladeRoot(2)
ED1.BladeRoot(3)   ->   AD1.BladeRoot(3)
---------------------- OUTPUT --------------------------------------------------
True          SumPrint        - Print summary data to "<RootName>.sum" (flag)
          1   SttsTime        - Amount of time between screen status messages (s)
      99999   ChkptTime       - Amount of time between creating checkpoint files for potential restart (s)
"default"     DT_Out          - Time step for tabular output (s) (or "default")
          0   TStart          - Time to begin tabular output (s)
          4   OutFileFmt      - Format for tabular (time-marching) output file (switch) {1: text file [<RootName>.out], 2: binary file [<RootName>.outb], 3: both 1 and 2, 4: uncompressed binary [<RootName>.outb, 5: both 1 and 4}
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
         30,         60    LinTimes        - List of times at which to linearize (s) [1 to NLinTimes] [used only when Linearize=True and CalcSteady=False]
          1   LinInputs       - Inputs included in linearization (switch) {0=none; 1=standard; 2=all module inputs (debug)} [unused if Linearize=False]
          1   LinOutputs      - Outputs included in linearization (switch) {0=none; 1=from OutList(s); 2=all module outputs (debug)} [unused if Linearize=False]
False         LinOutJac       - Include full Jacobians in linearization output (for debug) (flag) [unused if Linearize=False; used only if LinInputs=LinOutputs=2]
False         LinOutMod       - Write module-level linearization output files in addition to output for full system? (flag) [unused if Linearize=False]
---------------------- VISUALIZATION ------------------------------------------
          0   WrVTK           - VTK visualization data output: (switch) {0=none; 1=initialization data only; 2=animation; 3=mode shapes}
          2   VTK_type        - Type of VTK visualization data: (switch) {1=surfaces; 2=basic meshes (lines/points); 3=all meshes (debug)} [unused if WrVTK=0]
False         VTK_fields      - Write mesh fields to VTK data files? (flag) {true/false} [unused if WrVTK=0]
         15   VTK_fps         - Frame rate for VTK output (frames per second){will use closest integer multiple of DT} [used only if WrVTK=2 or WrVTK=3]
