*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZMVSCARR_AB30...................................*
TABLES: ZMVSCARR_AB30, *ZMVSCARR_AB30. "view work areas
CONTROLS: TCTRL_ZMVSCARR_AB30
TYPE TABLEVIEW USING SCREEN '0100'.
DATA: BEGIN OF STATUS_ZMVSCARR_AB30. "state vector
          INCLUDE STRUCTURE VIMSTATUS.
DATA: END OF STATUS_ZMVSCARR_AB30.
* Table for entries selected to show on screen
DATA: BEGIN OF ZMVSCARR_AB30_EXTRACT OCCURS 0010.
INCLUDE STRUCTURE ZMVSCARR_AB30.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZMVSCARR_AB30_EXTRACT.
* Table for all entries loaded from database
DATA: BEGIN OF ZMVSCARR_AB30_TOTAL OCCURS 0010.
INCLUDE STRUCTURE ZMVSCARR_AB30.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZMVSCARR_AB30_TOTAL.

*.........table declarations:.................................*
TABLES: ZTSCARR_AB30                   .
