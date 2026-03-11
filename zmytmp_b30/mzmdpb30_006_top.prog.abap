*&---------------------------------------------------------------------*
*& Include MZMDPB30_006_TOP                         - Module Pool      SAPMZMDPB30_006
*&---------------------------------------------------------------------*
PROGRAM SAPMZMDPB30_006.

TABLES: zscarrflight_b30.

DATA: ok_code TYPE sy-ucomm,
      gv_dynnr TYPE sy-dynnr.

CONTROLS: my_tabstrip TYPE TABSTRIP.
