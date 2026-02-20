prompt --application/pages/page_00006
begin
--   Manifest
--     PAGE: 00006
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.13'
,p_default_workspace_id=>8843280110957523
,p_default_application_id=>100
,p_default_id_offset=>8845743610815895
,p_default_owner=>'WKSP_ESQUEMAPERSONAL'
);
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>'KARDEX DE INVENTARIO'
,p_alias=>'KARDEX-DE-INVENTARIO'
,p_step_title=>'KARDEX DE INVENTARIO'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(136440394217113352715)
,p_plug_name=>'Breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2531463326621247859
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_menu_id=>wwv_flow_imp.id(136429192581906121195)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4072363345357175094
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(136440394937848352717)
,p_plug_name=>'KARDEX DE INVENTARIO'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_query_type=>'TABLE'
,p_query_table=>'V_INVENTARIO_DETALLE'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_page_header=>'KARDEX DE INVENTARIO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(136440395021523352717)
,p_name=>'KARDEX DE INVENTARIO'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.:8:P8_ID:#ID#'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_owner=>'SYSTEM'
,p_internal_uid=>136431549277912536822
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(136440397292978353009)
,p_db_column_name=>'ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(136440397721552353009)
,p_db_column_name=>'NOMBRE_PRODUCTO'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Nombre Producto'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(136440398047271353009)
,p_db_column_name=>'CODIGO_PRODUCTO'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Codigo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(136440398462435353010)
,p_db_column_name=>'NOMBRE_SUCURSAL'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Nombre Sucursal'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(136440398866170353010)
,p_db_column_name=>'STOCK_ACTUAL'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Stock Actual'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(136441334075977739251)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1364324884'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID:NOMBRE_PRODUCTO:CODIGO_PRODUCTO:NOMBRE_SUCURSAL:STOCK_ACTUAL'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(136441919530807757380)
,p_report_id=>wwv_flow_imp.id(136441334075977739251)
,p_name=>'Alerta stock bajo'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'STOCK_ACTUAL'
,p_operator=>'<='
,p_expr=>'5'
,p_condition_sql=>' (case when ("STOCK_ACTUAL" <= to_number(#APXWS_EXPR#)) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# <= #APXWS_EXPR_NUMBER#  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_row_bg_color=>'#ffcccc'
,p_row_font_color=>'#ff0000'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(135957314577108271222)
,p_name=>'REFRESH'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(136440394937848352717)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(135957314680123271223)
,p_event_id=>wwv_flow_imp.id(135957314577108271222)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(136440394937848352717)
,p_attribute_01=>'N'
);
wwv_flow_imp.component_end;
end;
/
