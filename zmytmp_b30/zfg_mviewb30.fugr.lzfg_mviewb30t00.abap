*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZV30MV_MENU.....................................*
TABLES: ZV30MV_MENU, *ZV30MV_MENU. "view work areas
CONTROLS: TCTRL_ZV30MV_MENU
TYPE TABLEVIEW USING SCREEN '0001'.
DATA: BEGIN OF STATUS_ZV30MV_MENU. "state vector
          INCLUDE STRUCTURE VIMSTATUS.
DATA: END OF STATUS_ZV30MV_MENU.
* Table for entries selected to show on screen
DATA: BEGIN OF ZV30MV_MENU_EXTRACT OCCURS 0010.
INCLUDE STRUCTURE ZV30MV_MENU.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZV30MV_MENU_EXTRACT.
* Table for all entries loaded from database
DATA: BEGIN OF ZV30MV_MENU_TOTAL OCCURS 0010.
INCLUDE STRUCTURE ZV30MV_MENU.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZV30MV_MENU_TOTAL.

*...processing: ZV30MV_SCARR....................................*
TABLES: ZV30MV_SCARR, *ZV30MV_SCARR. "view work areas
CONTROLS: TCTRL_ZV30MV_SCARR
TYPE TABLEVIEW USING SCREEN '0100'.
DATA: BEGIN OF STATUS_ZV30MV_SCARR. "state vector
          INCLUDE STRUCTURE VIMSTATUS.
DATA: END OF STATUS_ZV30MV_SCARR.
* Table for entries selected to show on screen
DATA: BEGIN OF ZV30MV_SCARR_EXTRACT OCCURS 0010.
INCLUDE STRUCTURE ZV30MV_SCARR.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZV30MV_SCARR_EXTRACT.
* Table for all entries loaded from database
DATA: BEGIN OF ZV30MV_SCARR_TOTAL OCCURS 0010.
INCLUDE STRUCTURE ZV30MV_SCARR.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZV30MV_SCARR_TOTAL.

*.........table declarations:.................................*
TABLES: ZTMENU_B30                     .
TABLES: ZTSCARR_CB30                   .
