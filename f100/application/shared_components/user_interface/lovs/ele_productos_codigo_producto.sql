prompt --application/shared_components/user_interface/lovs/ele_productos_codigo_producto
begin
--   Manifest
--     ELE_PRODUCTOS.CODIGO_PRODUCTO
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
 p_id=>wwv_flow_imp.id(136443736664463781797)
,p_lov_name=>'ELE_PRODUCTOS.CODIGO_PRODUCTO'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ELE_PRODUCTOS'
,p_return_column_name=>'ID'
,p_display_column_name=>'CODIGO_PRODUCTO'
,p_default_sort_column_name=>'CODIGO_PRODUCTO'
,p_default_sort_direction=>'ASC'
,p_version_scn=>15719857988848
);
wwv_flow_imp.component_end;
end;
/
