## 5MW_Land_QuadRotor_DLL_WSt_OLAF_FreeForm

The model of [5MW_Land_QuadRotor_DLL_WSt_OLAF](../5MW_Land_QuadRotor_DLL_WSt_OLAF), written in the free-form primary input format (`FreeForm  InputFormat` on line 3).

The module switches and input-file lines of the standard format are replaced by two tables:

- `MODULES`: one row per module instance, with a name, the module type, its input file and options.
- `CONNECTIONS`: one row per mesh connection, `Source.Port -> Destination.Port`. Motion goes from the source to the
  destination and, where the ports carry loads, the loads go back.

The module input files and the baseline results are those of `5MW_Land_QuadRotor_DLL_WSt_OLAF`: the two formats describe the same model
and must give the same results.
