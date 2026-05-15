*"* ZPS — Network (AUFK/AFKO) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zps_network PUBLIC.

  "! Wraps BAPI_NETWORK_GETDETAIL.
  METHODS network_getdetail
    IMPORTING
      !i_without_activity_element TYPE BAPINWGI-WO_ACT_ELEMENT OPTIONAL
      !i_without_activity_milestone TYPE BAPINWGI-WO_ACT_MILESTONE OPTIONAL
      !i_without_component TYPE BAPINWGI-WO_COMPONENT OPTIONAL
      !i_without_network TYPE BAPINWGI-WO_NETWORK OPTIONAL
      !i_without_network_activity TYPE BAPINWGI-WO_NETWORK_ACT OPTIONAL
      !i_without_relation TYPE BAPINWGI-WO_RELATION OPTIONAL
      !number TYPE BAPI_NETWORK_LIST-NETWORK
    EXPORTING
      !return TYPE BAPIRETURN1
    CHANGING
      !e_activity TYPE zif_zps_types=>tt_bapi_network_activity_exp
      !e_activity_element TYPE zif_zps_types=>tt_bapi_act_element_exp
      !e_activity_milestone TYPE zif_zps_types=>tt_bapi_act_milestone_exp
      !e_component TYPE zif_zps_types=>tt_bapi_component_exp
      !e_message_table TYPE zif_zps_types=>tt_bapi_meth_message
      !e_network TYPE zif_zps_types=>tt_bapi_network_exp
      !e_relation TYPE zif_zps_types=>tt_bapi_network_relation_exp
    RAISING zcx_zps_error.

  "! Wraps BAPI_NETWORK_CREATE.
  "! No introspection JSON yet — stub signature.
  METHODS network_create RAISING zcx_zps_error.

  "! Wraps BAPI_BUS2002_SET_STATUS.
  METHODS bus2002_set_status
    IMPORTING
      !number TYPE BAPI_NETWORK_LIST-NETWORK
      !set_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS OPTIONAL
      !set_user_status TYPE BAPI_USER_STATUS-USER_STATUS OPTIONAL
      !undo_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS OPTIONAL
      !undo_user_status TYPE BAPI_USER_STATUS-USER_STATUS OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN1
    CHANGING
      !e_result TYPE zif_zps_types=>tt_bapi_status_result
      !i_activity_system_status TYPE zif_zps_types=>tt_bapi_act_mnt_system_status
      !i_activity_user_status TYPE zif_zps_types=>tt_bapi_act_mnt_user_status
    RAISING zcx_zps_error.

ENDINTERFACE.
