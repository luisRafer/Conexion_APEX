prompt --application/shared_components/user_interface/lovs/ele_marcas_codigo_marca
begin
--   Manifest
--     ELE_MARCAS.CODIGO_MARCA
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.13'
,p_default_workspace_id=>8843280110957523
,p_default_application_id=>100
,p_default_id_offset=>8845743610815895
,p_default_owner=>'WKSP_ESQUEMAPERSONAL'
);
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(136435025129662632624)
,p_lov_name=>'ELE_MARCAS.CODIGO_MARCA'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ELE_MARCAS'
,p_return_column_name=>'ID'
,p_display_column_name=>'CODIGO_MARCA'
,p_default_sort_column_name=>'CODIGO_MARCA'
,p_default_sort_direction=>'ASC'
,p_version_scn=>15719835446520
);
wwv_flow_imp.component_end;
end;
/
