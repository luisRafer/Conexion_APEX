prompt --application/shared_components/user_interface/lovs/ele_categorias_codigo_categoria
begin
--   Manifest
--     ELE_CATEGORIAS.CODIGO_CATEGORIA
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
 p_id=>wwv_flow_imp.id(136435024434893632624)
,p_lov_name=>'ELE_CATEGORIAS.CODIGO_CATEGORIA'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ELE_CATEGORIAS'
,p_return_column_name=>'ID'
,p_display_column_name=>'CODIGO_CATEGORIA'
,p_default_sort_column_name=>'CODIGO_CATEGORIA'
,p_default_sort_direction=>'ASC'
,p_version_scn=>15719835446491
);
wwv_flow_imp.component_end;
end;
/
