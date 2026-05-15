*"* ZPS — Network (AUFK/AFKO) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zps_network constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zps_network_exit PUBLIC.

  METHODS before_network_getdetail
    CHANGING
      !i_without_activity_element TYPE BAPINWGI-WO_ACT_ELEMENT
      !i_without_activity_milestone TYPE BAPINWGI-WO_ACT_MILESTONE
      !i_without_component TYPE BAPINWGI-WO_COMPONENT
      !i_without_network TYPE BAPINWGI-WO_NETWORK
      !i_without_network_activity TYPE BAPINWGI-WO_NETWORK_ACT
      !i_without_relation TYPE BAPINWGI-WO_RELATION
      !number TYPE BAPI_NETWORK_LIST-NETWORK
      !return TYPE BAPIRETURN1
      !e_activity TYPE zif_zps_types=>tt_bapi_network_activity_exp
      !e_activity_element TYPE zif_zps_types=>tt_bapi_act_element_exp
      !e_activity_milestone TYPE zif_zps_types=>tt_bapi_act_milestone_exp
      !e_component TYPE zif_zps_types=>tt_bapi_component_exp
      !e_message_table TYPE zif_zps_types=>tt_bapi_meth_message
      !e_network TYPE zif_zps_types=>tt_bapi_network_exp
      !e_relation TYPE zif_zps_types=>tt_bapi_network_relation_exp.
  METHODS after_network_getdetail
    CHANGING
      !i_without_activity_element TYPE BAPINWGI-WO_ACT_ELEMENT
      !i_without_activity_milestone TYPE BAPINWGI-WO_ACT_MILESTONE
      !i_without_component TYPE BAPINWGI-WO_COMPONENT
      !i_without_network TYPE BAPINWGI-WO_NETWORK
      !i_without_network_activity TYPE BAPINWGI-WO_NETWORK_ACT
      !i_without_relation TYPE BAPINWGI-WO_RELATION
      !number TYPE BAPI_NETWORK_LIST-NETWORK
      !return TYPE BAPIRETURN1
      !e_activity TYPE zif_zps_types=>tt_bapi_network_activity_exp
      !e_activity_element TYPE zif_zps_types=>tt_bapi_act_element_exp
      !e_activity_milestone TYPE zif_zps_types=>tt_bapi_act_milestone_exp
      !e_component TYPE zif_zps_types=>tt_bapi_component_exp
      !e_message_table TYPE zif_zps_types=>tt_bapi_meth_message
      !e_network TYPE zif_zps_types=>tt_bapi_network_exp
      !e_relation TYPE zif_zps_types=>tt_bapi_network_relation_exp.

  METHODS before_network_create.
  METHODS after_network_create.

  METHODS before_bus2002_set_status
    CHANGING
      !number TYPE BAPI_NETWORK_LIST-NETWORK
      !set_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS
      !set_user_status TYPE BAPI_USER_STATUS-USER_STATUS
      !undo_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS
      !undo_user_status TYPE BAPI_USER_STATUS-USER_STATUS
      !return TYPE BAPIRETURN1
      !e_result TYPE zif_zps_types=>tt_bapi_status_result
      !i_activity_system_status TYPE zif_zps_types=>tt_bapi_act_mnt_system_status
      !i_activity_user_status TYPE zif_zps_types=>tt_bapi_act_mnt_user_status.
  METHODS after_bus2002_set_status
    CHANGING
      !number TYPE BAPI_NETWORK_LIST-NETWORK
      !set_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS
      !set_user_status TYPE BAPI_USER_STATUS-USER_STATUS
      !undo_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS
      !undo_user_status TYPE BAPI_USER_STATUS-USER_STATUS
      !return TYPE BAPIRETURN1
      !e_result TYPE zif_zps_types=>tt_bapi_status_result
      !i_activity_system_status TYPE zif_zps_types=>tt_bapi_act_mnt_system_status
      !i_activity_user_status TYPE zif_zps_types=>tt_bapi_act_mnt_user_status.

ENDINTERFACE.
