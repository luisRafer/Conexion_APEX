prompt --application/shared_components/user_interface/lovs/lov_categorias
begin
--   Manifest
--     LOV_CATEGORIAS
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
 p_id=>wwv_flow_imp.id(136433524502304595161)
,p_lov_name=>'LOV_CATEGORIAS'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOMBRE AS D,',
'    ID AS R',
'FROM ELE_CATEGORIAS',
'WHERE ACTIVO = ''S''',
'ORDER BY NOMBRE'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>15719828302960
);
wwv_flow_imp.component_end;
end;
/
