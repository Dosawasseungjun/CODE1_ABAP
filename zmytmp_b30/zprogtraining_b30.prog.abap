*&---------------------------------------------------------------------*
*& Report ZPROGTRAINING_B30
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogtraining_b30.

PARAMETERS: pa_id TYPE zstcourse_b30.

DATA: gt_itab TYPE TABLE OF ztraining_cb30,
      gs_data LIKE LINE OF gt_itab.

SELECT *
  FROM ztraining_cb30
  INTO TABLE gt_itab
  WHERE course_id = pa_id.

SORT gt_itab BY stu_id.

DATA lv_color TYPE I VALUE 0.

LOOP AT gt_itab INTO gs_data.
  IF gs_data-class = 'C2'.
    lv_color = 3.
  ENDIF.
  WRITE: / gs_data-stu_id,
           gs_data-course_id COLOR 3,
           gs_data-class,
           gs_data-status,
           gs_data-fname,
           gs_data-lname.
ENDLOOP.
