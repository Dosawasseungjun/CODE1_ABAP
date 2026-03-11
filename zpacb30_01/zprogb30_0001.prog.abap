*&---------------------------------------------------------------------*
*& Report ZPROGB30_0001
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogb30_0001.

"주석처리 가능 (ctrl + < : 한줄 주석(*), ctrl + > : 주석 해제)
*PARAMETERS: pa_str TYPE C LENGTH 4,
*            pa_num TYPE I.
*WRITE: 'Your Input : ', pa_str, pa_num. "출력 키워드 WRITE

**********************************************************************

*PARAMETERS pa_num TYPE i.
*
*DATA gv_result TYPE i.
*
*MOVE pa_num TO gv_result.
*
*ADD 1 TO gv_result.
*
*WRITE 'Your input:'.
*WRITE pa_num.
*
*NEW-LINE.
*
*WRITE: 'Result:    ', gv_result.

**********************************************************************

PARAMETERS: pv_data(10) TYPE C OBLIGATORY DEFAULT 'HI', "필수 값, default 값
            pv_data2(10) TYPE C LOWER CASE VISIBLE LENGTH 2. "소문자 허용, 화면에 보여지는 입력필드의 길이 설정

PARAMETERS: pv_rad1 RADIOBUTTON GROUP RAD1 DEFAULT 'X',
            pv_rad2 RADIOBUTTON GROUP RAD1, pv_chk AS CHECKBOX.

NEW-LINE.

WRITE: 'Radio, Check: ', pv_rad1, pv_rad2, pv_chk.
NEW-LINE.

WRITE pv_data.
NEW-LINE.
WRITE pv_data2.
