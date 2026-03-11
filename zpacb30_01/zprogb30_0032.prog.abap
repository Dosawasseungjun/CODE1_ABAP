*&---------------------------------------------------------------------*
*& Report ZPROGB30_0032
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0032.

DATA: gt_data TYPE TABLE OF zdbwork_b30,
      gs_data LIKE LINE OF gt_data.

SELECT *
  FROM zdbwork_b30
  INTO TABLE gt_data
  ORDER BY workno DESCENDING.

CHECK sy-subrc = 0.
  READ TABLE gt_data INTO gs_data INDEX 1.
  ADD 1 TO gs_data-workno.

"gs_data-workno = 1.
gs_data-workdesc = 'hello work~~!'.
gs_data-ernam = sy-uname. "user name
gs_data-erdat = sy-datum. "now date
gs_data-erzet = sy-uzeit. "now time

INSERT zdbwork_b30 FROM gs_data.

IF sy-subrc = 0.
  SELECT *
  FROM zdbwork_b30
  INTO TABLE gt_data
  ORDER BY workno DESCENDING.

  cl_demo_output=>display( gt_data ).
ENDIF.
