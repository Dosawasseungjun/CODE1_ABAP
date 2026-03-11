*&---------------------------------------------------------------------*
*& Report ZPROGB30_0024
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0024.

TYPE-POOLS: ztb00, col, icon.

DATA: gv_percent TYPE ztb00_percentage.
DATA: ls_person TYPE zperson_b00,
      ls_phone  TYPE LINE OF zperson_b00-phone.
"DATA: ls_phone TYPE STR_PHONE. 과 같음
"DATA: ls_phone LIKE LINE OF ls_person-PHONE과 같음

ls_person-fname = 'Hong'.
ls_person-lname = 'Gildong'.
ls_person-street = 'gangnam'.
ls_person-city = 'Seoul'.

ls_phone-p_type = 'TEL'.
ls_phone-p_number = '010-1234-4575'.
APPEND ls_phone TO ls_person-phone. "itab에 1건추가

ls_phone-p_type = 'FAX'.
ls_phone-p_number = '02-214-3457'.
APPEND ls_phone TO ls_person-phone.

ls_phone-p_type = 'MOB'.
ls_phone-p_number = '010-2115-5137'.
APPEND ls_phone TO ls_person-phone.


WRITE:/ 'BACKGROUND' COLOR COL_BACKGROUND,
      / 'HEADING' COLOR COL_HEADING,
      / 'NORMAL' COLOR COL_NORMAL,
      / 'TOTAL' COLOR COL_TOTAL,
      / 'KEY' COLOR COL_KEY,
      / 'POSITIVE' COLOR COL_POSITIVE,
      / 'NEGATIVE' COLOR COL_NEGATIVE,
      / 'GROUP' COLOR COL_GROUP.

WRITE:/ '5B' AS ICON,
      / '5C' AS ICON,
      / '5D' AS ICON.
