*"* ZPS — Project & WBS (PROJ/PRPS) adapter. Generated (phase 2).
*"* Optional zif_zps_project_exit runs before/after each FM call.
CLASS zcl_zps_project DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zps_project.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zps_project_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zps_project_exit.
ENDCLASS.

CLASS zcl_zps_project IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zps_project~project_getinfo.
    DATA l_project_definition TYPE BAPIPR-PROJECT_DEFINITION.
    DATA l_with_activities TYPE BAPIPR-WITH_ACTIVITIES.
    DATA l_with_milestones TYPE BAPIPR-WITH_MILESTONES.
    DATA l_with_subtree TYPE BAPIPR-WITH_SUBTREE.
    DATA l_e_project_definition TYPE BAPI_PROJECT_DEFINITION_EX.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_e_activity_table TYPE zif_zps_types=>tt_bapi_network_activity_exp.
    DATA l_e_message_table TYPE zif_zps_types=>tt_bapi_meth_message.
    DATA l_e_wbs_element_table TYPE zif_zps_types=>tt_bapi_wbs_element_exp.
    DATA l_e_wbs_hierarchie_table TYPE zif_zps_types=>tt_bapi_wbs_hierarchie.
    DATA l_e_wbs_milestone_table TYPE zif_zps_types=>tt_bapi_wbs_milestone_exp.
    DATA l_i_wbs_element_table TYPE zif_zps_types=>tt_bapi_wbs_elements.
    l_project_definition = project_definition.
    l_with_activities = with_activities.
    l_with_milestones = with_milestones.
    l_with_subtree = with_subtree.
    l_e_activity_table = e_activity_table.
    l_e_message_table = e_message_table.
    l_e_wbs_element_table = e_wbs_element_table.
    l_e_wbs_hierarchie_table = e_wbs_hierarchie_table.
    l_e_wbs_milestone_table = e_wbs_milestone_table.
    l_i_wbs_element_table = i_wbs_element_table.

    IF mo_exit IS BOUND.
      mo_exit->before_project_getinfo( CHANGING
        project_definition = l_project_definition
        with_activities = l_with_activities
        with_milestones = l_with_milestones
        with_subtree = l_with_subtree
        e_project_definition = l_e_project_definition
        return = l_return
        e_activity_table = l_e_activity_table
        e_message_table = l_e_message_table
        e_wbs_element_table = l_e_wbs_element_table
        e_wbs_hierarchie_table = l_e_wbs_hierarchie_table
        e_wbs_milestone_table = l_e_wbs_milestone_table
        i_wbs_element_table = l_i_wbs_element_table ).
    ENDIF.

    CALL FUNCTION 'BAPI_PROJECT_GETINFO'
      EXPORTING
        PROJECT_DEFINITION = l_project_definition
        WITH_ACTIVITIES    = l_with_activities
        WITH_MILESTONES    = l_with_milestones
        WITH_SUBTREE       = l_with_subtree
      IMPORTING
        E_PROJECT_DEFINITION = l_e_project_definition
        RETURN               = l_return
      TABLES
        E_ACTIVITY_TABLE       = l_e_activity_table
        E_MESSAGE_TABLE        = l_e_message_table
        E_WBS_ELEMENT_TABLE    = l_e_wbs_element_table
        E_WBS_HIERARCHIE_TABLE = l_e_wbs_hierarchie_table
        E_WBS_MILESTONE_TABLE  = l_e_wbs_milestone_table
        I_WBS_ELEMENT_TABLE    = l_i_wbs_element_table.

    IF mo_exit IS BOUND.
      mo_exit->after_project_getinfo( CHANGING
        project_definition = l_project_definition
        with_activities = l_with_activities
        with_milestones = l_with_milestones
        with_subtree = l_with_subtree
        e_project_definition = l_e_project_definition
        return = l_return
        e_activity_table = l_e_activity_table
        e_message_table = l_e_message_table
        e_wbs_element_table = l_e_wbs_element_table
        e_wbs_hierarchie_table = l_e_wbs_hierarchie_table
        e_wbs_milestone_table = l_e_wbs_milestone_table
        i_wbs_element_table = l_i_wbs_element_table ).
    ENDIF.

    e_project_definition = l_e_project_definition.
    return = l_return.
    e_activity_table = l_e_activity_table.
    e_message_table = l_e_message_table.
    e_wbs_element_table = l_e_wbs_element_table.
    e_wbs_hierarchie_table = l_e_wbs_hierarchie_table.
    e_wbs_milestone_table = l_e_wbs_milestone_table.
    i_wbs_element_table = l_i_wbs_element_table.
  ENDMETHOD.

  METHOD zif_zps_project~ps_project_get_list.
    " BAPI_PS_PROJECT_GET_LIST: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zps_error( ).
  ENDMETHOD.

  METHOD zif_zps_project~project_maintain.
    DATA l_i_project_definition TYPE BAPI_PROJECT_DEFINITION.
    DATA l_i_project_definition_upd TYPE BAPI_PROJECT_DEFINITION_UP.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_e_message_table TYPE zif_zps_types=>tt_bapi_meth_message.
    DATA l_i_activity TYPE zif_zps_types=>tt_bapi_network_activity.
    DATA l_i_activity_element TYPE zif_zps_types=>tt_bapi_act_element.
    DATA l_i_activity_element_update TYPE zif_zps_types=>tt_bapi_act_element_upd.
    DATA l_i_activity_milestone TYPE zif_zps_types=>tt_bapi_act_milestone.
    DATA l_i_activity_milestone_update TYPE zif_zps_types=>tt_bapi_act_milestone_upd.
    DATA l_i_activity_update TYPE zif_zps_types=>tt_bapi_network_activity_up.
    DATA l_i_method_project TYPE zif_zps_types=>tt_bapi_method_project.
    DATA l_i_network TYPE zif_zps_types=>tt_bapi_network.
    DATA l_i_network_update TYPE zif_zps_types=>tt_bapi_network_update.
    DATA l_i_relation TYPE zif_zps_types=>tt_bapi_network_relation.
    DATA l_i_relation_update TYPE zif_zps_types=>tt_bapi_network_relation_up.
    DATA l_i_wbs_element_table TYPE zif_zps_types=>tt_bapi_wbs_element.
    DATA l_i_wbs_element_table_update TYPE zif_zps_types=>tt_bapi_wbs_element_update.
    DATA l_i_wbs_hierarchie_table TYPE zif_zps_types=>tt_bapi_wbs_hierarchie.
    DATA l_i_wbs_milestone_table TYPE zif_zps_types=>tt_bapi_wbs_milestone.
    DATA l_i_wbs_milestone_table_update TYPE zif_zps_types=>tt_bapi_wbs_milestone_upd.
    l_i_project_definition = i_project_definition.
    l_i_project_definition_upd = i_project_definition_upd.
    l_e_message_table = e_message_table.
    l_i_activity = i_activity.
    l_i_activity_element = i_activity_element.
    l_i_activity_element_update = i_activity_element_update.
    l_i_activity_milestone = i_activity_milestone.
    l_i_activity_milestone_update = i_activity_milestone_update.
    l_i_activity_update = i_activity_update.
    l_i_method_project = i_method_project.
    l_i_network = i_network.
    l_i_network_update = i_network_update.
    l_i_relation = i_relation.
    l_i_relation_update = i_relation_update.
    l_i_wbs_element_table = i_wbs_element_table.
    l_i_wbs_element_table_update = i_wbs_element_table_update.
    l_i_wbs_hierarchie_table = i_wbs_hierarchie_table.
    l_i_wbs_milestone_table = i_wbs_milestone_table.
    l_i_wbs_milestone_table_update = i_wbs_milestone_table_update.

    IF mo_exit IS BOUND.
      mo_exit->before_project_maintain( CHANGING
        i_project_definition = l_i_project_definition
        i_project_definition_upd = l_i_project_definition_upd
        return = l_return
        e_message_table = l_e_message_table
        i_activity = l_i_activity
        i_activity_element = l_i_activity_element
        i_activity_element_update = l_i_activity_element_update
        i_activity_milestone = l_i_activity_milestone
        i_activity_milestone_update = l_i_activity_milestone_update
        i_activity_update = l_i_activity_update
        i_method_project = l_i_method_project
        i_network = l_i_network
        i_network_update = l_i_network_update
        i_relation = l_i_relation
        i_relation_update = l_i_relation_update
        i_wbs_element_table = l_i_wbs_element_table
        i_wbs_element_table_update = l_i_wbs_element_table_update
        i_wbs_hierarchie_table = l_i_wbs_hierarchie_table
        i_wbs_milestone_table = l_i_wbs_milestone_table
        i_wbs_milestone_table_update = l_i_wbs_milestone_table_update ).
    ENDIF.

    CALL FUNCTION 'BAPI_PROJECT_MAINTAIN'
      EXPORTING
        I_PROJECT_DEFINITION     = l_i_project_definition
        I_PROJECT_DEFINITION_UPD = l_i_project_definition_upd
      IMPORTING
        RETURN = l_return
      TABLES
        E_MESSAGE_TABLE              = l_e_message_table
        I_ACTIVITY                   = l_i_activity
        I_ACTIVITY_ELEMENT           = l_i_activity_element
        I_ACTIVITY_ELEMENT_UPDATE    = l_i_activity_element_update
        I_ACTIVITY_MILESTONE         = l_i_activity_milestone
        I_ACTIVITY_MILESTONE_UPDATE  = l_i_activity_milestone_update
        I_ACTIVITY_UPDATE            = l_i_activity_update
        I_METHOD_PROJECT             = l_i_method_project
        I_NETWORK                    = l_i_network
        I_NETWORK_UPDATE             = l_i_network_update
        I_RELATION                   = l_i_relation
        I_RELATION_UPDATE            = l_i_relation_update
        I_WBS_ELEMENT_TABLE          = l_i_wbs_element_table
        I_WBS_ELEMENT_TABLE_UPDATE   = l_i_wbs_element_table_update
        I_WBS_HIERARCHIE_TABLE       = l_i_wbs_hierarchie_table
        I_WBS_MILESTONE_TABLE        = l_i_wbs_milestone_table
        I_WBS_MILESTONE_TABLE_UPDATE = l_i_wbs_milestone_table_update.

    IF mo_exit IS BOUND.
      mo_exit->after_project_maintain( CHANGING
        i_project_definition = l_i_project_definition
        i_project_definition_upd = l_i_project_definition_upd
        return = l_return
        e_message_table = l_e_message_table
        i_activity = l_i_activity
        i_activity_element = l_i_activity_element
        i_activity_element_update = l_i_activity_element_update
        i_activity_milestone = l_i_activity_milestone
        i_activity_milestone_update = l_i_activity_milestone_update
        i_activity_update = l_i_activity_update
        i_method_project = l_i_method_project
        i_network = l_i_network
        i_network_update = l_i_network_update
        i_relation = l_i_relation
        i_relation_update = l_i_relation_update
        i_wbs_element_table = l_i_wbs_element_table
        i_wbs_element_table_update = l_i_wbs_element_table_update
        i_wbs_hierarchie_table = l_i_wbs_hierarchie_table
        i_wbs_milestone_table = l_i_wbs_milestone_table
        i_wbs_milestone_table_update = l_i_wbs_milestone_table_update ).
    ENDIF.

    return = l_return.
    e_message_table = l_e_message_table.
    i_activity = l_i_activity.
    i_activity_element = l_i_activity_element.
    i_activity_element_update = l_i_activity_element_update.
    i_activity_milestone = l_i_activity_milestone.
    i_activity_milestone_update = l_i_activity_milestone_update.
    i_activity_update = l_i_activity_update.
    i_method_project = l_i_method_project.
    i_network = l_i_network.
    i_network_update = l_i_network_update.
    i_relation = l_i_relation.
    i_relation_update = l_i_relation_update.
    i_wbs_element_table = l_i_wbs_element_table.
    i_wbs_element_table_update = l_i_wbs_element_table_update.
    i_wbs_hierarchie_table = l_i_wbs_hierarchie_table.
    i_wbs_milestone_table = l_i_wbs_milestone_table.
    i_wbs_milestone_table_update = l_i_wbs_milestone_table_update.
  ENDMETHOD.

  METHOD zif_zps_project~bus2001_set_status.
    DATA l_project_definition TYPE BAPIPR-PROJECT_DEFINITION.
    DATA l_set_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS.
    DATA l_set_user_status TYPE BAPI_USER_STATUS-USER_STATUS.
    DATA l_undo_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS.
    DATA l_undo_user_status TYPE BAPI_USER_STATUS-USER_STATUS.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_e_result TYPE zif_zps_types=>tt_bapi_status_result.
    l_project_definition = project_definition.
    l_set_system_status = set_system_status.
    l_set_user_status = set_user_status.
    l_undo_system_status = undo_system_status.
    l_undo_user_status = undo_user_status.
    l_e_result = e_result.

    IF mo_exit IS BOUND.
      mo_exit->before_bus2001_set_status( CHANGING
        project_definition = l_project_definition
        set_system_status = l_set_system_status
        set_user_status = l_set_user_status
        undo_system_status = l_undo_system_status
        undo_user_status = l_undo_user_status
        return = l_return
        e_result = l_e_result ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUS2001_SET_STATUS'
      EXPORTING
        PROJECT_DEFINITION = l_project_definition
        SET_SYSTEM_STATUS  = l_set_system_status
        SET_USER_STATUS    = l_set_user_status
        UNDO_SYSTEM_STATUS = l_undo_system_status
        UNDO_USER_STATUS   = l_undo_user_status
      IMPORTING
        RETURN = l_return
      TABLES
        E_RESULT = l_e_result.

    IF mo_exit IS BOUND.
      mo_exit->after_bus2001_set_status( CHANGING
        project_definition = l_project_definition
        set_system_status = l_set_system_status
        set_user_status = l_set_user_status
        undo_system_status = l_undo_system_status
        undo_user_status = l_undo_user_status
        return = l_return
        e_result = l_e_result ).
    ENDIF.

    return = l_return.
    e_result = l_e_result.
  ENDMETHOD.

  METHOD zif_zps_project~bus2054_set_status.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_e_result TYPE zif_zps_types=>tt_bapi_status_result.
    DATA l_i_wbs_system_status TYPE zif_zps_types=>tt_bapi_wbs_mnt_system_status.
    DATA l_i_wbs_user_status TYPE zif_zps_types=>tt_bapi_wbs_mnt_user_status.
    l_e_result = e_result.
    l_i_wbs_system_status = i_wbs_system_status.
    l_i_wbs_user_status = i_wbs_user_status.

    IF mo_exit IS BOUND.
      mo_exit->before_bus2054_set_status( CHANGING
        return = l_return
        e_result = l_e_result
        i_wbs_system_status = l_i_wbs_system_status
        i_wbs_user_status = l_i_wbs_user_status ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUS2054_SET_STATUS'
      IMPORTING
        RETURN = l_return
      TABLES
        E_RESULT            = l_e_result
        I_WBS_SYSTEM_STATUS = l_i_wbs_system_status
        I_WBS_USER_STATUS   = l_i_wbs_user_status.

    IF mo_exit IS BOUND.
      mo_exit->after_bus2054_set_status( CHANGING
        return = l_return
        e_result = l_e_result
        i_wbs_system_status = l_i_wbs_system_status
        i_wbs_user_status = l_i_wbs_user_status ).
    ENDIF.

    return = l_return.
    e_result = l_e_result.
    i_wbs_system_status = l_i_wbs_system_status.
    i_wbs_user_status = l_i_wbs_user_status.
  ENDMETHOD.

ENDCLASS.
