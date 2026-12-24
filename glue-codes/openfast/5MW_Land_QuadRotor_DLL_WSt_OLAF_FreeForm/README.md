## 5MW_Land_QuadRotor_DLL_WSt_OLAF_FreeForm

The model of [5MW_Land_QuadRotor_DLL_WSt_OLAF](../5MW_Land_QuadRotor_DLL_WSt_OLAF), written in the free-form primary input format (`FreeForm  InputFormat` on line 3).

The module switches and input-file lines of the standard format are replaced by two tables:

- `MODULES`: one row per module instance, with a name, the module type, its input file and options.
- `CONNECTIONS`: one row per mesh connection, written `Left.Port <arrow> Right.Port`. The left port sets the motion and
  receives the loads; the arrow says what is transferred: `<->` motion to the right and loads back, `->` motion only,
  `<-` loads only.

The module input files and the baseline results are those of `5MW_Land_QuadRotor_DLL_WSt_OLAF`: the two formats describe the same model
and must give the same results.
