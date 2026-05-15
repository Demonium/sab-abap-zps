*"* ZPS — OData V2 Data Provider (extension). Generated (phase 2).
*"* Generic dispatch: GET_ENTITYSET over read entities, EXECUTE_ACTION
*"* over write actions. Each branch instantiates the assistance class
*"* (adapter zcl_zps_<area>) and calls its port method.
CLASS zcl_zgw_ps_dpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_data CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~get_entityset  REDEFINITION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~execute_action REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_ps_dpc_ext IMPLEMENTATION.

  METHOD /iwbep/if_mgw_appl_srv_runtime~get_entityset.
    DATA lo_network TYPE REF TO zcl_zps_network.
    DATA lo_project TYPE REF TO zcl_zps_project.
    CASE iv_entity_set_name.
      WHEN 'ProjectSet'.
        CREATE OBJECT lo_project.
        " assistance class: zcl_zps_project ; read FM: BAPI_PROJECT_GETINFO
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_project->zif_zps_project~project_getinfo( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'NetworkSet'.
        CREATE OBJECT lo_network.
        " assistance class: zcl_zps_network ; read FM: BAPI_NETWORK_GETDETAIL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_network->zif_zps_network~network_getdetail( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
    ENDCASE.
  ENDMETHOD.

  METHOD /iwbep/if_mgw_appl_srv_runtime~execute_action.
    DATA lo_network TYPE REF TO zcl_zps_network.
    DATA lo_project TYPE REF TO zcl_zps_project.
    CASE iv_action_name.
      WHEN 'ProjectMaintain'.
        CREATE OBJECT lo_project.
        " assistance class: zcl_zps_project ; write FM: BAPI_PROJECT_MAINTAIN
        " TODO bind it_parameter -> adapter params
        " lo_project->zif_zps_project~project_maintain( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'ProjectSetStatus'.
        CREATE OBJECT lo_project.
        " assistance class: zcl_zps_project ; write FM: BAPI_BUS2001_SET_STATUS
        " TODO bind it_parameter -> adapter params
        " lo_project->zif_zps_project~bus2001_set_status( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'WbsSetStatus'.
        CREATE OBJECT lo_project.
        " assistance class: zcl_zps_project ; write FM: BAPI_BUS2054_SET_STATUS
        " TODO bind it_parameter -> adapter params
        " lo_project->zif_zps_project~bus2054_set_status( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'NetworkCreate'.
        CREATE OBJECT lo_network.
        " assistance class: zcl_zps_network ; write FM: BAPI_NETWORK_CREATE
        " TODO bind it_parameter -> adapter params
        " lo_network->zif_zps_network~network_create( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'NetworkSetStatus'.
        CREATE OBJECT lo_network.
        " assistance class: zcl_zps_network ; write FM: BAPI_BUS2002_SET_STATUS
        " TODO bind it_parameter -> adapter params
        " lo_network->zif_zps_network~bus2002_set_status( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
    ENDCASE.
  ENDMETHOD.

ENDCLASS.
