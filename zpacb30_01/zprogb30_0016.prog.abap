*&---------------------------------------------------------------------*
*& Report ZPROGB30_0016
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0016.

TYPES: BEGIN OF ty_person,
          fname TYPE s_fname,
          lname TYPE s_lname,
       END OF ty_person.

DATA: gs_data TYPE ty_person,
      gt_itab1 TYPE TABLE OF ty_person,
      gt_itab2 LIKE gt_itab1.

gs_data-fname = 'Hong'.
gs_data-lname = 'Gildong'.
APPEND gs_data TO gt_itab1.

gs_data-fname = 'Moon'.
gs_data-lname = 'Seonmin'.
APPEND gs_data TO gt_itab1.

gs_data-fname = 'Han'.
gs_data-lname = 'Seungjun'.
APPEND gs_data TO gt_itab1.

" itab1의 전체 레코드를 itab2에 추가
APPEND LINES OF gt_itab1 TO gt_itab2.
INSERT LINES OF gt_itab1 INTO TABLE gt_itab2.


"범위값 지정하여 여러건의 레코드를 테이블에 추가
APPEND LINES OF gt_itab1 FROM 1 TO 2 TO gt_itab2.
INSERT LINES OF gt_itab1 FROM 2 INTO TABLE gt_itab2.
INSERT LINES OF gt_itab1 TO 2 INTO TABLE gt_itab2.

LOOP AT gt_itab2 INTO gs_data.
  gs_data-fname = '변경됨'.
  MODIFY gt_itab2 FROM gs_data TRANSPORTING fname.
  WRITE: / sy-tabix, gs_data-fname, gs_data-lname.
ENDLOOP.

ULINE.

LOOP AT gt_itab2 INTO gs_data WHERE lname = 'Seungjun'.
  WRITE: / sy-tabix, gs_data-fname, gs_data-lname.
ENDLOOP.

ULINE.

DELETE gt_itab2 WHERE lname = 'Gildong'.
LOOP AT gt_itab2 INTO gs_data.
  WRITE: / sy-tabix, gs_data-fname, gs_data-lname.
ENDLOOP.
