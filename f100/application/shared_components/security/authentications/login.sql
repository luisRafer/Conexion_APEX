prompt --application/shared_components/security/authentications/login
begin
--   Manifest
--     AUTHENTICATION: login
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.13'
,p_default_workspace_id=>8843280110957523
,p_default_application_id=>100
,p_default_id_offset=>8845743610815895
,p_default_owner=>'WKSP_ESQUEMAPERSONAL'
);
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(136427630903078490723)
,p_name=>'login'
,p_scheme_type=>'NATIVE_OPEN_DOOR'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>15719823891482
);
wwv_flow_imp.component_end;
end;
/
