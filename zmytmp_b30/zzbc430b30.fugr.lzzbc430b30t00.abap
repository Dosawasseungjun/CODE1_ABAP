*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZPARTNERB30.....................................*
TABLES: ZPARTNERB30, *ZPARTNERB30. "view work areas
CONTROLS: TCTRL_ZPARTNERB30
TYPE TABLEVIEW USING SCREEN '0100'.
DATA: BEGIN OF STATUS_ZPARTNERB30. "state vector
          INCLUDE STRUCTURE VIMSTATUS.
DATA: END OF STATUS_ZPARTNERB30.
* Table for entries selected to show on screen
DATA: BEGIN OF ZPARTNERB30_EXTRACT OCCURS 0010.
INCLUDE STRUCTURE ZPARTNERB30.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZPARTNERB30_EXTRACT.
* Table for all entries loaded from database
DATA: BEGIN OF ZPARTNERB30_TOTAL OCCURS 0010.
INCLUDE STRUCTURE ZPARTNERB30.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZPARTNERB30_TOTAL.

*.........table declarations:.................................*
TABLES: SBUSPART                       .
TABLES: STRAVELAG                      .
