*&---------------------------------------------------------------------*
*& Report ZPROGB30_0002
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogb30_0002.

TYPES: ty_age TYPE N LENGTH 3.

DATA: gv_age TYPE ty_age,  "Local Data Type
      gv_car TYPE S_CARR_ID. "Global Data Type

DATA gv_char TYPE C LENGTH 10. "Standard Data Type

*변수 선언시 Naming rule
*gv_ 글로벌 data obj
*lv_ 로컬 data obj
* 타입 선언시
*tv_ Type value
* 파라미터 선언시
* pv_ : parameter
* 상수 선언시
* gc_ : global constants

* 연습
* 로컬 데이터 타입으로 Character 10자리 선언
* Standard data type으로 길이는 3, 소수 2자리 까지 data obj 선언
* Date(날짜) type으로 Data object 선언
* Integer type으로 Data object선언 후 초기값 20할당
* Global data type으로 'S_CARRNAME'에 대한 변수 선언
* Global data type으로 'S_CONN_ID'에 대한 변수 선언

TYPES: ty_name(10) TYPE C.

PARAMETERS: pv_data TYPE C LENGTH 3 DEFAULT 'HIO'.

DATA: gv_rate TYPE P LENGTH 3 DECIMALS 2,
      gv_date TYPE D,
      gv_nmame TYPE ty_name,
      gv_int TYPE I VALUE 20,
      gv_carrname TYPE S_CARRNAME,
      gv_connid TYPE S_CONN_ID.

DATA gv_carrname2 LIKE gv_carrname.

"상수 : 상수는 value가 필수다.
CONSTANTS: gc_str TYPE string VALUE 'K-pop',
           gc_num TYPE I VALUE 100.

"text symbols
WRITE:/ 'MY selected variable :'(001),
      / gc_num,
      / text-001.

" Message Class/ Text symbols 를 사용하여 메세지 관리를 하는데,
" Text Symbols에서는 변수 사용할 수 없음
" 변수를 사용하려면 Message Class를 사용하자.
