*&---------------------------------------------------------------------*
*& Report ZPROGB30_0023
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0023.

*PARAMETERS: pa_age TYPE ZDEAGEB00,
*            pa_name TYPE ZDENAMEB00.

DATA: gs_person TYPE ZPERSON_B00.

*gs_person-phone = '010-1647-4531'.

gs_person-fname = 'Hong'. "필드명(name) 스트럭처
gs_person-lname = 'Gildong'.

gs_person-street = 'GangNam'.".Include 스트럭처
gs_person-city = 'Seoul'.

WRITE:"/ gs_person-phone,
      / gs_person-fname,
      / gs_person-lname,
      / gs_person-street,
      / gs_person-city.

**********************************************************************

*PARAMETERS: pa_c TYPE ZDOGENDER_B30 VALUE CHECK.
*
*WRITE:/ pa_c.
