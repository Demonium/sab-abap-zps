*"* ZPS — Project & WBS (PROJ/PRPS) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zps_project PUBLIC.

  "! Wraps BAPI_PROJECT_GETINFO.
  METHODS project_getinfo
    IMPORTING
      !project_definition TYPE BAPIPR-PROJECT_DEFINITION OPTIONAL
      !with_activities TYPE BAPIPR-WITH_ACTIVITIES OPTIONAL
      !with_milestones TYPE BAPIPR-WITH_MILESTONES OPTIONAL
      !with_subtree TYPE BAPIPR-WITH_SUBTREE OPTIONAL
    EXPORTING
      !e_project_definition TYPE BAPI_PROJECT_DEFINITION_EX
      !return TYPE BAPIRETURN1
    CHANGING
      !e_activity_table TYPE zif_zps_types=>tt_bapi_network_activity_exp
      !e_message_table TYPE zif_zps_types=>tt_bapi_meth_message
      !e_wbs_element_table TYPE zif_zps_types=>tt_bapi_wbs_element_exp
      !e_wbs_hierarchie_table TYPE zif_zps_types=>tt_bapi_wbs_hierarchie
      !e_wbs_milestone_table TYPE zif_zps_types=>tt_bapi_wbs_milestone_exp
      !i_wbs_element_table TYPE zif_zps_types=>tt_bapi_wbs_elements
    RAISING zcx_zps_error.

  "! Wraps BAPI_PS_PROJECT_GET_LIST.
  "! No introspection JSON yet — stub signature.
  METHODS ps_project_get_list RAISING zcx_zps_error.

  "! Wraps BAPI_PROJECT_MAINTAIN.
  METHODS project_maintain
    IMPORTING
      !i_project_definition TYPE BAPI_PROJECT_DEFINITION
      !i_project_definition_upd TYPE BAPI_PROJECT_DEFINITION_UP
    EXPORTING
      !return TYPE BAPIRETURN1
    CHANGING
      !e_message_table TYPE zif_zps_types=>tt_bapi_meth_message
      !i_activity TYPE zif_zps_types=>tt_bapi_network_activity
      !i_activity_element TYPE zif_zps_types=>tt_bapi_act_element
      !i_activity_element_update TYPE zif_zps_types=>tt_bapi_act_element_upd
      !i_activity_milestone TYPE zif_zps_types=>tt_bapi_act_milestone
      !i_activity_milestone_update TYPE zif_zps_types=>tt_bapi_act_milestone_upd
      !i_activity_update TYPE zif_zps_types=>tt_bapi_network_activity_up
      !i_method_project TYPE zif_zps_types=>tt_bapi_method_project
      !i_network TYPE zif_zps_types=>tt_bapi_network
      !i_network_update TYPE zif_zps_types=>tt_bapi_network_update
      !i_relation TYPE zif_zps_types=>tt_bapi_network_relation
      !i_relation_update TYPE zif_zps_types=>tt_bapi_network_relation_up
      !i_wbs_element_table TYPE zif_zps_types=>tt_bapi_wbs_element
      !i_wbs_element_table_update TYPE zif_zps_types=>tt_bapi_wbs_element_update
      !i_wbs_hierarchie_table TYPE zif_zps_types=>tt_bapi_wbs_hierarchie
      !i_wbs_milestone_table TYPE zif_zps_types=>tt_bapi_wbs_milestone
      !i_wbs_milestone_table_update TYPE zif_zps_types=>tt_bapi_wbs_milestone_upd
    RAISING zcx_zps_error.

  "! Wraps BAPI_BUS2001_SET_STATUS.
  METHODS bus2001_set_status
    IMPORTING
      !project_definition TYPE BAPIPR-PROJECT_DEFINITION
      !set_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS OPTIONAL
      !set_user_status TYPE BAPI_USER_STATUS-USER_STATUS OPTIONAL
      !undo_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS OPTIONAL
      !undo_user_status TYPE BAPI_USER_STATUS-USER_STATUS OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN1
    CHANGING
      !e_result TYPE zif_zps_types=>tt_bapi_status_result
    RAISING zcx_zps_error.

  "! Wraps BAPI_BUS2054_SET_STATUS.
  METHODS bus2054_set_status
    EXPORTING
      !return TYPE BAPIRETURN1
    CHANGING
      !e_result TYPE zif_zps_types=>tt_bapi_status_result
      !i_wbs_system_status TYPE zif_zps_types=>tt_bapi_wbs_mnt_system_status
      !i_wbs_user_status TYPE zif_zps_types=>tt_bapi_wbs_mnt_user_status
    RAISING zcx_zps_error.

ENDINTERFACE.
