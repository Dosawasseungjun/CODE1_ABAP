PROCESS BEFORE OUTPUT.
 MODULE STATUS_0100.
 MODULE INIT_DATA.
*
PROCESS AFTER INPUT.
  MODULE EXIT AT EXIT-COMMAND.
*  FIELD scarr-carrid MODULE CHECK_INPUT. "단일값 체크
*
*  CHAIN. " 다중값 체크
*    FIELD: sdyn_conn-carrid, sdyn_conn-connid.
*    MODULE CHECK_INPUTS.
*  ENDCHAIN.

*  "단일값 체크 : ON INPUT 값이 있을 때만 체크하도록 설정
*  FIELD scarr-carrid MODULE CHECK_INPUT ON INPUT.
*
*  "다중값 체크 : ON CHAIN-INPUT 값이 있을 때에만 체크하도록 설정
*  CHAIN.
*    FIELD: sdyn_conn-carrid, sdyn_conn-connid.
*    MODULE CHECK_INPUTS ON CHAIN-INPUT.
*  ENDCHAIN.

  "단일값 체크 : 값이 변경되었을 때 On REQUEST
  FIELD scarr-carrid MODULE CHECK_INPUT ON REQUEST.

  "다중값 체크 : 값이 변경되었을 때!
  CHAIN.
    FIELD: sdyn_conn-carrid, sdyn_conn-connid.
    MODULE CHECK_INPUTS ON CHAIN-REQUEST.
  ENDCHAIN.
 MODULE USER_COMMAND_0100.
