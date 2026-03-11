
PROCESS BEFORE OUTPUT.
  MODULE status_0200.
  MODULE get_data.
* fill table control (only agencies, marked on list)
  LOOP AT gt_travelag_sel INTO gs_travelag
       WITH CONTROL tc_stravelag.
    MODULE trans_to_0200.
  ENDLOOP.
  MODULE clear_okcode.

*
PROCESS AFTER INPUT.
  MODULE exit AT EXIT-COMMAND.
  LOOP AT gt_travelag_sel.
    MODULE trans_from_0200.
  ENDLOOP.
  MODULE user_command_0200.
