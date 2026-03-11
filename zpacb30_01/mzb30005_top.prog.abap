*&---------------------------------------------------------------------*
*& Include MZB30005_TOP                             - Module Pool      SAPMZB30005
*&---------------------------------------------------------------------*
PROGRAM SAPMZB30005.

" TABLES에는 직접적으로  TABLE 이름 넣는것 보단 Structure이름 넣는게 좋음. (지금은 테스트용이니깐..)
TABLES: scarr, sdyn_conn.

DATA: ok_code TYPE sy-ucomm.
