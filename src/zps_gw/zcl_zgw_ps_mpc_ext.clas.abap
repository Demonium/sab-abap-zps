*"* ZPS — OData V2 Model Provider (extension). Generated (phase 2).
*"* EntityTypes <- read FMs, FunctionImports <- write FMs.
CLASS zcl_zgw_ps_mpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_model CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS define REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_ps_mpc_ext IMPLEMENTATION.
  METHOD define.
    DATA lo_entity TYPE REF TO /iwbep/if_mgw_odata_entity_typ.
    DATA lo_prop   TYPE REF TO /iwbep/if_mgw_odata_property.
    DATA lo_action TYPE REF TO /iwbep/if_mgw_odata_action.

    " --- EntityType Project ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'Project' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ProjectDefinition' iv_abap_fieldname = 'PROJECT_DEFINITION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Description' iv_abap_fieldname = 'DESCRIPTION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MaskId' iv_abap_fieldname = 'MASK_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ResponsibleNo' iv_abap_fieldname = 'RESPONSIBLE_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ApplicantNo' iv_abap_fieldname = 'APPLICANT_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CompCode' iv_abap_fieldname = 'COMP_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BusArea' iv_abap_fieldname = 'BUS_AREA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ControllingArea' iv_abap_fieldname = 'CONTROLLING_AREA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ProfitCtr' iv_abap_fieldname = 'PROFIT_CTR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ProjectCurrency' iv_abap_fieldname = 'PROJECT_CURRENCY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ProjectCurrencyIso' iv_abap_fieldname = 'PROJECT_CURRENCY_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NetworkAssignment' iv_abap_fieldname = 'NETWORK_ASSIGNMENT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Start' iv_abap_fieldname = 'START' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Finish' iv_abap_fieldname = 'FINISH' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Plant' iv_abap_fieldname = 'PLANT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Calendar' iv_abap_fieldname = 'CALENDAR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PlanBasic' iv_abap_fieldname = 'PLAN_BASIC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PlanFcst' iv_abap_fieldname = 'PLAN_FCST' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TimeUnit' iv_abap_fieldname = 'TIME_UNIT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TimeUnitIso' iv_abap_fieldname = 'TIME_UNIT_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NetworkProfile' iv_abap_fieldname = 'NETWORK_PROFILE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ProjectProfile' iv_abap_fieldname = 'PROJECT_PROFILE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BudgetProfile' iv_abap_fieldname = 'BUDGET_PROFILE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ProjectStock' iv_abap_fieldname = 'PROJECT_STOCK' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Objectclass' iv_abap_fieldname = 'OBJECTCLASS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Statistical' iv_abap_fieldname = 'STATISTICAL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Taxjurcode' iv_abap_fieldname = 'TAXJURCODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'IntProfile' iv_abap_fieldname = 'INT_PROFILE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'WbsSchedProfile' iv_abap_fieldname = 'WBS_SCHED_PROFILE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CshBdgtProfile' iv_abap_fieldname = 'CSH_BDGT_PROFILE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PlanProfile' iv_abap_fieldname = 'PLAN_PROFILE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'JointVenture' iv_abap_fieldname = 'JOINT_VENTURE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RecoveryInd' iv_abap_fieldname = 'RECOVERY_IND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'EquityType' iv_abap_fieldname = 'EQUITY_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'JvObjectType' iv_abap_fieldname = 'JV_OBJECT_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'JvJibClass' iv_abap_fieldname = 'JV_JIB_CLASS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'JvJibSubClassA' iv_abap_fieldname = 'JV_JIB_SUB_CLASS_A' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DeletionFlag' iv_abap_fieldname = 'DELETION_FLAG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ObjectclassExt' iv_abap_fieldname = 'OBJECTCLASS_EXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FuncArea' iv_abap_fieldname = 'FUNC_AREA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FuncAreaLong' iv_abap_fieldname = 'FUNC_AREA_LONG' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'ProjectSet' iv_entity_type_name = 'Project' ).

    " --- EntityType Network ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'Network' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Type' iv_abap_fieldname = 'TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Id' iv_abap_fieldname = 'ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Number' iv_abap_fieldname = 'NUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Message' iv_abap_fieldname = 'MESSAGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogNo' iv_abap_fieldname = 'LOG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogMsgNo' iv_abap_fieldname = 'LOG_MSG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV1' iv_abap_fieldname = 'MESSAGE_V1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV2' iv_abap_fieldname = 'MESSAGE_V2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV3' iv_abap_fieldname = 'MESSAGE_V3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV4' iv_abap_fieldname = 'MESSAGE_V4' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'NetworkSet' iv_entity_type_name = 'Network' ).

    " --- FunctionImport ProjectMaintain (BAPI_PROJECT_MAINTAIN) ---
    lo_action = model->create_action( iv_action_name = 'ProjectMaintain' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'IProjectDefinition' iv_abap_fieldname = 'I_PROJECT_DEFINITION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IProjectDefinitionUpd' iv_abap_fieldname = 'I_PROJECT_DEFINITION_UPD' )->set_type_edm_string( ).

    " --- FunctionImport ProjectSetStatus (BAPI_BUS2001_SET_STATUS) ---
    lo_action = model->create_action( iv_action_name = 'ProjectSetStatus' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'ProjectDefinition' iv_abap_fieldname = 'PROJECT_DEFINITION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'SetSystemStatus' iv_abap_fieldname = 'SET_SYSTEM_STATUS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'SetUserStatus' iv_abap_fieldname = 'SET_USER_STATUS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'UndoSystemStatus' iv_abap_fieldname = 'UNDO_SYSTEM_STATUS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'UndoUserStatus' iv_abap_fieldname = 'UNDO_USER_STATUS' )->set_type_edm_string( ).

    " --- FunctionImport WbsSetStatus (BAPI_BUS2054_SET_STATUS) ---
    lo_action = model->create_action( iv_action_name = 'WbsSetStatus' ).
    lo_action->set_http_method( 'POST' ).

    " --- FunctionImport NetworkCreate (BAPI_NETWORK_CREATE) ---
    lo_action = model->create_action( iv_action_name = 'NetworkCreate' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport NetworkSetStatus (BAPI_BUS2002_SET_STATUS) ---
    lo_action = model->create_action( iv_action_name = 'NetworkSetStatus' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Number' iv_abap_fieldname = 'NUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'SetSystemStatus' iv_abap_fieldname = 'SET_SYSTEM_STATUS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'SetUserStatus' iv_abap_fieldname = 'SET_USER_STATUS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'UndoSystemStatus' iv_abap_fieldname = 'UNDO_SYSTEM_STATUS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'UndoUserStatus' iv_abap_fieldname = 'UNDO_USER_STATUS' )->set_type_edm_string( ).

  ENDMETHOD.
ENDCLASS.
