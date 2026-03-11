*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZV30MV_CLASS....................................*
TABLES: ZV30MV_CLASS, *ZV30MV_CLASS. "view work areas
CONTROLS: TCTRL_ZV30MV_CLASS
TYPE TABLEVIEW USING SCREEN '0100'.
DATA: BEGIN OF STATUS_ZV30MV_CLASS. "state vector
          INCLUDE STRUCTURE VIMSTATUS.
DATA: END OF STATUS_ZV30MV_CLASS.
* Table for entries selected to show on screen
DATA: BEGIN OF ZV30MV_CLASS_EXTRACT OCCURS 0010.
INCLUDE STRUCTURE ZV30MV_CLASS.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZV30MV_CLASS_EXTRACT.
* Table for all entries loaded from database
DATA: BEGIN OF ZV30MV_CLASS_TOTAL OCCURS 0010.
INCLUDE STRUCTURE ZV30MV_CLASS.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZV30MV_CLASS_TOTAL.

*.........table declarations:.................................*
TABLES: ZTGYMCLASS_B30                 .
