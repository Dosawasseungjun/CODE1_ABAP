*&---------------------------------------------------------------------*
*& Report ZPROGB30_0003
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogb30_0003.

* 대입 연산
*PARAMETERS: pa_num TYPE i.
*DATA: gv_data TYPE i.
*MOVE pa_num TO gv_data." gv_data = pa_num
*WRITE: / gv_data.

* 사칙 연산
*PARAMETERS: pa_num1 TYPE i, pa_num2 TYPE i.
*DATA: gv_result TYPE i.
*
*gv_result = pa_num1 + pa_num2.
*WRITE: / gv_result.
*gv_result = pa_num1 - pa_num2.
*WRITE: / gv_result.
*gv_result = pa_num1 * pa_num2.
*WRITE: / gv_result.
*gv_result = pa_num1 / pa_num2.
*WRITE: / gv_result.
*gv_result = pa_num1 ** pa_num2.
*WRITE: / gv_result.
*gv_result = pa_num1 DIV pa_num2.
*WRITE: / gv_result.
*gv_result = pa_num1 MOD pa_num2.
*WRITE: / gv_result.

* 조건문
* 여기도 똑같이 OR, AND 쓰면 됨ㅋㅋ NOT, IS NOT 도 쓸 수 있음 ㅎㅎ
