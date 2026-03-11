*&---------------------------------------------------------------------*
*& Include          ZCUSCLASS_B30_TOP
*&---------------------------------------------------------------------*

DATA : ok_code TYPE sy-ucomm,
       go_cont TYPE REF TO cl_gui_custom_container,
       go_alv  TYPE REF TO cl_gui_alv_grid.


DATA: gs_layout     TYPE lvc_s_layo,
      gt_fcat       TYPE lvc_t_fcat,
      gs_fcat       TYPE lvc_s_fcat,
      gs_cell_style TYPE lvc_s_styl.

DATA: gs_view_data TYPE zcdscusclass_b30,
      BEGIN OF gs_data.
DATA: buspartnum    LIKE gs_view_data-buspartnum,
      name          LIKE gs_view_data-name,
      custtype LIKE gs_view_data-custtype,
      domaintext    LIKE gs_view_data-domaintext,
      cusclass      LIKE gs_view_data-cusclass,
      custclassname LIKE gs_view_data-custclassname,
      buspatyp      LIKE gs_view_data-buspatyp,
      discount      LIKE gs_view_data-discount,
      it_cell_style TYPE lvc_t_styl,
      lt_scol       TYPE lvc_t_scol,
      col_fld       TYPE char4,
      END OF gs_data.

DATA: gt_data LIKE TABLE OF gs_data,
      ls_scol TYPE lvc_s_scol.
