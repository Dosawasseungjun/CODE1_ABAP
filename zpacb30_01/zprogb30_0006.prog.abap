*&---------------------------------------------------------------------*
*& Report ZPROGB30_0006
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZPROGB30_0006 MESSAGE-ID ZMCB30. " 대표 메시지 클래스를 설정

*PARAMETERS: pa_small TYPE i,
*            pa_big   TYPE i.
*CONSTANTS gc_multiple TYPE i VALUE 3.
*
*IF pa_big IS INITIAL OR pa_small IS INITIAL.
*  " MESSAGE TEXT-001 TYPE 'E'. "숫자를 입력해주세요.
*  MESSAGE i000(ZMCB30) WITH 'Fisrt' 'Second'.
*  ELSEIF pa_big <= pa_small.
*    " MESSAGE TEXT-002 TYPE 'E'. "Small은 Big보다 클 수 없습니다.
*    MESSAGE i001. "이렇게 메시지 클래스를 생략가능!!! 맨위를 봐!!
*  ELSE.
*    DO.
*        IF pa_big < pa_small.
*          EXIT.
*        ENDIF.
*
*        IF pa_small MOD gc_multiple EQ 0.
*          WRITE:/ pa_small.
*        ENDIF.
*        pa_small = pa_small + 1.
*    ENDDO.
*ENDIF.

**********************************************************************

PARAMETERS: pa_name TYPE string.
CONSTANTS: gc_str(4) TYPE C VALUE 'CODE'.

MESSAGE i002 WITH pa_name gc_str.
