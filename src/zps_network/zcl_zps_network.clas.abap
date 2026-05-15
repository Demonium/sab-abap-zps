*"* ZPS — Network (AUFK/AFKO) adapter. Generated (phase 2).
*"* Optional zif_zps_network_exit runs before/after each FM call.
CLASS zcl_zps_network DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zps_network.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zps_network_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zps_network_exit.
ENDCLASS.

CLASS zcl_zps_network IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zps_network~network_getdetail.
    DATA l_i_without_activity_element TYPE BAPINWGI-WO_ACT_ELEMENT.
    DATA l_i_without_activity_milestone TYPE BAPINWGI-WO_ACT_MILESTONE.
    DATA l_i_without_component TYPE BAPINWGI-WO_COMPONENT.
    DATA l_i_without_network TYPE BAPINWGI-WO_NETWORK.
    DATA l_i_without_network_activity TYPE BAPINWGI-WO_NETWORK_ACT.
    DATA l_i_without_relation TYPE BAPINWGI-WO_RELATION.
    DATA l_number TYPE BAPI_NETWORK_LIST-NETWORK.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_e_activity TYPE zif_zps_types=>tt_bapi_network_activity_exp.
    DATA l_e_activity_element TYPE zif_zps_types=>tt_bapi_act_element_exp.
    DATA l_e_activity_milestone TYPE zif_zps_types=>tt_bapi_act_milestone_exp.
    DATA l_e_component TYPE zif_zps_types=>tt_bapi_component_exp.
    DATA l_e_message_table TYPE zif_zps_types=>tt_bapi_meth_message.
    DATA l_e_network TYPE zif_zps_types=>tt_bapi_network_exp.
    DATA l_e_relation TYPE zif_zps_types=>tt_bapi_network_relation_exp.
    l_i_without_activity_element = i_without_activity_element.
    l_i_without_activity_milestone = i_without_activity_milestone.
    l_i_without_component = i_without_component.
    l_i_without_network = i_without_network.
    l_i_without_network_activity = i_without_network_activity.
    l_i_without_relation = i_without_relation.
    l_number = number.
    l_e_activity = e_activity.
    l_e_activity_element = e_activity_element.
    l_e_activity_milestone = e_activity_milestone.
    l_e_component = e_component.
    l_e_message_table = e_message_table.
    l_e_network = e_network.
    l_e_relation = e_relation.

    IF mo_exit IS BOUND.
      mo_exit->before_network_getdetail( CHANGING
        i_without_activity_element = l_i_without_activity_element
        i_without_activity_milestone = l_i_without_activity_milestone
        i_without_component = l_i_without_component
        i_without_network = l_i_without_network
        i_without_network_activity = l_i_without_network_activity
        i_without_relation = l_i_without_relation
        number = l_number
        return = l_return
        e_activity = l_e_activity
        e_activity_element = l_e_activity_element
        e_activity_milestone = l_e_activity_milestone
        e_component = l_e_component
        e_message_table = l_e_message_table
        e_network = l_e_network
        e_relation = l_e_relation ).
    ENDIF.

    CALL FUNCTION 'BAPI_NETWORK_GETDETAIL'
      EXPORTING
        I_WITHOUT_ACTIVITY_ELEMENT   = l_i_without_activity_element
        I_WITHOUT_ACTIVITY_MILESTONE = l_i_without_activity_milestone
        I_WITHOUT_COMPONENT          = l_i_without_component
        I_WITHOUT_NETWORK            = l_i_without_network
        I_WITHOUT_NETWORK_ACTIVITY   = l_i_without_network_activity
        I_WITHOUT_RELATION           = l_i_without_relation
        NUMBER                       = l_number
      IMPORTING
        RETURN = l_return
      TABLES
        E_ACTIVITY           = l_e_activity
        E_ACTIVITY_ELEMENT   = l_e_activity_element
        E_ACTIVITY_MILESTONE = l_e_activity_milestone
        E_COMPONENT          = l_e_component
        E_MESSAGE_TABLE      = l_e_message_table
        E_NETWORK            = l_e_network
        E_RELATION           = l_e_relation.

    IF mo_exit IS BOUND.
      mo_exit->after_network_getdetail( CHANGING
        i_without_activity_element = l_i_without_activity_element
        i_without_activity_milestone = l_i_without_activity_milestone
        i_without_component = l_i_without_component
        i_without_network = l_i_without_network
        i_without_network_activity = l_i_without_network_activity
        i_without_relation = l_i_without_relation
        number = l_number
        return = l_return
        e_activity = l_e_activity
        e_activity_element = l_e_activity_element
        e_activity_milestone = l_e_activity_milestone
        e_component = l_e_component
        e_message_table = l_e_message_table
        e_network = l_e_network
        e_relation = l_e_relation ).
    ENDIF.

    return = l_return.
    e_activity = l_e_activity.
    e_activity_element = l_e_activity_element.
    e_activity_milestone = l_e_activity_milestone.
    e_component = l_e_component.
    e_message_table = l_e_message_table.
    e_network = l_e_network.
    e_relation = l_e_relation.
  ENDMETHOD.

  METHOD zif_zps_network~network_create.
    " BAPI_NETWORK_CREATE: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zps_error( ).
  ENDMETHOD.

  METHOD zif_zps_network~bus2002_set_status.
    DATA l_number TYPE BAPI_NETWORK_LIST-NETWORK.
    DATA l_set_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS.
    DATA l_set_user_status TYPE BAPI_USER_STATUS-USER_STATUS.
    DATA l_undo_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS.
    DATA l_undo_user_status TYPE BAPI_USER_STATUS-USER_STATUS.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_e_result TYPE zif_zps_types=>tt_bapi_status_result.
    DATA l_i_activity_system_status TYPE zif_zps_types=>tt_bapi_act_mnt_system_status.
    DATA l_i_activity_user_status TYPE zif_zps_types=>tt_bapi_act_mnt_user_status.
    l_number = number.
    l_set_system_status = set_system_status.
    l_set_user_status = set_user_status.
    l_undo_system_status = undo_system_status.
    l_undo_user_status = undo_user_status.
    l_e_result = e_result.
    l_i_activity_system_status = i_activity_system_status.
    l_i_activity_user_status = i_activity_user_status.

    IF mo_exit IS BOUND.
      mo_exit->before_bus2002_set_status( CHANGING
        number = l_number
        set_system_status = l_set_system_status
        set_user_status = l_set_user_status
        undo_system_status = l_undo_system_status
        undo_user_status = l_undo_user_status
        return = l_return
        e_result = l_e_result
        i_activity_system_status = l_i_activity_system_status
        i_activity_user_status = l_i_activity_user_status ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUS2002_SET_STATUS'
      EXPORTING
        NUMBER             = l_number
        SET_SYSTEM_STATUS  = l_set_system_status
        SET_USER_STATUS    = l_set_user_status
        UNDO_SYSTEM_STATUS = l_undo_system_status
        UNDO_USER_STATUS   = l_undo_user_status
      IMPORTING
        RETURN = l_return
      TABLES
        E_RESULT                 = l_e_result
        I_ACTIVITY_SYSTEM_STATUS = l_i_activity_system_status
        I_ACTIVITY_USER_STATUS   = l_i_activity_user_status.

    IF mo_exit IS BOUND.
      mo_exit->after_bus2002_set_status( CHANGING
        number = l_number
        set_system_status = l_set_system_status
        set_user_status = l_set_user_status
        undo_system_status = l_undo_system_status
        undo_user_status = l_undo_user_status
        return = l_return
        e_result = l_e_result
        i_activity_system_status = l_i_activity_system_status
        i_activity_user_status = l_i_activity_user_status ).
    ENDIF.

    return = l_return.
    e_result = l_e_result.
    i_activity_system_status = l_i_activity_system_status.
    i_activity_user_status = l_i_activity_user_status.
  ENDMETHOD.

ENDCLASS.
