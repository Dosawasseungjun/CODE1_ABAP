*&---------------------------------------------------------------------*
*& Report ZPROGB30_0012
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprogb30_0012.

" 이미 있는 Table type 이용
DATA: gt_flight TYPE bc400_t_flights.

"Global structure type을 이용
DATA: gt_flight2 TYPE TABLE OF bc400_s_flight.

"DB Table (Transparent table) 사용
DATA: gt_flight3 TYPE TABLE OF scarr.

" Like 사용
DATA: gt_flight4 LIKE gt_flight3.

"Standard Internal table
DATA: gt_itab1 TYPE STANDARD TABLE OF bc400_s_flight
                    WITH DEFAULT KEY.

DATA: gt_itab2 TYPE STANDARD TABLE OF bc400_s_flight
                    WITH NON-UNIQUE KEY carrid connid.

DATA: gt_itab3 TYPE TABLE OF bc400_s_flight.

"Sorted Internal table
DATA: gt_itab4 TYPE SORTED TABLE OF bc400_s_flight
                    WITH NON-UNIQUE KEY carrid connid.

DATA: gt_itab5 TYPE SORTED TABLE OF bc400_s_flight
                    WITH UNIQUE KEY carrid connid.

" Hashed Internal Table
DATA: gt_itab6 TYPE HASHED TABLE OF bc400_s_flight
                    WITH UNIQUE KEY carrid connid.

**********************************************************************

" Global structure type
DATA gs_flight TYPE bc400_s_flight.

" transparent table 가지고도 스트럭쳐 변수 생성 가능
DATA gs_flight2 TYPE scarr.

" table의 line을 이용하여 structure 변수 생성
DATA gs_flight3 TYPE LINE OF bc400_t_flights.

" Like 사용
DATA gs_flight4 LIKE LINE OF gt_itab1.

**********************************************************************

DATA gt_connection TYPE bc400_t_connections.

DATA gs_s1 TYPE LINE OF bc400_t_connections.

DATA gt_itb1 TYPE TABLE OF bc400_s_connection.

DATA gs_connection LIKE LINE OF gt_itb1.

DATA: ee TYPE s_carr_id,
      ff LIKE TABLE OF gs_connection.
