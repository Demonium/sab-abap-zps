*"* ZPS — Project & WBS (PROJ/PRPS) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zps_project constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zps_project_exit PUBLIC.

  METHODS before_project_getinfo
    CHANGING
      !project_definition TYPE BAPIPR-PROJECT_DEFINITION
      !with_activities TYPE BAPIPR-WITH_ACTIVITIES
      !with_milestones TYPE BAPIPR-WITH_MILESTONES
      !with_subtree TYPE BAPIPR-WITH_SUBTREE
      !e_project_definition TYPE BAPI_PROJECT_DEFINITION_EX
      !return TYPE BAPIRETURN1
      !e_activity_table TYPE zif_zps_types=>tt_bapi_network_activity_exp
      !e_message_table TYPE zif_zps_types=>tt_bapi_meth_message
      !e_wbs_element_table TYPE zif_zps_types=>tt_bapi_wbs_element_exp
      !e_wbs_hierarchie_table TYPE zif_zps_types=>tt_bapi_wbs_hierarchie
      !e_wbs_milestone_table TYPE zif_zps_types=>tt_bapi_wbs_milestone_exp
      !i_wbs_element_table TYPE zif_zps_types=>tt_bapi_wbs_elements.
  METHODS after_project_getinfo
    CHANGING
      !project_definition TYPE BAPIPR-PROJECT_DEFINITION
      !with_activities TYPE BAPIPR-WITH_ACTIVITIES
      !with_milestones TYPE BAPIPR-WITH_MILESTONES
      !with_subtree TYPE BAPIPR-WITH_SUBTREE
      !e_project_definition TYPE BAPI_PROJECT_DEFINITION_EX
      !return TYPE BAPIRETURN1
      !e_activity_table TYPE zif_zps_types=>tt_bapi_network_activity_exp
      !e_message_table TYPE zif_zps_types=>tt_bapi_meth_message
      !e_wbs_element_table TYPE zif_zps_types=>tt_bapi_wbs_element_exp
      !e_wbs_hierarchie_table TYPE zif_zps_types=>tt_bapi_wbs_hierarchie
      !e_wbs_milestone_table TYPE zif_zps_types=>tt_bapi_wbs_milestone_exp
      !i_wbs_element_table TYPE zif_zps_types=>tt_bapi_wbs_elements.

  METHODS before_ps_project_get_list.
  METHODS after_ps_project_get_list.

  METHODS before_project_maintain
    CHANGING
      !i_project_definition TYPE BAPI_PROJECT_DEFINITION
      !i_project_definition_upd TYPE BAPI_PROJECT_DEFINITION_UP
      !return TYPE BAPIRETURN1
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
      !i_wbs_milestone_table_update TYPE zif_zps_types=>tt_bapi_wbs_milestone_upd.
  METHODS after_project_maintain
    CHANGING
      !i_project_definition TYPE BAPI_PROJECT_DEFINITION
      !i_project_definition_upd TYPE BAPI_PROJECT_DEFINITION_UP
      !return TYPE BAPIRETURN1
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
      !i_wbs_milestone_table_update TYPE zif_zps_types=>tt_bapi_wbs_milestone_upd.

  METHODS before_bus2001_set_status
    CHANGING
      !project_definition TYPE BAPIPR-PROJECT_DEFINITION
      !set_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS
      !set_user_status TYPE BAPI_USER_STATUS-USER_STATUS
      !undo_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS
      !undo_user_status TYPE BAPI_USER_STATUS-USER_STATUS
      !return TYPE BAPIRETURN1
      !e_result TYPE zif_zps_types=>tt_bapi_status_result.
  METHODS after_bus2001_set_status
    CHANGING
      !project_definition TYPE BAPIPR-PROJECT_DEFINITION
      !set_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS
      !set_user_status TYPE BAPI_USER_STATUS-USER_STATUS
      !undo_system_status TYPE BAPI_SYSTEM_STATUS-SYSTEM_STATUS
      !undo_user_status TYPE BAPI_USER_STATUS-USER_STATUS
      !return TYPE BAPIRETURN1
      !e_result TYPE zif_zps_types=>tt_bapi_status_result.

  METHODS before_bus2054_set_status
    CHANGING
      !return TYPE BAPIRETURN1
      !e_result TYPE zif_zps_types=>tt_bapi_status_result
      !i_wbs_system_status TYPE zif_zps_types=>tt_bapi_wbs_mnt_system_status
      !i_wbs_user_status TYPE zif_zps_types=>tt_bapi_wbs_mnt_user_status.
  METHODS after_bus2054_set_status
    CHANGING
      !return TYPE BAPIRETURN1
      !e_result TYPE zif_zps_types=>tt_bapi_status_result
      !i_wbs_system_status TYPE zif_zps_types=>tt_bapi_wbs_mnt_system_status
      !i_wbs_user_status TYPE zif_zps_types=>tt_bapi_wbs_mnt_user_status.

ENDINTERFACE.
