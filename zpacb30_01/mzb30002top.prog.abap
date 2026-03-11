*&---------------------------------------------------------------------*
*& Include MZB30002TOP                              - Module Pool      SAPMZB30002
*&---------------------------------------------------------------------*
PROGRAM SAPMZB30002.

TABLES: sdyn_conn. "스크린 안에 생성한 Table/Structure


DATA: wa_flight TYPE sflight, " 빈 구조체
      input01 TYPE C, " 입출력 필드
      ok_code TYPE sy-ucomm,  "OK_CODE
      gv_i TYPE INT4,
      counter01 TYPE string.
