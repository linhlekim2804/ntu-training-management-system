--
-- PostgreSQL database dump
--

\restrict 6ynrV7nSFJKosza93hcBDGxtlmMMzDwXy374RVUwdB5nimb74uPyANUq7PtcEgd

-- Dumped from database version 16.13
-- Dumped by pg_dump version 16.13

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_role_id_foreign;
ALTER TABLE IF EXISTS ONLY public.thoi_khoa_bieus DROP CONSTRAINT IF EXISTS thoi_khoa_bieus_phong_hoc_id_foreign;
ALTER TABLE IF EXISTS ONLY public.thoi_khoa_bieus DROP CONSTRAINT IF EXISTS thoi_khoa_bieus_lop_hoc_phan_id_foreign;
ALTER TABLE IF EXISTS ONLY public.thoi_khoa_bieus DROP CONSTRAINT IF EXISTS thoi_khoa_bieus_hoc_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.student_grades DROP CONSTRAINT IF EXISTS student_grades_sinh_vien_id_foreign;
ALTER TABLE IF EXISTS ONLY public.student_grades DROP CONSTRAINT IF EXISTS student_grades_lop_hoc_phan_id_foreign;
ALTER TABLE IF EXISTS ONLY public.student_grades DROP CONSTRAINT IF EXISTS student_grades_lop_hoc_phan_dang_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.student_grades DROP CONSTRAINT IF EXISTS student_grades_hoc_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.student_grades DROP CONSTRAINT IF EXISTS student_grades_graded_by_foreign;
ALTER TABLE IF EXISTS ONLY public.student_grades DROP CONSTRAINT IF EXISTS student_grades_giang_vien_id_foreign;
ALTER TABLE IF EXISTS ONLY public.student_grades DROP CONSTRAINT IF EXISTS student_grades_dang_ky_hoc_phan_id_foreign;
ALTER TABLE IF EXISTS ONLY public.sinh_viens DROP CONSTRAINT IF EXISTS sinh_viens_user_id_foreign;
ALTER TABLE IF EXISTS ONLY public.sinh_viens DROP CONSTRAINT IF EXISTS sinh_viens_nganh_dao_tao_id_foreign;
ALTER TABLE IF EXISTS ONLY public.sinh_viens DROP CONSTRAINT IF EXISTS sinh_viens_lop_id_foreign;
ALTER TABLE IF EXISTS ONLY public.sinh_viens DROP CONSTRAINT IF EXISTS sinh_viens_don_vi_id_foreign;
ALTER TABLE IF EXISTS ONLY public.sinh_vien_chuong_trinhs DROP CONSTRAINT IF EXISTS sinh_vien_chuong_trinhs_sinh_vien_id_foreign;
ALTER TABLE IF EXISTS ONLY public.sinh_vien_chuong_trinhs DROP CONSTRAINT IF EXISTS sinh_vien_chuong_trinhs_phien_ban_ctdt_id_foreign;
ALTER TABLE IF EXISTS ONLY public.role_permissions DROP CONSTRAINT IF EXISTS role_permissions_role_id_foreign;
ALTER TABLE IF EXISTS ONLY public.role_permissions DROP CONSTRAINT IF EXISTS role_permissions_permission_id_foreign;
ALTER TABLE IF EXISTS ONLY public.quan_lys DROP CONSTRAINT IF EXISTS quan_lys_user_id_foreign;
ALTER TABLE IF EXISTS ONLY public.quan_lys DROP CONSTRAINT IF EXISTS quan_lys_don_vi_id_foreign;
ALTER TABLE IF EXISTS ONLY public.phong_hocs DROP CONSTRAINT IF EXISTS phong_hocs_giang_duong_id_foreign;
ALTER TABLE IF EXISTS ONLY public.phien_ban_ctdts DROP CONSTRAINT IF EXISTS phien_ban_ctdts_chuong_trinh_dao_tao_id_foreign;
ALTER TABLE IF EXISTS ONLY public.phien_ban_ctdt_hoc_phans DROP CONSTRAINT IF EXISTS phien_ban_ctdt_hoc_phans_phien_ban_ctdt_id_foreign;
ALTER TABLE IF EXISTS ONLY public.phien_ban_ctdt_hoc_phans DROP CONSTRAINT IF EXISTS phien_ban_ctdt_hoc_phans_nhom_hoc_phan_id_foreign;
ALTER TABLE IF EXISTS ONLY public.phien_ban_ctdt_hoc_phans DROP CONSTRAINT IF EXISTS phien_ban_ctdt_hoc_phans_hoc_phan_id_foreign;
ALTER TABLE IF EXISTS ONLY public.phien_ban_ctdt_hoc_phans DROP CONSTRAINT IF EXISTS phien_ban_ctdt_hoc_phans_chuyen_nganh_id_foreign;
ALTER TABLE IF EXISTS ONLY public.password_reset_tokens DROP CONSTRAINT IF EXISTS password_reset_tokens_user_id_foreign;
ALTER TABLE IF EXISTS ONLY public.nhom_hoc_phans DROP CONSTRAINT IF EXISTS nhom_hoc_phans_phien_ban_ctdt_id_foreign;
ALTER TABLE IF EXISTS ONLY public.nganh_dao_taos DROP CONSTRAINT IF EXISTS nganh_dao_taos_don_vi_id_foreign;
ALTER TABLE IF EXISTS ONLY public.lops DROP CONSTRAINT IF EXISTS lops_don_vi_id_foreign;
ALTER TABLE IF EXISTS ONLY public.lop_hoc_phans DROP CONSTRAINT IF EXISTS lop_hoc_phans_lop_hanh_chinh_id_foreign;
ALTER TABLE IF EXISTS ONLY public.lop_hoc_phans DROP CONSTRAINT IF EXISTS lop_hoc_phans_hoc_phan_id_foreign;
ALTER TABLE IF EXISTS ONLY public.lop_hoc_phans DROP CONSTRAINT IF EXISTS lop_hoc_phans_hoc_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.lop_hoc_phans DROP CONSTRAINT IF EXISTS lop_hoc_phans_giang_vien_id_foreign;
ALTER TABLE IF EXISTS ONLY public.lop_hoc_phan_dang_kys DROP CONSTRAINT IF EXISTS lop_hoc_phan_dang_kys_lop_hoc_phan_id_foreign;
ALTER TABLE IF EXISTS ONLY public.lop_hoc_phan_dang_kys DROP CONSTRAINT IF EXISTS lop_hoc_phan_dang_kys_hoc_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.ket_qua_hoc_taps DROP CONSTRAINT IF EXISTS ket_qua_hoc_taps_sinh_vien_id_foreign;
ALTER TABLE IF EXISTS ONLY public.ket_qua_hoc_taps DROP CONSTRAINT IF EXISTS ket_qua_hoc_taps_hoc_phan_id_foreign;
ALTER TABLE IF EXISTS ONLY public.ket_qua_hoc_taps DROP CONSTRAINT IF EXISTS ket_qua_hoc_taps_hoc_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.ke_hoach_hoc_taps DROP CONSTRAINT IF EXISTS ke_hoach_hoc_taps_sinh_vien_id_foreign;
ALTER TABLE IF EXISTS ONLY public.ke_hoach_hoc_taps DROP CONSTRAINT IF EXISTS ke_hoach_hoc_taps_hoc_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.ke_hoach_hoc_taps DROP CONSTRAINT IF EXISTS ke_hoach_hoc_taps_dot_dang_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.ke_hoach_hoc_tap_dot_dang_kys DROP CONSTRAINT IF EXISTS ke_hoach_hoc_tap_dot_dang_kys_target_hoc_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.ke_hoach_hoc_tap_dot_dang_kys DROP CONSTRAINT IF EXISTS ke_hoach_hoc_tap_dot_dang_kys_current_hoc_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.ke_hoach_hoc_tap_chi_tiets DROP CONSTRAINT IF EXISTS ke_hoach_hoc_tap_chi_tiets_ke_hoach_hoc_tap_id_foreign;
ALTER TABLE IF EXISTS ONLY public.ke_hoach_hoc_tap_chi_tiets DROP CONSTRAINT IF EXISTS ke_hoach_hoc_tap_chi_tiets_hoc_phan_id_foreign;
ALTER TABLE IF EXISTS ONLY public.ke_hoach_hoc_tap_chi_tiets DROP CONSTRAINT IF EXISTS ke_hoach_hoc_tap_chi_tiets_hoc_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.hoc_phans DROP CONSTRAINT IF EXISTS hoc_phans_don_vi_id_foreign;
ALTER TABLE IF EXISTS ONLY public.hoc_phan_tien_quyets DROP CONSTRAINT IF EXISTS hoc_phan_tien_quyets_hoc_phan_tien_quyet_id_foreign;
ALTER TABLE IF EXISTS ONLY public.hoc_phan_tien_quyets DROP CONSTRAINT IF EXISTS hoc_phan_tien_quyets_hoc_phan_id_foreign;
ALTER TABLE IF EXISTS ONLY public.hoc_phan_song_hanhs DROP CONSTRAINT IF EXISTS hoc_phan_song_hanhs_hoc_phan_song_hanh_id_foreign;
ALTER TABLE IF EXISTS ONLY public.hoc_phan_song_hanhs DROP CONSTRAINT IF EXISTS hoc_phan_song_hanhs_hoc_phan_id_foreign;
ALTER TABLE IF EXISTS ONLY public.hoc_phan_dang_ky_dot_dang_kys DROP CONSTRAINT IF EXISTS hoc_phan_dang_ky_dot_dang_kys_hoc_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.hoc_kys DROP CONSTRAINT IF EXISTS hoc_kys_nam_hoc_id_foreign;
ALTER TABLE IF EXISTS ONLY public.grade_weight_configs DROP CONSTRAINT IF EXISTS grade_weight_configs_lop_hoc_phan_id_foreign;
ALTER TABLE IF EXISTS ONLY public.grade_weight_configs DROP CONSTRAINT IF EXISTS grade_weight_configs_giang_vien_id_foreign;
ALTER TABLE IF EXISTS ONLY public.grade_input_periods DROP CONSTRAINT IF EXISTS grade_input_periods_hoc_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.grade_input_periods DROP CONSTRAINT IF EXISTS grade_input_periods_created_by_foreign;
ALTER TABLE IF EXISTS ONLY public.email_verifications DROP CONSTRAINT IF EXISTS email_verifications_user_id_foreign;
ALTER TABLE IF EXISTS ONLY public.districts DROP CONSTRAINT IF EXISTS districts_province_id_foreign;
ALTER TABLE IF EXISTS ONLY public.dang_ky_hoc_phans DROP CONSTRAINT IF EXISTS dang_ky_hoc_phans_sinh_vien_id_foreign;
ALTER TABLE IF EXISTS ONLY public.dang_ky_hoc_phans DROP CONSTRAINT IF EXISTS dang_ky_hoc_phans_lop_hoc_phan_id_foreign;
ALTER TABLE IF EXISTS ONLY public.dang_ky_hoc_phans DROP CONSTRAINT IF EXISTS dang_ky_hoc_phans_lop_hoc_phan_dang_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.dang_ky_hoc_phans DROP CONSTRAINT IF EXISTS dang_ky_hoc_phans_hoc_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.chuyen_viens DROP CONSTRAINT IF EXISTS chuyen_viens_user_id_foreign;
ALTER TABLE IF EXISTS ONLY public.chuyen_viens DROP CONSTRAINT IF EXISTS chuyen_viens_don_vi_id_foreign;
ALTER TABLE IF EXISTS ONLY public.chuyen_nganhs DROP CONSTRAINT IF EXISTS chuyen_nganhs_nganh_dao_tao_id_foreign;
ALTER TABLE IF EXISTS ONLY public.chuong_trinh_dao_taos DROP CONSTRAINT IF EXISTS chuong_trinh_dao_taos_nganh_dao_tao_id_foreign;
ALTER TABLE IF EXISTS ONLY public.chuong_trinh_dao_taos DROP CONSTRAINT IF EXISTS chuong_trinh_dao_taos_khoa_tuyen_sinh_id_foreign;
ALTER TABLE IF EXISTS ONLY public.chuong_trinh_dao_taos DROP CONSTRAINT IF EXISTS chuong_trinh_dao_taos_chuyen_nganh_id_foreign;
ALTER TABLE IF EXISTS ONLY public.cau_hinh_tuan_hocs DROP CONSTRAINT IF EXISTS cau_hinh_tuan_hocs_hoc_ky_id_foreign;
ALTER TABLE IF EXISTS ONLY public.can_bos DROP CONSTRAINT IF EXISTS can_bos_user_id_foreign;
ALTER TABLE IF EXISTS ONLY public.can_bos DROP CONSTRAINT IF EXISTS can_bos_don_vi_id_foreign;
DROP INDEX IF EXISTS public.users_profile_type_profile_id_index;
DROP INDEX IF EXISTS public.thoi_khoa_bieus_lop_hoc_phan_id_hoc_ky_id_index;
DROP INDEX IF EXISTS public.thoi_khoa_bieus_hoc_ky_id_phong_hoc_id_thu_index;
DROP INDEX IF EXISTS public.svct_student_locked_latest_idx;
DROP INDEX IF EXISTS public.student_grades_student_term_idx;
DROP INDEX IF EXISTS public.student_grades_class_idx;
DROP INDEX IF EXISTS public.sinh_vien_chuong_trinhs_sinh_vien_id_locked_index;
DROP INDEX IF EXISTS public.sessions_user_id_index;
DROP INDEX IF EXISTS public.sessions_last_activity_index;
DROP INDEX IF EXISTS public.personal_access_tokens_tokenable_type_tokenable_id_index;
DROP INDEX IF EXISTS public.personal_access_tokens_expires_at_index;
DROP INDEX IF EXISTS public.pbctdt_hp_version_group_course_idx;
DROP INDEX IF EXISTS public.password_reset_tokens_user_id_idx;
DROP INDEX IF EXISTS public.password_reset_tokens_email_index;
DROP INDEX IF EXISTS public.password_reset_tokens_email_created_at_idx;
DROP INDEX IF EXISTS public.nhom_hp_version_order_idx;
DROP INDEX IF EXISTS public.lops_don_vi_id_ma_khoi_index;
DROP INDEX IF EXISTS public.lop_hoc_phans_hoc_ky_id_ma_hoc_phan_index;
DROP INDEX IF EXISTS public.lhp_hoc_ky_hp_nhom_lop_unique;
DROP INDEX IF EXISTS public.khht_term_status_student_idx;
DROP INDEX IF EXISTS public.khht_student_period_status_idx;
DROP INDEX IF EXISTS public.khht_period_target_id_idx;
DROP INDEX IF EXISTS public.khht_period_status_window_id_idx;
DROP INDEX IF EXISTS public.khht_detail_term_plan_course_idx;
DROP INDEX IF EXISTS public.khht_detail_plan_term_course_idx;
DROP INDEX IF EXISTS public.ket_qua_hoc_taps_sinh_vien_id_trang_thai_index;
DROP INDEX IF EXISTS public.ket_qua_hoc_taps_sinh_vien_id_hoc_phan_id_index;
DROP INDEX IF EXISTS public.ket_qua_hoc_tap_sinh_vien_hoc_ky_new_idx;
DROP INDEX IF EXISTS public.ke_hoach_hoc_taps_hoc_ky_id_status_index;
DROP INDEX IF EXISTS public.ke_hoach_hoc_tap_dot_dang_kys_target_hoc_ky_id_status_index;
DROP INDEX IF EXISTS public.ke_hoach_hoc_tap_dot_dang_kys_starts_at_ends_at_index;
DROP INDEX IF EXISTS public.ke_hoach_hoc_tap_chi_tiets_hoc_phan_id_index;
DROP INDEX IF EXISTS public.ke_hoach_hoc_tap_chi_tiets_hoc_ky_id_index;
DROP INDEX IF EXISTS public.jobs_queue_index;
DROP INDEX IF EXISTS public.hpdk_registration_class_idx;
DROP INDEX IF EXISTS public.hpdk_period_term_status_idx;
DROP INDEX IF EXISTS public.hpdk_class_term_status_idx;
DROP INDEX IF EXISTS public.hoc_phan_tien_quyets_hoc_phan_id_loai_index;
DROP INDEX IF EXISTS public.hoc_phan_song_hanhs_hoc_phan_id_index;
DROP INDEX IF EXISTS public.hoc_kys_nam_hoc_id_index;
DROP INDEX IF EXISTS public.grade_period_term_status_idx;
DROP INDEX IF EXISTS public.cache_locks_expiration_index;
DROP INDEX IF EXISTS public.cache_expiration_index;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_username_unique;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY public.ton_giaos DROP CONSTRAINT IF EXISTS ton_giaos_thu_tu_unique;
ALTER TABLE IF EXISTS ONLY public.ton_giaos DROP CONSTRAINT IF EXISTS ton_giaos_ten_ton_giao_unique;
ALTER TABLE IF EXISTS ONLY public.ton_giaos DROP CONSTRAINT IF EXISTS ton_giaos_pkey;
ALTER TABLE IF EXISTS ONLY public.thoi_khoa_bieus DROP CONSTRAINT IF EXISTS thoi_khoa_bieus_pkey;
ALTER TABLE IF EXISTS ONLY public.student_grades DROP CONSTRAINT IF EXISTS student_grades_registration_unique;
ALTER TABLE IF EXISTS ONLY public.student_grades DROP CONSTRAINT IF EXISTS student_grades_pkey;
ALTER TABLE IF EXISTS ONLY public.sinh_viens DROP CONSTRAINT IF EXISTS sinh_viens_user_id_unique;
ALTER TABLE IF EXISTS ONLY public.sinh_viens DROP CONSTRAINT IF EXISTS sinh_viens_pkey;
ALTER TABLE IF EXISTS ONLY public.sinh_vien_chuong_trinhs DROP CONSTRAINT IF EXISTS sinh_vien_chuong_trinhs_sinh_vien_id_phien_ban_ctdt_id_unique;
ALTER TABLE IF EXISTS ONLY public.sinh_vien_chuong_trinhs DROP CONSTRAINT IF EXISTS sinh_vien_chuong_trinhs_pkey;
ALTER TABLE IF EXISTS ONLY public.sessions DROP CONSTRAINT IF EXISTS sessions_pkey;
ALTER TABLE IF EXISTS ONLY public.roles DROP CONSTRAINT IF EXISTS roles_pkey;
ALTER TABLE IF EXISTS ONLY public.roles DROP CONSTRAINT IF EXISTS roles_code_unique;
ALTER TABLE IF EXISTS ONLY public.role_permissions DROP CONSTRAINT IF EXISTS role_permissions_role_id_permission_id_unique;
ALTER TABLE IF EXISTS ONLY public.role_permissions DROP CONSTRAINT IF EXISTS role_permissions_pkey;
ALTER TABLE IF EXISTS ONLY public.quan_lys DROP CONSTRAINT IF EXISTS quan_lys_user_id_unique;
ALTER TABLE IF EXISTS ONLY public.quan_lys DROP CONSTRAINT IF EXISTS quan_lys_pkey;
ALTER TABLE IF EXISTS ONLY public.provinces DROP CONSTRAINT IF EXISTS provinces_pkey;
ALTER TABLE IF EXISTS ONLY public.provinces DROP CONSTRAINT IF EXISTS provinces_name_unique;
ALTER TABLE IF EXISTS ONLY public.phong_hocs DROP CONSTRAINT IF EXISTS phong_hocs_pkey;
ALTER TABLE IF EXISTS ONLY public.phong_hocs DROP CONSTRAINT IF EXISTS phong_hocs_ma_phong_unique;
ALTER TABLE IF EXISTS ONLY public.phien_ban_ctdts DROP CONSTRAINT IF EXISTS phien_ban_ctdts_pkey;
ALTER TABLE IF EXISTS ONLY public.phien_ban_ctdts DROP CONSTRAINT IF EXISTS phien_ban_ctdts_chuong_trinh_dao_tao_id_version_no_unique;
ALTER TABLE IF EXISTS ONLY public.phien_ban_ctdt_hoc_phans DROP CONSTRAINT IF EXISTS phien_ban_ctdt_hoc_phans_pkey;
ALTER TABLE IF EXISTS ONLY public.personal_access_tokens DROP CONSTRAINT IF EXISTS personal_access_tokens_token_unique;
ALTER TABLE IF EXISTS ONLY public.personal_access_tokens DROP CONSTRAINT IF EXISTS personal_access_tokens_pkey;
ALTER TABLE IF EXISTS ONLY public.permissions DROP CONSTRAINT IF EXISTS permissions_pkey;
ALTER TABLE IF EXISTS ONLY public.permissions DROP CONSTRAINT IF EXISTS permissions_code_unique;
ALTER TABLE IF EXISTS ONLY public.phien_ban_ctdt_hoc_phans DROP CONSTRAINT IF EXISTS pb_ctdt_hoc_phan_unique;
ALTER TABLE IF EXISTS ONLY public.password_reset_tokens DROP CONSTRAINT IF EXISTS password_reset_tokens_token_unique;
ALTER TABLE IF EXISTS ONLY public.password_reset_tokens DROP CONSTRAINT IF EXISTS password_reset_tokens_pkey;
ALTER TABLE IF EXISTS ONLY public.nhom_hoc_phans DROP CONSTRAINT IF EXISTS nhom_hoc_phans_pkey;
ALTER TABLE IF EXISTS ONLY public.nhom_hoc_phans DROP CONSTRAINT IF EXISTS nhom_hoc_phans_phien_ban_ctdt_id_ma_nhom_unique;
ALTER TABLE IF EXISTS ONLY public.nganh_dao_taos DROP CONSTRAINT IF EXISTS nganh_dao_taos_pkey;
ALTER TABLE IF EXISTS ONLY public.nganh_dao_taos DROP CONSTRAINT IF EXISTS nganh_dao_taos_ma_nganh_unique;
ALTER TABLE IF EXISTS ONLY public.nam_hocs DROP CONSTRAINT IF EXISTS nam_hocs_pkey;
ALTER TABLE IF EXISTS ONLY public.nam_hocs DROP CONSTRAINT IF EXISTS nam_hocs_nam_hoc_unique;
ALTER TABLE IF EXISTS ONLY public.migrations DROP CONSTRAINT IF EXISTS migrations_pkey;
ALTER TABLE IF EXISTS ONLY public.lops DROP CONSTRAINT IF EXISTS lops_pkey;
ALTER TABLE IF EXISTS ONLY public.lop_hoc_phans DROP CONSTRAINT IF EXISTS lop_hoc_phans_pkey;
ALTER TABLE IF EXISTS ONLY public.lop_hoc_phan_dang_kys DROP CONSTRAINT IF EXISTS lop_hoc_phan_dang_kys_pkey;
ALTER TABLE IF EXISTS ONLY public.khoa_tuyen_sinhs DROP CONSTRAINT IF EXISTS khoa_tuyen_sinhs_pkey;
ALTER TABLE IF EXISTS ONLY public.khoa_tuyen_sinhs DROP CONSTRAINT IF EXISTS khoa_tuyen_sinhs_ma_khoa_unique;
ALTER TABLE IF EXISTS ONLY public.ke_hoach_hoc_taps DROP CONSTRAINT IF EXISTS khht_student_period_unique;
ALTER TABLE IF EXISTS ONLY public.ke_hoach_hoc_tap_chi_tiets DROP CONSTRAINT IF EXISTS khht_detail_course_unique;
ALTER TABLE IF EXISTS ONLY public.ket_qua_hoc_taps DROP CONSTRAINT IF EXISTS ket_qua_hoc_taps_pkey;
ALTER TABLE IF EXISTS ONLY public.ket_qua_hoc_taps DROP CONSTRAINT IF EXISTS ket_qua_hoc_tap_unique;
ALTER TABLE IF EXISTS ONLY public.ke_hoach_hoc_taps DROP CONSTRAINT IF EXISTS ke_hoach_hoc_taps_pkey;
ALTER TABLE IF EXISTS ONLY public.ke_hoach_hoc_tap_dot_dang_kys DROP CONSTRAINT IF EXISTS ke_hoach_hoc_tap_dot_dang_kys_pkey;
ALTER TABLE IF EXISTS ONLY public.ke_hoach_hoc_tap_chi_tiets DROP CONSTRAINT IF EXISTS ke_hoach_hoc_tap_chi_tiets_pkey;
ALTER TABLE IF EXISTS ONLY public.jobs DROP CONSTRAINT IF EXISTS jobs_pkey;
ALTER TABLE IF EXISTS ONLY public.job_batches DROP CONSTRAINT IF EXISTS job_batches_pkey;
ALTER TABLE IF EXISTS ONLY public.dang_ky_hoc_phans DROP CONSTRAINT IF EXISTS hpdk_student_course_unique;
ALTER TABLE IF EXISTS ONLY public.lop_hoc_phan_dang_kys DROP CONSTRAINT IF EXISTS hpdk_class_term_unique;
ALTER TABLE IF EXISTS ONLY public.hoc_phans DROP CONSTRAINT IF EXISTS hoc_phans_pkey;
ALTER TABLE IF EXISTS ONLY public.hoc_phans DROP CONSTRAINT IF EXISTS hoc_phans_ma_hoc_phan_unique;
ALTER TABLE IF EXISTS ONLY public.hoc_phan_tien_quyets DROP CONSTRAINT IF EXISTS hoc_phan_tien_quyets_pkey;
ALTER TABLE IF EXISTS ONLY public.hoc_phan_tien_quyets DROP CONSTRAINT IF EXISTS hoc_phan_tien_quyet_unique;
ALTER TABLE IF EXISTS ONLY public.hoc_phan_song_hanhs DROP CONSTRAINT IF EXISTS hoc_phan_song_hanhs_pkey;
ALTER TABLE IF EXISTS ONLY public.hoc_phan_song_hanhs DROP CONSTRAINT IF EXISTS hoc_phan_song_hanh_unique;
ALTER TABLE IF EXISTS ONLY public.hoc_phan_dang_ky_dot_dang_kys DROP CONSTRAINT IF EXISTS hoc_phan_dang_ky_dot_dang_kys_pkey;
ALTER TABLE IF EXISTS ONLY public.hoc_kys DROP CONSTRAINT IF EXISTS hoc_kys_pkey;
ALTER TABLE IF EXISTS ONLY public.hoc_kys DROP CONSTRAINT IF EXISTS hoc_kys_nam_hoc_id_hoc_ky_unique;
ALTER TABLE IF EXISTS ONLY public.he_thong_cau_hinhs DROP CONSTRAINT IF EXISTS he_thong_cau_hinhs_pkey;
ALTER TABLE IF EXISTS ONLY public.grade_weight_configs DROP CONSTRAINT IF EXISTS grade_weight_configs_pkey;
ALTER TABLE IF EXISTS ONLY public.grade_weight_configs DROP CONSTRAINT IF EXISTS grade_weight_class_unique;
ALTER TABLE IF EXISTS ONLY public.grade_input_periods DROP CONSTRAINT IF EXISTS grade_input_periods_pkey;
ALTER TABLE IF EXISTS ONLY public.giang_duongs DROP CONSTRAINT IF EXISTS giang_duongs_pkey;
ALTER TABLE IF EXISTS ONLY public.giang_duongs DROP CONSTRAINT IF EXISTS giang_duongs_ma_giang_duong_unique;
ALTER TABLE IF EXISTS ONLY public.failed_jobs DROP CONSTRAINT IF EXISTS failed_jobs_uuid_unique;
ALTER TABLE IF EXISTS ONLY public.failed_jobs DROP CONSTRAINT IF EXISTS failed_jobs_pkey;
ALTER TABLE IF EXISTS ONLY public.email_verifications DROP CONSTRAINT IF EXISTS email_verifications_user_id_unique;
ALTER TABLE IF EXISTS ONLY public.email_verifications DROP CONSTRAINT IF EXISTS email_verifications_pkey;
ALTER TABLE IF EXISTS ONLY public.don_vis DROP CONSTRAINT IF EXISTS don_vis_pkey;
ALTER TABLE IF EXISTS ONLY public.don_vis DROP CONSTRAINT IF EXISTS don_vis_ma_don_vi_unique;
ALTER TABLE IF EXISTS ONLY public.districts DROP CONSTRAINT IF EXISTS districts_province_id_name_unique;
ALTER TABLE IF EXISTS ONLY public.districts DROP CONSTRAINT IF EXISTS districts_pkey;
ALTER TABLE IF EXISTS ONLY public.dang_ky_hoc_phans DROP CONSTRAINT IF EXISTS dang_ky_hoc_phans_pkey;
ALTER TABLE IF EXISTS ONLY public.dan_tocs DROP CONSTRAINT IF EXISTS dan_tocs_thu_tu_unique;
ALTER TABLE IF EXISTS ONLY public.dan_tocs DROP CONSTRAINT IF EXISTS dan_tocs_ten_dan_toc_unique;
ALTER TABLE IF EXISTS ONLY public.dan_tocs DROP CONSTRAINT IF EXISTS dan_tocs_pkey;
ALTER TABLE IF EXISTS ONLY public.chuyen_viens DROP CONSTRAINT IF EXISTS chuyen_viens_user_id_unique;
ALTER TABLE IF EXISTS ONLY public.chuyen_viens DROP CONSTRAINT IF EXISTS chuyen_viens_pkey;
ALTER TABLE IF EXISTS ONLY public.chuyen_nganhs DROP CONSTRAINT IF EXISTS chuyen_nganhs_pkey;
ALTER TABLE IF EXISTS ONLY public.chuyen_nganhs DROP CONSTRAINT IF EXISTS chuyen_nganhs_ma_chuyen_nganh_unique;
ALTER TABLE IF EXISTS ONLY public.chuong_trinh_dao_taos DROP CONSTRAINT IF EXISTS chuong_trinh_dao_taos_pkey;
ALTER TABLE IF EXISTS ONLY public.chuong_trinh_dao_taos DROP CONSTRAINT IF EXISTS chuong_trinh_dao_taos_ma_ctdt_unique;
ALTER TABLE IF EXISTS ONLY public.cau_hinh_tuan_hocs DROP CONSTRAINT IF EXISTS cau_hinh_tuan_hocs_pkey;
ALTER TABLE IF EXISTS ONLY public.cau_hinh_tuan_hocs DROP CONSTRAINT IF EXISTS cau_hinh_tuan_hocs_hoc_ky_id_unique;
ALTER TABLE IF EXISTS ONLY public.can_bos DROP CONSTRAINT IF EXISTS can_bos_user_id_unique;
ALTER TABLE IF EXISTS ONLY public.can_bos DROP CONSTRAINT IF EXISTS can_bos_pkey;
ALTER TABLE IF EXISTS ONLY public.cache DROP CONSTRAINT IF EXISTS cache_pkey;
ALTER TABLE IF EXISTS ONLY public.cache_locks DROP CONSTRAINT IF EXISTS cache_locks_pkey;
ALTER TABLE IF EXISTS public.users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.ton_giaos ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.thoi_khoa_bieus ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.student_grades ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.sinh_viens ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.sinh_vien_chuong_trinhs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.roles ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.role_permissions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.quan_lys ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.provinces ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.phong_hocs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.phien_ban_ctdts ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.phien_ban_ctdt_hoc_phans ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.personal_access_tokens ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.permissions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.password_reset_tokens ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.nhom_hoc_phans ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.nganh_dao_taos ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.nam_hocs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.migrations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.lops ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.lop_hoc_phans ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.lop_hoc_phan_dang_kys ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.khoa_tuyen_sinhs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.ket_qua_hoc_taps ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.ke_hoach_hoc_taps ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.ke_hoach_hoc_tap_dot_dang_kys ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.ke_hoach_hoc_tap_chi_tiets ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.jobs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.hoc_phans ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.hoc_phan_tien_quyets ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.hoc_phan_song_hanhs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.hoc_phan_dang_ky_dot_dang_kys ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.hoc_kys ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.grade_weight_configs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.grade_input_periods ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.giang_duongs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.failed_jobs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.email_verifications ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.don_vis ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.districts ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.dang_ky_hoc_phans ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.dan_tocs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.chuyen_viens ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.chuyen_nganhs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.chuong_trinh_dao_taos ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.cau_hinh_tuan_hocs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.can_bos ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.users_id_seq;
DROP TABLE IF EXISTS public.users;
DROP SEQUENCE IF EXISTS public.ton_giaos_id_seq;
DROP TABLE IF EXISTS public.ton_giaos;
DROP SEQUENCE IF EXISTS public.thoi_khoa_bieus_id_seq;
DROP TABLE IF EXISTS public.thoi_khoa_bieus;
DROP SEQUENCE IF EXISTS public.student_grades_id_seq;
DROP TABLE IF EXISTS public.student_grades;
DROP SEQUENCE IF EXISTS public.sinh_viens_id_seq;
DROP TABLE IF EXISTS public.sinh_viens;
DROP SEQUENCE IF EXISTS public.sinh_vien_chuong_trinhs_id_seq;
DROP TABLE IF EXISTS public.sinh_vien_chuong_trinhs;
DROP TABLE IF EXISTS public.sessions;
DROP SEQUENCE IF EXISTS public.roles_id_seq;
DROP TABLE IF EXISTS public.roles;
DROP SEQUENCE IF EXISTS public.role_permissions_id_seq;
DROP TABLE IF EXISTS public.role_permissions;
DROP SEQUENCE IF EXISTS public.quan_lys_id_seq;
DROP TABLE IF EXISTS public.quan_lys;
DROP SEQUENCE IF EXISTS public.provinces_id_seq;
DROP TABLE IF EXISTS public.provinces;
DROP SEQUENCE IF EXISTS public.phong_hocs_id_seq;
DROP TABLE IF EXISTS public.phong_hocs;
DROP SEQUENCE IF EXISTS public.phien_ban_ctdts_id_seq;
DROP TABLE IF EXISTS public.phien_ban_ctdts;
DROP SEQUENCE IF EXISTS public.phien_ban_ctdt_hoc_phans_id_seq;
DROP TABLE IF EXISTS public.phien_ban_ctdt_hoc_phans;
DROP SEQUENCE IF EXISTS public.personal_access_tokens_id_seq;
DROP TABLE IF EXISTS public.personal_access_tokens;
DROP SEQUENCE IF EXISTS public.permissions_id_seq;
DROP TABLE IF EXISTS public.permissions;
DROP SEQUENCE IF EXISTS public.password_reset_tokens_id_seq;
DROP TABLE IF EXISTS public.password_reset_tokens;
DROP SEQUENCE IF EXISTS public.nhom_hoc_phans_id_seq;
DROP TABLE IF EXISTS public.nhom_hoc_phans;
DROP SEQUENCE IF EXISTS public.nganh_dao_taos_id_seq;
DROP TABLE IF EXISTS public.nganh_dao_taos;
DROP SEQUENCE IF EXISTS public.nam_hocs_id_seq;
DROP TABLE IF EXISTS public.nam_hocs;
DROP SEQUENCE IF EXISTS public.migrations_id_seq;
DROP TABLE IF EXISTS public.migrations;
DROP SEQUENCE IF EXISTS public.lops_id_seq;
DROP TABLE IF EXISTS public.lops;
DROP SEQUENCE IF EXISTS public.lop_hoc_phans_id_seq;
DROP TABLE IF EXISTS public.lop_hoc_phans;
DROP SEQUENCE IF EXISTS public.lop_hoc_phan_dang_kys_id_seq;
DROP TABLE IF EXISTS public.lop_hoc_phan_dang_kys;
DROP SEQUENCE IF EXISTS public.khoa_tuyen_sinhs_id_seq;
DROP TABLE IF EXISTS public.khoa_tuyen_sinhs;
DROP SEQUENCE IF EXISTS public.ket_qua_hoc_taps_id_seq;
DROP TABLE IF EXISTS public.ket_qua_hoc_taps;
DROP SEQUENCE IF EXISTS public.ke_hoach_hoc_taps_id_seq;
DROP TABLE IF EXISTS public.ke_hoach_hoc_taps;
DROP SEQUENCE IF EXISTS public.ke_hoach_hoc_tap_dot_dang_kys_id_seq;
DROP TABLE IF EXISTS public.ke_hoach_hoc_tap_dot_dang_kys;
DROP SEQUENCE IF EXISTS public.ke_hoach_hoc_tap_chi_tiets_id_seq;
DROP TABLE IF EXISTS public.ke_hoach_hoc_tap_chi_tiets;
DROP SEQUENCE IF EXISTS public.jobs_id_seq;
DROP TABLE IF EXISTS public.jobs;
DROP TABLE IF EXISTS public.job_batches;
DROP SEQUENCE IF EXISTS public.hoc_phans_id_seq;
DROP TABLE IF EXISTS public.hoc_phans;
DROP SEQUENCE IF EXISTS public.hoc_phan_tien_quyets_id_seq;
DROP TABLE IF EXISTS public.hoc_phan_tien_quyets;
DROP SEQUENCE IF EXISTS public.hoc_phan_song_hanhs_id_seq;
DROP TABLE IF EXISTS public.hoc_phan_song_hanhs;
DROP SEQUENCE IF EXISTS public.hoc_phan_dang_ky_dot_dang_kys_id_seq;
DROP TABLE IF EXISTS public.hoc_phan_dang_ky_dot_dang_kys;
DROP SEQUENCE IF EXISTS public.hoc_kys_id_seq;
DROP TABLE IF EXISTS public.hoc_kys;
DROP TABLE IF EXISTS public.he_thong_cau_hinhs;
DROP SEQUENCE IF EXISTS public.grade_weight_configs_id_seq;
DROP TABLE IF EXISTS public.grade_weight_configs;
DROP SEQUENCE IF EXISTS public.grade_input_periods_id_seq;
DROP TABLE IF EXISTS public.grade_input_periods;
DROP SEQUENCE IF EXISTS public.giang_duongs_id_seq;
DROP TABLE IF EXISTS public.giang_duongs;
DROP SEQUENCE IF EXISTS public.failed_jobs_id_seq;
DROP TABLE IF EXISTS public.failed_jobs;
DROP SEQUENCE IF EXISTS public.email_verifications_id_seq;
DROP TABLE IF EXISTS public.email_verifications;
DROP SEQUENCE IF EXISTS public.don_vis_id_seq;
DROP TABLE IF EXISTS public.don_vis;
DROP SEQUENCE IF EXISTS public.districts_id_seq;
DROP TABLE IF EXISTS public.districts;
DROP SEQUENCE IF EXISTS public.dang_ky_hoc_phans_id_seq;
DROP TABLE IF EXISTS public.dang_ky_hoc_phans;
DROP SEQUENCE IF EXISTS public.dan_tocs_id_seq;
DROP TABLE IF EXISTS public.dan_tocs;
DROP SEQUENCE IF EXISTS public.chuyen_viens_id_seq;
DROP TABLE IF EXISTS public.chuyen_viens;
DROP SEQUENCE IF EXISTS public.chuyen_nganhs_id_seq;
DROP TABLE IF EXISTS public.chuyen_nganhs;
DROP SEQUENCE IF EXISTS public.chuong_trinh_dao_taos_id_seq;
DROP TABLE IF EXISTS public.chuong_trinh_dao_taos;
DROP SEQUENCE IF EXISTS public.cau_hinh_tuan_hocs_id_seq;
DROP TABLE IF EXISTS public.cau_hinh_tuan_hocs;
DROP SEQUENCE IF EXISTS public.can_bos_id_seq;
DROP TABLE IF EXISTS public.can_bos;
DROP TABLE IF EXISTS public.cache_locks;
DROP TABLE IF EXISTS public.cache;
DROP EXTENSION IF EXISTS pgcrypto;
--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: cache; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration integer NOT NULL
);


--
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration integer NOT NULL
);


--
-- Name: can_bos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.can_bos (
    id bigint NOT NULL,
    ten_giang_vien character varying(255) NOT NULL,
    ngay_sinh date,
    que_quan character varying(255),
    don_vi_id bigint,
    dia_chi text,
    so_dien_thoai character varying(20),
    chuc_vu character varying(255),
    chuc_danh character varying(255),
    email character varying(255),
    gioi_tinh character varying(20),
    ton_giao character varying(100),
    dan_toc character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    user_id character varying(50) NOT NULL
);


--
-- Name: can_bos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.can_bos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: can_bos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.can_bos_id_seq OWNED BY public.can_bos.id;


--
-- Name: cau_hinh_tuan_hocs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cau_hinh_tuan_hocs (
    id bigint NOT NULL,
    hoc_ky_id bigint NOT NULL,
    tuan_1_bat_dau date NOT NULL,
    so_tuan_mac_dinh smallint DEFAULT '15'::smallint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    tuan_nghis json
);


--
-- Name: cau_hinh_tuan_hocs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cau_hinh_tuan_hocs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cau_hinh_tuan_hocs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cau_hinh_tuan_hocs_id_seq OWNED BY public.cau_hinh_tuan_hocs.id;


--
-- Name: chuong_trinh_dao_taos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.chuong_trinh_dao_taos (
    id bigint NOT NULL,
    ma_ctdt character varying(50) NOT NULL,
    ten_ctdt character varying(255) NOT NULL,
    nganh_dao_tao_id bigint NOT NULL,
    chuyen_nganh_id bigint,
    khoa_tuyen_sinh_id bigint NOT NULL,
    tong_tin_chi_yeu_cau smallint,
    mo_ta text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: chuong_trinh_dao_taos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.chuong_trinh_dao_taos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: chuong_trinh_dao_taos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.chuong_trinh_dao_taos_id_seq OWNED BY public.chuong_trinh_dao_taos.id;


--
-- Name: chuyen_nganhs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.chuyen_nganhs (
    id bigint NOT NULL,
    nganh_dao_tao_id bigint NOT NULL,
    ma_chuyen_nganh character varying(50) NOT NULL,
    ten_chuyen_nganh character varying(255) NOT NULL,
    mo_ta character varying(500),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: chuyen_nganhs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.chuyen_nganhs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: chuyen_nganhs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.chuyen_nganhs_id_seq OWNED BY public.chuyen_nganhs.id;


--
-- Name: chuyen_viens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.chuyen_viens (
    id bigint NOT NULL,
    ten_chuyen_vien character varying(255) NOT NULL,
    email character varying(255),
    chuc_vu character varying(255),
    que_quan character varying(255),
    ngay_sinh date,
    so_dien_thoai character varying(20),
    gioi_tinh character varying(20),
    don_vi_id bigint,
    ton_giao character varying(100),
    dan_toc character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    user_id character varying(50) NOT NULL
);


--
-- Name: chuyen_viens_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.chuyen_viens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: chuyen_viens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.chuyen_viens_id_seq OWNED BY public.chuyen_viens.id;


--
-- Name: dan_tocs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dan_tocs (
    id bigint NOT NULL,
    ten_dan_toc character varying(100) NOT NULL,
    thu_tu smallint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: dan_tocs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.dan_tocs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: dan_tocs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.dan_tocs_id_seq OWNED BY public.dan_tocs.id;


--
-- Name: dang_ky_hoc_phans; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dang_ky_hoc_phans (
    id bigint NOT NULL,
    sinh_vien_id bigint NOT NULL,
    hoc_ky_id bigint NOT NULL,
    lop_hoc_phan_dang_ky_id bigint NOT NULL,
    lop_hoc_phan_id bigint NOT NULL,
    ma_hoc_phan character varying(50) NOT NULL,
    status character varying(20) DEFAULT 'registered'::character varying NOT NULL,
    registered_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: dang_ky_hoc_phans_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.dang_ky_hoc_phans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: dang_ky_hoc_phans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.dang_ky_hoc_phans_id_seq OWNED BY public.dang_ky_hoc_phans.id;


--
-- Name: districts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.districts (
    id bigint NOT NULL,
    province_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    code character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: districts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.districts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: districts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.districts_id_seq OWNED BY public.districts.id;


--
-- Name: don_vis; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.don_vis (
    id bigint NOT NULL,
    ma_don_vi character varying(50) NOT NULL,
    ten_don_vi character varying(255) NOT NULL,
    loai_don_vi character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT don_vis_loai_don_vi_check CHECK (((loai_don_vi)::text = ANY ((ARRAY['Đào tạo'::character varying, 'Quản lý'::character varying])::text[])))
);


--
-- Name: don_vis_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.don_vis_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: don_vis_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.don_vis_id_seq OWNED BY public.don_vis.id;


--
-- Name: email_verifications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.email_verifications (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    email_snapshot character varying(255),
    verified_at timestamp(0) without time zone,
    last_verification_sent_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: email_verifications_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.email_verifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: email_verifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.email_verifications_id_seq OWNED BY public.email_verifications.id;


--
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection text NOT NULL,
    queue text NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- Name: giang_duongs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.giang_duongs (
    id bigint NOT NULL,
    ma_giang_duong character varying(50) NOT NULL,
    ten_giang_duong character varying(255) NOT NULL,
    mo_ta character varying(500),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: giang_duongs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.giang_duongs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: giang_duongs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.giang_duongs_id_seq OWNED BY public.giang_duongs.id;


--
-- Name: grade_input_periods; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.grade_input_periods (
    id bigint NOT NULL,
    hoc_ky_id bigint NOT NULL,
    starts_at timestamp(0) without time zone NOT NULL,
    ends_at timestamp(0) without time zone NOT NULL,
    status character varying(20) DEFAULT 'open'::character varying NOT NULL,
    created_by bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: grade_input_periods_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.grade_input_periods_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: grade_input_periods_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.grade_input_periods_id_seq OWNED BY public.grade_input_periods.id;


--
-- Name: grade_weight_configs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.grade_weight_configs (
    id bigint NOT NULL,
    lop_hoc_phan_id bigint NOT NULL,
    giang_vien_id bigint,
    attendance_weight numeric(5,2) DEFAULT '10'::numeric NOT NULL,
    midterm_weight numeric(5,2) DEFAULT '30'::numeric NOT NULL,
    final_weight numeric(5,2) DEFAULT '60'::numeric NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    grade_mode character varying(20) DEFAULT 'numeric'::character varying NOT NULL
);


--
-- Name: grade_weight_configs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.grade_weight_configs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: grade_weight_configs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.grade_weight_configs_id_seq OWNED BY public.grade_weight_configs.id;


--
-- Name: he_thong_cau_hinhs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.he_thong_cau_hinhs (
    key character varying(100) NOT NULL,
    value character varying(255),
    updated_by character varying(50),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: hoc_kys; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.hoc_kys (
    id bigint NOT NULL,
    nam_hoc_id bigint NOT NULL,
    hoc_ky character varying(10) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: hoc_kys_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.hoc_kys_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: hoc_kys_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.hoc_kys_id_seq OWNED BY public.hoc_kys.id;


--
-- Name: hoc_phan_dang_ky_dot_dang_kys; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.hoc_phan_dang_ky_dot_dang_kys (
    id bigint NOT NULL,
    hoc_ky_id bigint NOT NULL,
    starts_at timestamp(0) without time zone NOT NULL,
    ends_at timestamp(0) without time zone NOT NULL,
    status character varying(20) DEFAULT 'open'::character varying NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: hoc_phan_dang_ky_dot_dang_kys_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.hoc_phan_dang_ky_dot_dang_kys_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: hoc_phan_dang_ky_dot_dang_kys_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.hoc_phan_dang_ky_dot_dang_kys_id_seq OWNED BY public.hoc_phan_dang_ky_dot_dang_kys.id;


--
-- Name: hoc_phan_song_hanhs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.hoc_phan_song_hanhs (
    id bigint NOT NULL,
    hoc_phan_id bigint NOT NULL,
    hoc_phan_song_hanh_id bigint NOT NULL,
    ghi_chu character varying(500),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: hoc_phan_song_hanhs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.hoc_phan_song_hanhs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: hoc_phan_song_hanhs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.hoc_phan_song_hanhs_id_seq OWNED BY public.hoc_phan_song_hanhs.id;


--
-- Name: hoc_phan_tien_quyets; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.hoc_phan_tien_quyets (
    id bigint NOT NULL,
    hoc_phan_id bigint NOT NULL,
    hoc_phan_tien_quyet_id bigint NOT NULL,
    loai character varying(255) DEFAULT 'bat_buoc'::character varying NOT NULL,
    ghi_chu character varying(500),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT hoc_phan_tien_quyets_loai_check CHECK (((loai)::text = ANY ((ARRAY['bat_buoc'::character varying, 'tu_chon'::character varying])::text[])))
);


--
-- Name: hoc_phan_tien_quyets_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.hoc_phan_tien_quyets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: hoc_phan_tien_quyets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.hoc_phan_tien_quyets_id_seq OWNED BY public.hoc_phan_tien_quyets.id;


--
-- Name: hoc_phans; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.hoc_phans (
    id bigint NOT NULL,
    don_vi_id bigint,
    ma_hoc_phan character varying(50) NOT NULL,
    ten_hoc_phan character varying(255) NOT NULL,
    so_tin_chi smallint NOT NULL,
    loai_hoc_phan character varying(255) DEFAULT 'khac'::character varying NOT NULL,
    mo_ta text,
    trang_thai boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    so_tiet_ly_thuyet smallint,
    so_tiet_thuc_hanh smallint,
    CONSTRAINT hoc_phans_loai_hoc_phan_check CHECK (((loai_hoc_phan)::text = ANY ((ARRAY['bat_buoc'::character varying, 'tu_chon'::character varying, 'co_so'::character varying, 'chuyen_nganh'::character varying, 'khac'::character varying])::text[])))
);


--
-- Name: hoc_phans_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.hoc_phans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: hoc_phans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.hoc_phans_id_seq OWNED BY public.hoc_phans.id;


--
-- Name: job_batches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.job_batches (
    id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    failed_job_ids text NOT NULL,
    options text,
    cancelled_at integer,
    created_at integer NOT NULL,
    finished_at integer
);


--
-- Name: jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


--
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- Name: ke_hoach_hoc_tap_chi_tiets; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ke_hoach_hoc_tap_chi_tiets (
    id bigint NOT NULL,
    ke_hoach_hoc_tap_id bigint NOT NULL,
    hoc_phan_id bigint NOT NULL,
    so_tin_chi smallint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    hoc_ky_id bigint
);


--
-- Name: ke_hoach_hoc_tap_chi_tiets_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ke_hoach_hoc_tap_chi_tiets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ke_hoach_hoc_tap_chi_tiets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ke_hoach_hoc_tap_chi_tiets_id_seq OWNED BY public.ke_hoach_hoc_tap_chi_tiets.id;


--
-- Name: ke_hoach_hoc_tap_dot_dang_kys; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ke_hoach_hoc_tap_dot_dang_kys (
    id bigint NOT NULL,
    current_hoc_ky_id bigint NOT NULL,
    target_hoc_ky_id bigint NOT NULL,
    starts_at timestamp(0) without time zone NOT NULL,
    ends_at timestamp(0) without time zone NOT NULL,
    status character varying(255) DEFAULT 'open'::character varying NOT NULL,
    ghi_chu character varying(500),
    created_by character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT ke_hoach_hoc_tap_dot_dang_kys_status_check CHECK (((status)::text = ANY ((ARRAY['draft'::character varying, 'open'::character varying, 'closed'::character varying])::text[])))
);


--
-- Name: ke_hoach_hoc_tap_dot_dang_kys_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ke_hoach_hoc_tap_dot_dang_kys_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ke_hoach_hoc_tap_dot_dang_kys_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ke_hoach_hoc_tap_dot_dang_kys_id_seq OWNED BY public.ke_hoach_hoc_tap_dot_dang_kys.id;


--
-- Name: ke_hoach_hoc_taps; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ke_hoach_hoc_taps (
    id bigint NOT NULL,
    sinh_vien_id bigint NOT NULL,
    dot_dang_ky_id bigint NOT NULL,
    hoc_ky_id bigint NOT NULL,
    tong_tin_chi smallint DEFAULT '0'::smallint NOT NULL,
    status character varying(255) DEFAULT 'submitted'::character varying NOT NULL,
    submitted_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT ke_hoach_hoc_taps_status_check CHECK (((status)::text = ANY ((ARRAY['draft'::character varying, 'submitted'::character varying, 'locked'::character varying, 'cancelled'::character varying])::text[])))
);


--
-- Name: ke_hoach_hoc_taps_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ke_hoach_hoc_taps_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ke_hoach_hoc_taps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ke_hoach_hoc_taps_id_seq OWNED BY public.ke_hoach_hoc_taps.id;


--
-- Name: ket_qua_hoc_taps; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ket_qua_hoc_taps (
    id bigint NOT NULL,
    sinh_vien_id bigint NOT NULL,
    hoc_phan_id bigint NOT NULL,
    lan_hoc smallint DEFAULT '1'::smallint NOT NULL,
    diem_he_10 numeric(4,2),
    diem_chu character varying(5),
    so_tin_chi_dat smallint DEFAULT '0'::smallint NOT NULL,
    trang_thai character varying(255) DEFAULT 'dang_hoc'::character varying NOT NULL,
    ngay_cap_nhat_ket_qua date,
    ghi_chu text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    hoc_ky_id bigint,
    CONSTRAINT ket_qua_hoc_taps_trang_thai_check CHECK (((trang_thai)::text = ANY ((ARRAY['dang_hoc'::character varying, 'da_dat'::character varying, 'khong_dat'::character varying, 'bo_hoc'::character varying])::text[])))
);


--
-- Name: ket_qua_hoc_taps_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ket_qua_hoc_taps_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ket_qua_hoc_taps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ket_qua_hoc_taps_id_seq OWNED BY public.ket_qua_hoc_taps.id;


--
-- Name: khoa_tuyen_sinhs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.khoa_tuyen_sinhs (
    id bigint NOT NULL,
    ma_khoa character varying(20) NOT NULL,
    nam_bat_dau smallint NOT NULL,
    nam_ket_thuc smallint,
    mo_ta character varying(500),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: khoa_tuyen_sinhs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.khoa_tuyen_sinhs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: khoa_tuyen_sinhs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.khoa_tuyen_sinhs_id_seq OWNED BY public.khoa_tuyen_sinhs.id;


--
-- Name: lop_hoc_phan_dang_kys; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lop_hoc_phan_dang_kys (
    id bigint NOT NULL,
    hoc_ky_id bigint NOT NULL,
    lop_hoc_phan_id bigint NOT NULL,
    si_so_toi_da integer DEFAULT 0 NOT NULL,
    status character varying(20) DEFAULT 'open'::character varying NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: lop_hoc_phan_dang_kys_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lop_hoc_phan_dang_kys_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: lop_hoc_phan_dang_kys_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lop_hoc_phan_dang_kys_id_seq OWNED BY public.lop_hoc_phan_dang_kys.id;


--
-- Name: lop_hoc_phans; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lop_hoc_phans (
    id bigint NOT NULL,
    hoc_phan_id bigint,
    hoc_ky_id bigint NOT NULL,
    lop_hanh_chinh_id bigint,
    ma_hoc_phan character varying(50) NOT NULL,
    ten_hoc_phan character varying(255) NOT NULL,
    lop_hoc_phan character varying(255) NOT NULL,
    ten_giang_vien character varying(255),
    si_so integer DEFAULT 0 NOT NULL,
    trang_thai boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    giang_vien_id bigint,
    nhom_hoc_phan character varying(50)
);


--
-- Name: lop_hoc_phans_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lop_hoc_phans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: lop_hoc_phans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lop_hoc_phans_id_seq OWNED BY public.lop_hoc_phans.id;


--
-- Name: lops; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lops (
    id bigint NOT NULL,
    don_vi_id bigint NOT NULL,
    lop_hoc_phan character varying(255) NOT NULL,
    si_so integer DEFAULT 0 NOT NULL,
    mo_hinh_dao_tao character varying(50) DEFAULT 'Tín chỉ'::character varying NOT NULL,
    ma_khoi character varying(100) NOT NULL,
    ten_khoi character varying(255) NOT NULL,
    ma_don_vi character varying(50) NOT NULL,
    ten_don_vi character varying(255) NOT NULL,
    trang_thai boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    ten_hoc_phan character varying(255),
    ten_giang_vien character varying(255)
);


--
-- Name: lops_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lops_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: lops_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lops_id_seq OWNED BY public.lops.id;


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: nam_hocs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.nam_hocs (
    id bigint NOT NULL,
    nam_hoc character varying(20) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: nam_hocs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.nam_hocs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: nam_hocs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.nam_hocs_id_seq OWNED BY public.nam_hocs.id;


--
-- Name: nganh_dao_taos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.nganh_dao_taos (
    id bigint NOT NULL,
    ma_nganh character varying(50) NOT NULL,
    ten_nganh character varying(255) NOT NULL,
    don_vi_id bigint,
    he_dao_tao character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    thoi_gian_dao_tao numeric(3,1) DEFAULT '4'::numeric NOT NULL,
    CONSTRAINT nganh_dao_taos_he_dao_tao_check CHECK (((he_dao_tao)::text = ANY ((ARRAY['Đại học Chính quy'::character varying, 'Vừa học vừa làm'::character varying, 'Đào tạo từ xa'::character varying])::text[])))
);


--
-- Name: nganh_dao_taos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.nganh_dao_taos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: nganh_dao_taos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.nganh_dao_taos_id_seq OWNED BY public.nganh_dao_taos.id;


--
-- Name: nhom_hoc_phans; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.nhom_hoc_phans (
    id bigint NOT NULL,
    phien_ban_ctdt_id bigint NOT NULL,
    ma_nhom character varying(50) NOT NULL,
    ten_nhom character varying(255) NOT NULL,
    min_tin_chi smallint DEFAULT '0'::smallint NOT NULL,
    min_so_mon smallint DEFAULT '0'::smallint NOT NULL,
    bat_buoc_toan_bo boolean DEFAULT false NOT NULL,
    thu_tu smallint DEFAULT '0'::smallint NOT NULL,
    mo_ta text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: nhom_hoc_phans_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.nhom_hoc_phans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: nhom_hoc_phans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.nhom_hoc_phans_id_seq OWNED BY public.nhom_hoc_phans.id;


--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.password_reset_tokens (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    expires_at timestamp(0) without time zone
);


--
-- Name: password_reset_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.password_reset_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: password_reset_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.password_reset_tokens_id_seq OWNED BY public.password_reset_tokens.id;


--
-- Name: permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.permissions (
    id bigint NOT NULL,
    code character varying(100) NOT NULL,
    name character varying(150) NOT NULL,
    module character varying(50) NOT NULL,
    description text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.permissions_id_seq OWNED BY public.permissions.id;


--
-- Name: personal_access_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.personal_access_tokens (
    id bigint NOT NULL,
    tokenable_type character varying(255) NOT NULL,
    tokenable_id bigint NOT NULL,
    name text NOT NULL,
    token character varying(64) NOT NULL,
    abilities text,
    last_used_at timestamp(0) without time zone,
    expires_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.personal_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.personal_access_tokens_id_seq OWNED BY public.personal_access_tokens.id;


--
-- Name: phien_ban_ctdt_hoc_phans; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.phien_ban_ctdt_hoc_phans (
    id bigint NOT NULL,
    phien_ban_ctdt_id bigint NOT NULL,
    hoc_phan_id bigint NOT NULL,
    nhom_hoc_phan_id bigint,
    vai_tro character varying(255) DEFAULT 'bat_buoc'::character varying NOT NULL,
    hoc_ky_goi_y smallint,
    ap_dung_cho character varying(255) DEFAULT 'all'::character varying NOT NULL,
    chuyen_nganh_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT phien_ban_ctdt_hoc_phans_ap_dung_cho_check CHECK (((ap_dung_cho)::text = ANY ((ARRAY['all'::character varying, 'major'::character varying, 'specialization'::character varying])::text[]))),
    CONSTRAINT phien_ban_ctdt_hoc_phans_vai_tro_check CHECK (((vai_tro)::text = ANY ((ARRAY['bat_buoc'::character varying, 'tu_chon'::character varying])::text[])))
);


--
-- Name: phien_ban_ctdt_hoc_phans_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.phien_ban_ctdt_hoc_phans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: phien_ban_ctdt_hoc_phans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.phien_ban_ctdt_hoc_phans_id_seq OWNED BY public.phien_ban_ctdt_hoc_phans.id;


--
-- Name: phien_ban_ctdts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.phien_ban_ctdts (
    id bigint NOT NULL,
    chuong_trinh_dao_tao_id bigint NOT NULL,
    version_no smallint NOT NULL,
    hieu_luc_tu date,
    hieu_luc_den date,
    trang_thai character varying(255) DEFAULT 'draft'::character varying NOT NULL,
    ghi_chu text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT phien_ban_ctdts_trang_thai_check CHECK (((trang_thai)::text = ANY ((ARRAY['draft'::character varying, 'published'::character varying, 'archived'::character varying])::text[])))
);


--
-- Name: phien_ban_ctdts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.phien_ban_ctdts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: phien_ban_ctdts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.phien_ban_ctdts_id_seq OWNED BY public.phien_ban_ctdts.id;


--
-- Name: phong_hocs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.phong_hocs (
    id bigint NOT NULL,
    giang_duong_id bigint NOT NULL,
    ma_phong character varying(50) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: phong_hocs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.phong_hocs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: phong_hocs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.phong_hocs_id_seq OWNED BY public.phong_hocs.id;


--
-- Name: provinces; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.provinces (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    code character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: provinces_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.provinces_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: provinces_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.provinces_id_seq OWNED BY public.provinces.id;


--
-- Name: quan_lys; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.quan_lys (
    id bigint NOT NULL,
    ten_nguoi_quan_ly character varying(255) NOT NULL,
    email character varying(255),
    chuc_vu character varying(255),
    que_quan character varying(255),
    ngay_sinh date,
    so_dien_thoai character varying(20),
    ton_giao character varying(100),
    dan_toc character varying(100),
    don_vi_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    user_id character varying(50) NOT NULL
);


--
-- Name: quan_lys_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.quan_lys_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: quan_lys_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.quan_lys_id_seq OWNED BY public.quan_lys.id;


--
-- Name: role_permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.role_permissions (
    id bigint NOT NULL,
    role_id bigint NOT NULL,
    permission_id bigint NOT NULL
);


--
-- Name: role_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.role_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: role_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.role_permissions_id_seq OWNED BY public.role_permissions.id;


--
-- Name: roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles (
    id bigint NOT NULL,
    code character varying(50) NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


--
-- Name: sinh_vien_chuong_trinhs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sinh_vien_chuong_trinhs (
    id bigint NOT NULL,
    sinh_vien_id bigint NOT NULL,
    phien_ban_ctdt_id bigint NOT NULL,
    ngay_ap_dung date,
    locked boolean DEFAULT false NOT NULL,
    ghi_chu text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: sinh_vien_chuong_trinhs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sinh_vien_chuong_trinhs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sinh_vien_chuong_trinhs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sinh_vien_chuong_trinhs_id_seq OWNED BY public.sinh_vien_chuong_trinhs.id;


--
-- Name: sinh_viens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sinh_viens (
    id bigint NOT NULL,
    anh character varying(500),
    ten_sinh_vien character varying(255) NOT NULL,
    ngay_sinh date,
    email character varying(255),
    so_dien_thoai character varying(20),
    ma_lop character varying(100),
    nganh_dao_tao_id bigint,
    don_vi_id bigint,
    he_dao_tao character varying(255),
    so_cccd character varying(20),
    ngay_cap_cccd date,
    noi_cap_cccd character varying(255),
    que_quan character varying(255),
    dan_toc character varying(100),
    ton_giao character varying(100),
    dia_chi_lien_lac text,
    so_dien_thoai_gia_dinh character varying(20),
    ho_ten_cha character varying(255),
    ho_ten_me character varying(255),
    ngay_sinh_cha date,
    ngay_sinh_me date,
    que_quan_cha character varying(255),
    que_quan_me character varying(255),
    nghe_nghiep_cha character varying(255),
    nghe_nghiep_me character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    user_id character varying(50) NOT NULL,
    gioi_tinh character varying(20),
    noi_sinh character varying(255),
    ten_don_vi character varying(255),
    ten_nganh_hoc character varying(255),
    ho_khau_tinh_thanh_pho character varying(255),
    ho_khau_quan_huyen character varying(255),
    que_quan_tinh_thanh_pho character varying(255),
    que_quan_quan_huyen character varying(255),
    lop_id bigint,
    nam_nhap_hoc smallint,
    khoa_hoc character varying(20),
    CONSTRAINT sinh_viens_he_dao_tao_check CHECK (((he_dao_tao IS NULL) OR ((he_dao_tao)::text = ANY ((ARRAY['Đại học Chính quy'::character varying, 'Vừa học vừa làm'::character varying, 'Đào tạo từ xa'::character varying])::text[]))))
);


--
-- Name: sinh_viens_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sinh_viens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sinh_viens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sinh_viens_id_seq OWNED BY public.sinh_viens.id;


--
-- Name: student_grades; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.student_grades (
    id bigint NOT NULL,
    dang_ky_hoc_phan_id bigint NOT NULL,
    sinh_vien_id bigint NOT NULL,
    hoc_ky_id bigint NOT NULL,
    lop_hoc_phan_id bigint NOT NULL,
    lop_hoc_phan_dang_ky_id bigint NOT NULL,
    giang_vien_id bigint,
    attendance_score numeric(4,2),
    midterm_score numeric(4,2),
    final_score numeric(4,2),
    average_score numeric(4,2),
    letter_grade character varying(20),
    grade_point numeric(3,2),
    result character varying(20) DEFAULT 'pending'::character varying NOT NULL,
    graded_by bigint,
    graded_at timestamp(0) without time zone,
    locked_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    note character varying(255)
);


--
-- Name: student_grades_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.student_grades_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: student_grades_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.student_grades_id_seq OWNED BY public.student_grades.id;


--
-- Name: thoi_khoa_bieus; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.thoi_khoa_bieus (
    id bigint NOT NULL,
    lop_hoc_phan_id bigint,
    phong_hoc_id bigint,
    hoc_ky_id bigint NOT NULL,
    thu smallint NOT NULL,
    tiet_bat_dau smallint NOT NULL,
    so_tiet smallint NOT NULL,
    tiet_ket_thuc smallint NOT NULL,
    tuan_bat_dau smallint NOT NULL,
    so_tuan smallint NOT NULL,
    tuan_ket_thuc smallint NOT NULL,
    created_by character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    ma_hoc_phan_snapshot character varying(50),
    ten_hoc_phan_snapshot character varying(255),
    lop_hoc_phan_snapshot character varying(255),
    ten_giang_vien_snapshot character varying(255),
    giang_vien_id_snapshot bigint,
    si_so_snapshot integer,
    ma_phong_snapshot character varying(50),
    nhom_hoc_phan_snapshot character varying(50)
);


--
-- Name: thoi_khoa_bieus_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.thoi_khoa_bieus_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: thoi_khoa_bieus_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.thoi_khoa_bieus_id_seq OWNED BY public.thoi_khoa_bieus.id;


--
-- Name: ton_giaos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ton_giaos (
    id bigint NOT NULL,
    ten_ton_giao character varying(100) NOT NULL,
    thu_tu smallint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: ton_giaos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ton_giaos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ton_giaos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ton_giaos_id_seq OWNED BY public.ton_giaos.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    username character varying(50) NOT NULL,
    password character varying(255) NOT NULL,
    role_id bigint NOT NULL,
    status boolean DEFAULT true NOT NULL,
    last_login_at timestamp(0) without time zone,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    profile_id bigint,
    profile_type character varying(255)
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: can_bos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.can_bos ALTER COLUMN id SET DEFAULT nextval('public.can_bos_id_seq'::regclass);


--
-- Name: cau_hinh_tuan_hocs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cau_hinh_tuan_hocs ALTER COLUMN id SET DEFAULT nextval('public.cau_hinh_tuan_hocs_id_seq'::regclass);


--
-- Name: chuong_trinh_dao_taos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuong_trinh_dao_taos ALTER COLUMN id SET DEFAULT nextval('public.chuong_trinh_dao_taos_id_seq'::regclass);


--
-- Name: chuyen_nganhs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuyen_nganhs ALTER COLUMN id SET DEFAULT nextval('public.chuyen_nganhs_id_seq'::regclass);


--
-- Name: chuyen_viens id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuyen_viens ALTER COLUMN id SET DEFAULT nextval('public.chuyen_viens_id_seq'::regclass);


--
-- Name: dan_tocs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dan_tocs ALTER COLUMN id SET DEFAULT nextval('public.dan_tocs_id_seq'::regclass);


--
-- Name: dang_ky_hoc_phans id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dang_ky_hoc_phans ALTER COLUMN id SET DEFAULT nextval('public.dang_ky_hoc_phans_id_seq'::regclass);


--
-- Name: districts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.districts ALTER COLUMN id SET DEFAULT nextval('public.districts_id_seq'::regclass);


--
-- Name: don_vis id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.don_vis ALTER COLUMN id SET DEFAULT nextval('public.don_vis_id_seq'::regclass);


--
-- Name: email_verifications id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_verifications ALTER COLUMN id SET DEFAULT nextval('public.email_verifications_id_seq'::regclass);


--
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- Name: giang_duongs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.giang_duongs ALTER COLUMN id SET DEFAULT nextval('public.giang_duongs_id_seq'::regclass);


--
-- Name: grade_input_periods id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grade_input_periods ALTER COLUMN id SET DEFAULT nextval('public.grade_input_periods_id_seq'::regclass);


--
-- Name: grade_weight_configs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grade_weight_configs ALTER COLUMN id SET DEFAULT nextval('public.grade_weight_configs_id_seq'::regclass);


--
-- Name: hoc_kys id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_kys ALTER COLUMN id SET DEFAULT nextval('public.hoc_kys_id_seq'::regclass);


--
-- Name: hoc_phan_dang_ky_dot_dang_kys id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phan_dang_ky_dot_dang_kys ALTER COLUMN id SET DEFAULT nextval('public.hoc_phan_dang_ky_dot_dang_kys_id_seq'::regclass);


--
-- Name: hoc_phan_song_hanhs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phan_song_hanhs ALTER COLUMN id SET DEFAULT nextval('public.hoc_phan_song_hanhs_id_seq'::regclass);


--
-- Name: hoc_phan_tien_quyets id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phan_tien_quyets ALTER COLUMN id SET DEFAULT nextval('public.hoc_phan_tien_quyets_id_seq'::regclass);


--
-- Name: hoc_phans id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phans ALTER COLUMN id SET DEFAULT nextval('public.hoc_phans_id_seq'::regclass);


--
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- Name: ke_hoach_hoc_tap_chi_tiets id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_tap_chi_tiets ALTER COLUMN id SET DEFAULT nextval('public.ke_hoach_hoc_tap_chi_tiets_id_seq'::regclass);


--
-- Name: ke_hoach_hoc_tap_dot_dang_kys id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_tap_dot_dang_kys ALTER COLUMN id SET DEFAULT nextval('public.ke_hoach_hoc_tap_dot_dang_kys_id_seq'::regclass);


--
-- Name: ke_hoach_hoc_taps id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_taps ALTER COLUMN id SET DEFAULT nextval('public.ke_hoach_hoc_taps_id_seq'::regclass);


--
-- Name: ket_qua_hoc_taps id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ket_qua_hoc_taps ALTER COLUMN id SET DEFAULT nextval('public.ket_qua_hoc_taps_id_seq'::regclass);


--
-- Name: khoa_tuyen_sinhs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.khoa_tuyen_sinhs ALTER COLUMN id SET DEFAULT nextval('public.khoa_tuyen_sinhs_id_seq'::regclass);


--
-- Name: lop_hoc_phan_dang_kys id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lop_hoc_phan_dang_kys ALTER COLUMN id SET DEFAULT nextval('public.lop_hoc_phan_dang_kys_id_seq'::regclass);


--
-- Name: lop_hoc_phans id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lop_hoc_phans ALTER COLUMN id SET DEFAULT nextval('public.lop_hoc_phans_id_seq'::regclass);


--
-- Name: lops id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lops ALTER COLUMN id SET DEFAULT nextval('public.lops_id_seq'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: nam_hocs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nam_hocs ALTER COLUMN id SET DEFAULT nextval('public.nam_hocs_id_seq'::regclass);


--
-- Name: nganh_dao_taos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nganh_dao_taos ALTER COLUMN id SET DEFAULT nextval('public.nganh_dao_taos_id_seq'::regclass);


--
-- Name: nhom_hoc_phans id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nhom_hoc_phans ALTER COLUMN id SET DEFAULT nextval('public.nhom_hoc_phans_id_seq'::regclass);


--
-- Name: password_reset_tokens id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens ALTER COLUMN id SET DEFAULT nextval('public.password_reset_tokens_id_seq'::regclass);


--
-- Name: permissions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions ALTER COLUMN id SET DEFAULT nextval('public.permissions_id_seq'::regclass);


--
-- Name: personal_access_tokens id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.personal_access_tokens_id_seq'::regclass);


--
-- Name: phien_ban_ctdt_hoc_phans id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phien_ban_ctdt_hoc_phans ALTER COLUMN id SET DEFAULT nextval('public.phien_ban_ctdt_hoc_phans_id_seq'::regclass);


--
-- Name: phien_ban_ctdts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phien_ban_ctdts ALTER COLUMN id SET DEFAULT nextval('public.phien_ban_ctdts_id_seq'::regclass);


--
-- Name: phong_hocs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phong_hocs ALTER COLUMN id SET DEFAULT nextval('public.phong_hocs_id_seq'::regclass);


--
-- Name: provinces id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.provinces ALTER COLUMN id SET DEFAULT nextval('public.provinces_id_seq'::regclass);


--
-- Name: quan_lys id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quan_lys ALTER COLUMN id SET DEFAULT nextval('public.quan_lys_id_seq'::regclass);


--
-- Name: role_permissions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions ALTER COLUMN id SET DEFAULT nextval('public.role_permissions_id_seq'::regclass);


--
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- Name: sinh_vien_chuong_trinhs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sinh_vien_chuong_trinhs ALTER COLUMN id SET DEFAULT nextval('public.sinh_vien_chuong_trinhs_id_seq'::regclass);


--
-- Name: sinh_viens id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sinh_viens ALTER COLUMN id SET DEFAULT nextval('public.sinh_viens_id_seq'::regclass);


--
-- Name: student_grades id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.student_grades ALTER COLUMN id SET DEFAULT nextval('public.student_grades_id_seq'::regclass);


--
-- Name: thoi_khoa_bieus id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thoi_khoa_bieus ALTER COLUMN id SET DEFAULT nextval('public.thoi_khoa_bieus_id_seq'::regclass);


--
-- Name: ton_giaos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ton_giaos ALTER COLUMN id SET DEFAULT nextval('public.ton_giaos_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.cache (key, value, expiration) FROM stdin;
\.


--
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.cache_locks (key, owner, expiration) FROM stdin;
\.


--
-- Data for Name: can_bos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.can_bos (id, ten_giang_vien, ngay_sinh, que_quan, don_vi_id, dia_chi, so_dien_thoai, chuc_vu, chuc_danh, email, gioi_tinh, ton_giao, dan_toc, created_at, updated_at, user_id) FROM stdin;
36	Bùi Thị Ngọc Oanh	\N	\N	2	\N	0365948646	\N	\N	oanhbtn@ntu.edu.vn	\N	\N	\N	2026-05-17 16:11:53	2026-05-17 16:11:53	2026029
5	Phạm Thị Thu Thúy	\N	\N	1	\N	0901905679	\N	\N	thuyptt@ntu.edu.vn	\N	\N	\N	2026-05-17 15:08:49	2026-05-17 16:02:51	2026001
6	Bùi Chí Thành	\N	\N	1	\N	0989639211	\N	\N	thanhbc@ntu.edu.vn	\N	\N	\N	2026-05-17 15:09:10	2026-05-17 16:03:49	2026002
7	Nguyễn Đình Hưng	\N	\N	1	\N	0456498456	\N	\N	hungnd@ntu.edu.vn	\N	\N	\N	2026-05-17 15:09:35	2026-05-17 16:04:02	2026003
9	Phạm Văn Nam	\N	\N	1	\N	0521564564	\N	\N	nampv@ntu.edu.vn	\N	\N	\N	2026-05-17 15:10:35	2026-05-17 16:04:10	2026004
10	Huỳnh Tuấn Anh	\N	\N	1	\N	0548654896	\N	\N	anhht@ntu.edu.vn	\N	\N	\N	2026-05-17 15:10:58	2026-05-17 16:04:20	2026005
13	Phạm Thị Kim Ngoan	\N	\N	1	\N	0478979446	\N	\N	ngoanptk@ntu.edu.vn	\N	\N	\N	2026-05-17 15:13:08	2026-05-17 16:04:31	2026006
12	Lê Thị Bích Hằng	\N	\N	1	\N	0954564564	\N	\N	hangltb@ntu.edu.vn	\N	\N	\N	2026-05-17 15:12:40	2026-05-17 16:04:39	2026007
15	Bùi Thị Hồng Minh	\N	\N	1	\N	0456456456	\N	\N	minhbth@ntu.edu.vn	\N	\N	\N	2026-05-17 15:31:15	2026-05-17 16:04:54	2026008
16	Nguyễn Thủy Đoan Trang	\N	\N	1	\N	0545648946	\N	\N	trangntd@ntu.edu.vn	\N	\N	\N	2026-05-17 15:31:50	2026-05-17 16:05:05	2026009
17	Nguyễn Thị Hương Lý	\N	\N	1	\N	0489789798	\N	\N	lynth@ntu.edu.vn	\N	\N	\N	2026-05-17 15:32:15	2026-05-17 16:05:14	2026010
18	Mai Cường Thọ	\N	\N	1	\N	0545864987	\N	\N	thomc@ntu.edu.vn	\N	\N	\N	2026-05-17 15:32:57	2026-05-17 16:05:26	2026011
19	Nguyễn Mạnh Cương	\N	\N	1	\N	0489979749	\N	\N	cuongnm@ntu.edu.vn	\N	\N	\N	2026-05-17 15:33:33	2026-05-17 16:05:35	2026012
20	Nguyễn Đình Hoàng Sơn	\N	\N	1	\N	0265984598	\N	\N	sonndh@ntu.edu.vn	\N	\N	\N	2026-05-17 15:34:00	2026-05-17 16:05:44	2026013
21	Hà Thị Thanh Ngà	\N	\N	1	\N	0478798484	\N	\N	ngahtt@ntu.edu.vn	\N	\N	\N	2026-05-17 15:34:40	2026-05-17 16:06:01	2026014
22	Trần Minh Văn	\N	\N	1	\N	0498798798	\N	\N	vantm@ntu.edu.vn	\N	\N	\N	2026-05-17 15:35:24	2026-05-17 16:06:11	2026015
23	Đoàn Vũ Thịnh	\N	\N	1	\N	0945646498	\N	\N	thinhdv@ntu.edu.vn	\N	\N	\N	2026-05-17 15:36:05	2026-05-17 16:06:24	2026016
24	Nguyễn Hải Triều	\N	\N	1	\N	0834586465	\N	\N	trieunh@ntu.edu.vn	\N	\N	\N	2026-05-17 15:36:47	2026-05-17 16:06:35	2026017
25	Nguyễn Huỳnh Huy	\N	\N	1	\N	0732556265	\N	\N	huynh@ntu.edu.vn	\N	\N	\N	2026-05-17 15:37:06	2026-05-17 16:06:47	2026018
26	Nguyễn Đình Cường	\N	\N	1	\N	0154684626	\N	\N	cuongnd@ntu.edu.vn	\N	\N	\N	2026-05-17 15:37:27	2026-05-17 16:06:58	2026019
27	Nguyễn Thanh Quỳnh Châu	\N	\N	1	\N	0741321156	\N	\N	chauntq@ntu.edu.vn	\N	\N	\N	2026-05-17 15:38:10	2026-05-17 16:07:09	2026020
28	Cấn Thị Phượng	\N	\N	1	\N	0145645626	\N	\N	phuongct@ntu.edu.vn	\N	\N	\N	2026-05-17 15:39:04	2026-05-17 16:07:19	2026021
29	Đinh Hồng Lưỡng	\N	\N	1	\N	0365456469	\N	\N	luongdh@ntu.edu.vn	\N	\N	\N	2026-05-17 15:39:32	2026-05-17 16:07:27	2026022
30	Nguyễn Văn Rạng	\N	\N	1	\N	0546546148	\N	\N	rangnv@ntu.edu.vn	\N	\N	\N	2026-05-17 15:40:16	2026-05-17 16:07:38	2026023
31	Ngô Nguyễn Tường Nghi	\N	\N	1	\N	0349876165	\N	\N	nghinnt@ntu.edu.vn	\N	\N	\N	2026-05-17 15:40:47	2026-05-17 16:07:46	2026024
32	Lê Thị Chi Mai	\N	\N	1	\N	0787461222	\N	\N	mailtc@ntu.edu.vn	\N	\N	\N	2026-05-17 15:42:20	2026-05-17 16:07:56	2026025
33	Võ Nguyễn Hồng Lam	\N	\N	2	\N	0915345646	\N	\N	lamnvh@ntu.edu.vn	\N	\N	\N	2026-05-17 16:09:30	2026-05-17 16:09:30	2026026
34	Lê Hoàng Duy Thuần	\N	\N	2	\N	0945646516	\N	\N	thuanlhd@ntu.edu.vn	\N	\N	\N	2026-05-17 16:10:38	2026-05-17 16:10:38	2026027
35	Trần Thị Minh Khánh	\N	\N	2	\N	0598856226	\N	\N	khanhttm@ntu.edu.vn	\N	\N	\N	2026-05-17 16:11:12	2026-05-17 16:11:12	2026028
37	Ngô Quỳnh Hoa	\N	\N	2	\N	0915456486	\N	\N	hoanq@ntu.edu.vn	\N	\N	\N	2026-05-17 16:33:11	2026-05-17 16:33:11	2026030
38	Bùi Vân Anh	\N	\N	2	\N	0915151531	\N	\N	anhbv@ntu.edu.vn	\N	\N	\N	2026-05-17 16:34:11	2026-05-17 16:34:11	2026031
39	Võ Hoàng Như Nhu	\N	\N	2	\N	0985446165	\N	\N	nhuvhn@ntu.edu.vn	\N	\N	\N	2026-05-17 16:34:46	2026-05-17 16:34:46	2026032
40	Đặng Hoàng Thi	\N	\N	2	\N	0987454615	\N	\N	thidh@ntu.edu.vn	\N	\N	\N	2026-05-17 16:35:14	2026-05-17 16:35:14	2026033
41	Đỗ Vũ Hoàng Tâm	\N	\N	2	\N	0752265188	\N	\N	tamdvh@ntu.edu.vn	\N	\N	\N	2026-05-17 16:35:39	2026-05-17 16:35:39	2026034
42	Hoàng Công Bình	\N	\N	2	\N	0659894151	\N	\N	binhhc@ntu.edu.vn	\N	\N	\N	2026-05-17 16:36:14	2026-05-17 16:36:14	2026035
43	Nguyễn Trọng Lý	\N	\N	2	\N	0487116656	\N	\N	lynt@ntu.edu.vn	\N	\N	\N	2026-05-17 16:36:43	2026-05-17 16:36:43	2026036
44	Trần Trọng Đạo	\N	\N	4	\N	0689826829	\N	\N	daott@ntu.edu.vn	\N	\N	\N	2026-05-17 16:37:13	2026-05-17 16:37:13	2026037
45	Nguyễn Hữu Tâm	\N	\N	4	\N	0981548465	\N	\N	tamnh@ntu.edu.vn	\N	\N	\N	2026-05-17 16:37:48	2026-05-17 16:37:48	2026038
46	Đỗ Văn Đạo	\N	\N	4	\N	0984115684	\N	\N	daodv@ntu.edu.vn	\N	\N	\N	2026-05-17 16:38:17	2026-05-17 16:38:17	2026039
47	Trần Thị Tân	\N	\N	4	\N	0984635497	\N	\N	tantt@ntu.edu.vn	\N	\N	\N	2026-05-17 16:38:44	2026-05-17 16:38:44	2026040
48	Nguyễn Văn Hạnh	\N	\N	4	\N	0944875416	\N	\N	hanhnv@ntu.edu.vn	\N	\N	\N	2026-05-17 16:39:14	2026-05-17 16:39:14	2026041
49	Trương Thị Xuân	\N	\N	4	\N	0865148641	\N	\N	xuantt@ntu.edu.vn	\N	\N	\N	2026-05-17 16:39:43	2026-05-17 16:39:43	2026042
50	Lưu Mai Hoa	\N	\N	4	\N	0944448741	\N	\N	hoalm@ntu.edu.vn	\N	\N	\N	2026-05-17 16:40:15	2026-05-17 16:40:15	2026043
51	Trịnh Công Tráng	\N	\N	4	\N	0595985544	\N	\N	trangtc@ntu.edu.vn	\N	\N	\N	2026-05-17 16:40:55	2026-05-17 16:40:55	2026044
52	Ngô Văn An	\N	\N	4	\N	0874654871	\N	\N	annv@ntu.edu.vn	\N	\N	\N	2026-05-17 16:41:14	2026-05-17 16:41:14	2026045
53	Vũ Thị Bích Hạnh	\N	\N	4	\N	0824445615	\N	\N	hanhvtb@ntu.edu.vn	\N	\N	\N	2026-05-17 16:41:44	2026-05-17 16:41:44	2026046
54	Phạm Thị Châu Hồng	\N	\N	4	\N	0545764644	\N	\N	hongptc@ntu.edu.vn	\N	\N	\N	2026-05-17 16:42:27	2026-05-17 16:42:27	2026047
55	Lê Thị Thanh Ngà	\N	\N	4	\N	0845646516	\N	\N	ngaltt@ntu.edu.vn	\N	\N	\N	2026-05-17 16:44:57	2026-05-17 16:44:57	2026048
56	Đinh Thị Sen	\N	\N	4	\N	0754484419	\N	\N	sendt@ntu.edu.vn	\N	\N	\N	2026-05-17 16:45:17	2026-05-17 16:45:17	2026049
57	Trần Thị Việt Hoài	\N	\N	4	\N	0844128554	\N	\N	hoaittv@ntu.edu.vn	\N	\N	\N	2026-05-17 16:45:49	2026-05-17 16:45:49	2026050
58	Huỳnh Phương Duyên	\N	\N	4	\N	0889957841	\N	\N	duyenhp@ntu.edu.vn	\N	\N	\N	2026-05-17 16:46:31	2026-05-17 16:46:31	2026051
59	Nguyễn Thị Thanh Nga	\N	\N	4	\N	0465659823	\N	\N	ngantt@ntu.edu.vn	\N	\N	\N	2026-05-17 16:46:57	2026-05-17 16:46:57	2026052
60	Nguyễn Thị Lan	\N	\N	4	\N	0865444167	\N	\N	lannt@ntu.edu.vn	\N	\N	\N	2026-05-17 16:48:23	2026-05-17 16:48:23	2026053
61	Nguyễn Huyền Cát Anh	\N	\N	4	\N	0565985187	\N	\N	anhnhc@ntu.edu.vn	\N	\N	\N	2026-05-17 16:48:52	2026-05-17 16:48:52	2026054
62	Nguyễn Thị Lan Anh	\N	\N	4	\N	0578411216	\N	\N	anhntl@ntu.edu.vn	\N	\N	\N	2026-05-17 16:49:32	2026-05-17 16:49:32	2026055
63	Lê Việt Phương	\N	\N	4	\N	0889715426	\N	\N	phuonglv@ntu.edu.vn	\N	\N	\N	2026-05-17 16:49:54	2026-05-17 16:49:54	2026056
64	Lê Thị Ngọc Mai	\N	\N	4	\N	0484595874	\N	\N	mailtn@ntu.edu.vn	\N	\N	\N	2026-05-17 16:50:35	2026-05-17 16:50:35	2026057
65	Nguyễn Anh Tú	\N	\N	8	\N	0565656266	\N	\N	tuna@ntu.edu.vn	\N	\N	\N	2026-05-17 16:53:05	2026-05-17 16:53:05	2026058
66	Nguyễn Hồ Phong	\N	\N	8	\N	0446846548	\N	\N	phongnh@ntu.edu.vn	\N	\N	\N	2026-05-17 16:53:39	2026-05-17 16:53:39	2026059
67	Hồ Thanh Nhã	\N	\N	8	\N	0858564658	\N	\N	nhaht@ntu.edu.vn	\N	\N	\N	2026-05-17 16:56:01	2026-05-17 16:56:01	2026060
68	Nguyễn Đình Đô	\N	\N	8	\N	0848461415	\N	\N	dond@ntu.edu.vn	\N	\N	\N	2026-05-17 16:56:28	2026-05-17 16:56:28	2026061
69	Giang Thị Thu Trang	\N	\N	8	\N	0445615648	\N	\N	tranggtt@ntu.edu.vn	\N	\N	\N	2026-05-17 16:56:52	2026-05-17 16:56:52	2026062
70	Mai Thị Nụ	\N	\N	8	\N	0456465186	\N	\N	numt@ntu.edu.vn	\N	\N	\N	2026-05-17 16:57:09	2026-05-17 16:57:09	2026063
71	Trương Hoài Trung	\N	\N	8	\N	0514975210	\N	\N	trungth@ntu.edu.vn	\N	\N	\N	2026-05-17 16:57:35	2026-05-17 16:57:35	2026064
72	Nguyễn Cảnh Hùng	\N	\N	6	\N	0484641745	\N	\N	hungnc@ntu.edu.vn	\N	\N	\N	2026-05-17 16:58:39	2026-05-17 16:58:39	2026065
73	Nguyễn Thị Hà	\N	\N	6	\N	0784564885	\N	\N	hant@ntu.edu.vn	\N	\N	\N	2026-05-17 16:59:02	2026-05-17 16:59:02	2026066
74	Nguyễn Quang Tuấn	\N	\N	6	\N	0565629561	\N	\N	tuannq@ntu.edu.vn	\N	\N	\N	2026-05-17 16:59:27	2026-05-17 16:59:27	2026067
75	Nguyễn Thị Thùy Dung	\N	\N	6	\N	0565295252	\N	\N	dungntt@ntu.edu.vn	\N	\N	\N	2026-05-17 16:59:54	2026-05-17 16:59:54	2026068
76	Thái Bảo Khánh	\N	\N	6	\N	0458654548	\N	\N	khanhtb@ntu.edu.vn	\N	\N	\N	2026-05-17 17:00:19	2026-05-17 17:00:19	2026069
77	Mai Thị Phương	\N	\N	6	\N	0487484110	\N	\N	phuongmt@ntu.edu.vn	\N	\N	\N	2026-05-17 17:00:38	2026-05-17 17:00:38	2026070
78	Trần Quốc Vương	\N	\N	6	\N	0874154841	\N	\N	vuongtq@ntu.edu.vn	\N	\N	\N	2026-05-17 17:01:08	2026-05-17 17:01:08	2026071
79	Nguyễn Thị Minh Ngọc	\N	\N	6	\N	0441564846	\N	\N	ngocntm@ntu.edu.vn	\N	\N	\N	2026-05-17 17:01:48	2026-05-17 17:01:48	2026072
80	Lê Thị Thùy Trang	\N	\N	6	\N	0544168521	\N	\N	trangltt@ntu.edu.vn	\N	\N	\N	2026-05-17 17:02:50	2026-05-17 17:02:50	2026073
81	Huỳnh Thị Thúy Lan	\N	\N	6	\N	0711684126	\N	\N	lanhtt@ntu.edu.vn	\N	\N	\N	2026-05-17 17:03:12	2026-05-17 17:03:12	2026074
82	Phan Văn Cường	\N	\N	6	\N	0878945152	\N	\N	cuongpv@ntu.edu.vn	\N	\N	\N	2026-05-17 17:04:03	2026-05-17 17:04:03	2026075
83	Phan Nhật Nguyên	\N	\N	6	\N	0486545614	\N	\N	nguyenpn@ntu.edu.vn	\N	\N	\N	2026-05-17 17:04:26	2026-05-17 17:04:26	2026076
84	Phan Nguyễn Đức Dược	\N	\N	6	\N	0745544543	\N	\N	duocpnd@ntu.edu.vn	\N	\N	\N	2026-05-17 17:04:49	2026-05-17 17:04:49	2026077
85	Nguyễn Thị Hương	\N	\N	6	\N	0448789722	\N	\N	huongnt@ntu.edu.vn	\N	\N	\N	2026-05-17 17:12:10	2026-05-17 17:12:10	2026078
87	Đặng Kiều Diệp	\N	\N	2	\N	0945645641	\N	\N	diepdk@ntu.edu.vn	\N	\N	\N	2026-05-17 22:20:46	2026-05-17 22:20:46	2026080
88	Hồ Yến Nhi	\N	\N	2	\N	0515186484	\N	\N	nhihy@ntu.edu.vn	\N	\N	\N	2026-05-17 22:21:04	2026-05-17 22:21:04	2026081
89	Nguyễn Hoàng Hồ	\N	\N	2	\N	0912561264	\N	\N	honh@ntu.edu.vn	\N	\N	\N	2026-05-17 22:21:36	2026-05-17 22:21:36	2026082
90	Nguyễn Thị Nhật Thảo	\N	\N	2	\N	0458971654	\N	\N	thaontn@ntu.edu.vn	\N	\N	\N	2026-05-17 22:23:15	2026-05-17 22:23:15	2026083
91	Phạm Thị Kim Uyên	\N	\N	2	\N	0787465126	\N	\N	uyenptk@ntu.edu.vn	\N	\N	\N	2026-05-17 22:23:37	2026-05-17 22:23:37	2026084
92	Phạm Thị Hải Trang	\N	\N	2	\N	0489744626	\N	\N	trangpth@ntu.edu.vn	\N	\N	\N	2026-05-17 22:24:12	2026-05-17 22:24:12	2026085
93	Nguyễn Phan Quỳnh Thư	\N	\N	2	\N	0564542654	\N	\N	thunpq@ntu.edu.vn	\N	\N	\N	2026-05-17 22:24:49	2026-05-17 22:24:49	2026086
94	Phạm Thị Hoa	\N	\N	2	\N	0489795652	\N	\N	hoapt@ntu.edu.vn	\N	\N	\N	2026-05-17 22:25:26	2026-05-17 22:25:26	2026087
95	Nguyễn Thị Thiên Lý	\N	\N	2	\N	0915615616	\N	\N	lyntt@ntu.edu.vn	\N	\N	\N	2026-05-17 22:25:55	2026-05-17 22:25:55	2026088
99	Nguyễn Thành Cường	\N	\N	7	\N	0945456121	\N	\N	cuongnt@ntu.edu.vn	\N	\N	\N	2026-05-22 18:15:39	2026-05-22 18:15:39	2026089
100	Lê Kim Long	\N	\N	7	\N	0548641747	\N	\N	longlk@ntu.edu.vn	\N	\N	\N	2026-05-22 18:16:04	2026-05-22 18:16:04	2026090
101	Hoàng Gia Trí Hải	\N	\N	7	\N	0595646495	\N	\N	haihgt@ntu.edu.vn	\N	\N	\N	2026-05-22 18:16:30	2026-05-22 18:16:30	2026091
102	Nguyễn Thị Hải Anh	\N	\N	7	\N	0948441561	\N	\N	anhnth@ntu.edu.vn	\N	\N	\N	2026-05-22 18:17:31	2026-05-22 18:17:31	2026092
103	Quách Thị Khánh Ngọc	\N	\N	7	\N	0854651654	\N	\N	ngocqtk@ntu.edu.vn	\N	\N	\N	2026-05-22 18:18:02	2026-05-22 18:18:02	2026093
104	Nguyễn Văn Bảy	\N	\N	7	\N	0984154561	\N	\N	baynv@ntu.edu.vn	\N	\N	\N	2026-05-22 18:18:41	2026-05-22 18:18:41	2026094
105	Phan Thị Lệ Thúy	\N	\N	7	\N	0984544642	\N	\N	thuyptl@ntu.edu.vn	\N	\N	\N	2026-05-22 18:19:20	2026-05-22 18:19:20	2026095
106	Huỳnh Thị Như Thảo	\N	\N	7	\N	0945611165	\N	\N	thaohtn@ntu.edu.vn	\N	\N	\N	2026-05-22 18:19:55	2026-05-22 18:19:55	2026096
107	Võ Văn Cần	\N	\N	7	\N	0921468446	\N	\N	canvv@ntu.edu.vn	\N	\N	\N	2026-05-22 18:20:35	2026-05-22 18:20:35	2026097
109	Nguyễn Thị Trâm Anh	\N	\N	7	\N	0915456415	\N	\N	anhntt@ntu.edu.vn	\N	\N	\N	2026-05-22 18:22:08	2026-05-22 18:22:08	2026099
108	Đào Hoàng Lan Anh	\N	\N	7	\N	0984464115	\N	\N	anhdhl@ntu.edu.vn	\N	\N	\N	2026-05-22 18:21:32	2026-05-22 18:22:18	2026098
110	Nguyễn Thị Mỹ Thanh	\N	\N	7	\N	0914564151	\N	\N	thanhntm@ntu.edu.vn	\N	\N	\N	2026-05-22 18:23:07	2026-05-22 18:23:07	2026100
111	Lê Chí Công	\N	\N	3	\N	0981151515	\N	\N	conglc@ntu.edu.vn	\N	\N	\N	2026-05-22 18:23:38	2026-05-22 18:23:38	2026101
112	Ninh Thị Kim Anh	\N	\N	3	\N	0544511654	\N	\N	anhntk@ntu.edu.vn	\N	\N	\N	2026-05-22 18:23:56	2026-05-22 18:23:56	2026102
113	Lê Trần Phúc	\N	\N	3	\N	0912516515	\N	\N	phuclt@ntu.edu.vn	\N	\N	\N	2026-05-22 18:24:57	2026-05-22 18:24:57	2026103
114	Nguyễn Thanh Quảng	\N	\N	3	\N	0945165465	\N	\N	quangnt@ntu.edu.vn	\N	\N	\N	2026-05-22 18:25:24	2026-05-22 18:25:24	2026104
115	Nguyễn Thị Huyền Thương	\N	\N	3	\N	0695363562	\N	\N	thuongnth@ntu.edu.vn	\N	\N	\N	2026-05-22 18:26:03	2026-05-22 18:26:03	2026105
116	Huỳnh Văn Vũ	\N	\N	6	\N	0945648461	\N	\N	vuhv@ntu.edu.vn	\N	\N	\N	2026-05-22 18:27:11	2026-05-22 18:27:11	2026106
117	Trần Hưng Trà	\N	\N	6	\N	0981489444	\N	\N	trath@ntu.edu.vn	\N	\N	\N	2026-05-22 18:27:58	2026-05-22 18:27:58	2026107
118	Nguyễn Thắng Xiêm	\N	\N	6	\N	0945484141	\N	\N	xiemnt@ntu.edu.vn	\N	\N	\N	2026-05-22 18:28:24	2026-05-22 18:28:24	2026108
119	Nguyễn Thanh Tuấn	\N	\N	6	\N	0912548465	\N	\N	tuannt@ntu.edu.vn	\N	\N	\N	2026-05-22 18:28:49	2026-05-22 18:28:49	2026109
120	Hồ Đức Tuấn	\N	\N	6	\N	0985454864	\N	\N	tuanhd@ntu.edu.vn	\N	\N	\N	2026-05-22 18:29:10	2026-05-22 18:29:10	2026110
121	Trần Công Minh	\N	\N	6	\N	0944148646	\N	\N	minhtc@ntu.edu.vn	\N	\N	\N	2026-05-22 18:30:12	2026-05-22 18:30:12	2026111
122	Huỳnh Văn Nhu	\N	\N	6	\N	0987846548	\N	\N	nhuhv@ntu.edu.vn	\N	\N	\N	2026-05-22 18:31:18	2026-05-22 18:31:18	2026112
124	Can bo 2025001	\N	\N	\N	\N	\N	\N	\N	2025001@ntu.edu.vn	\N	\N	\N	2026-05-28 10:15:09	2026-05-28 10:15:09	2025001
\.


--
-- Data for Name: cau_hinh_tuan_hocs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.cau_hinh_tuan_hocs (id, hoc_ky_id, tuan_1_bat_dau, so_tuan_mac_dinh, created_at, updated_at, tuan_nghis) FROM stdin;
2	6	2025-06-16	12	2026-05-18 12:37:48	2026-05-18 12:37:48	[]
1	7	2025-09-08	19	2026-05-16 16:46:32	2026-05-22 20:33:19	[8,9,17,18,19]
3	8	2026-01-19	21	2026-05-26 12:04:37	2026-05-26 12:04:37	[]
\.


--
-- Data for Name: chuong_trinh_dao_taos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.chuong_trinh_dao_taos (id, ma_ctdt, ten_ctdt, nganh_dao_tao_id, chuyen_nganh_id, khoa_tuyen_sinh_id, tong_tin_chi_yeu_cau, mo_ta, created_at, updated_at) FROM stdin;
1	CNTT	Chương trình đào tạo Công nghệ thông tin	1	\N	1	144	Chương trình đào tạo ngành Công nghệ thông tin.	2026-06-01 15:26:44	2026-06-01 15:26:44
2	HTTTQL	Chương trình đào tạo Hệ thống thông tin quản lý	44	\N	1	138	Chương trình đào tạo ngành Hệ thống thông tin quản lý.	2026-06-01 15:26:48	2026-06-01 15:26:48
\.


--
-- Data for Name: chuyen_nganhs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.chuyen_nganhs (id, nganh_dao_tao_id, ma_chuyen_nganh, ten_chuyen_nganh, mo_ta, created_at, updated_at) FROM stdin;
1	1	CNPM	Công nghệ phần mềm	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
2	1	HTTT	Hệ thống thông tin	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
3	1	TTMMT	Truyền thông và Mạng máy tính	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
\.


--
-- Data for Name: chuyen_viens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.chuyen_viens (id, ten_chuyen_vien, email, chuc_vu, que_quan, ngay_sinh, so_dien_thoai, gioi_tinh, don_vi_id, ton_giao, dan_toc, created_at, updated_at, user_id) FROM stdin;
2	Đỗ Văn Cao	caodv@ntu.edu.vn	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-19 09:35:56	2026-05-19 09:35:56	dvcao
4	Chuyen vien ntthuong	ntthuong@ntu.edu.vn	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-28 10:15:09	2026-05-28 10:15:09	ntthuong
\.


--
-- Data for Name: dan_tocs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.dan_tocs (id, ten_dan_toc, thu_tu, created_at, updated_at) FROM stdin;
1	Kinh	1	2026-05-04 11:07:20	2026-05-04 11:07:20
2	Tày	2	2026-05-04 11:07:20	2026-05-04 11:07:20
3	Thái	3	2026-05-04 11:07:20	2026-05-04 11:07:20
4	Mường	4	2026-05-04 11:07:20	2026-05-04 11:07:20
5	Hoa	5	2026-05-04 11:07:20	2026-05-04 11:07:20
6	Khơ-me	6	2026-05-04 11:07:20	2026-05-04 11:07:20
7	Nùng	7	2026-05-04 11:07:20	2026-05-04 11:07:20
8	HMông	8	2026-05-04 11:07:20	2026-05-04 11:07:20
9	Dao	9	2026-05-04 11:07:20	2026-05-04 11:07:20
10	Gia-rai	10	2026-05-04 11:07:20	2026-05-04 11:07:20
11	Ê-đê	11	2026-05-04 11:07:20	2026-05-04 11:07:20
12	Ba-na	12	2026-05-04 11:07:20	2026-05-04 11:07:20
13	Sán Chay	13	2026-05-04 11:07:20	2026-05-04 11:07:20
14	Chăm	14	2026-05-04 11:07:20	2026-05-04 11:07:20
15	Xơ-đăng	15	2026-05-04 11:07:20	2026-05-04 11:07:20
16	Sán Dìu	16	2026-05-04 11:07:20	2026-05-04 11:07:20
17	Hrê	17	2026-05-04 11:07:20	2026-05-04 11:07:20
18	Cơ-ho	18	2026-05-04 11:07:20	2026-05-04 11:07:20
19	Ra-glai	19	2026-05-04 11:07:20	2026-05-04 11:07:20
20	Mnông	20	2026-05-04 11:07:20	2026-05-04 11:07:20
21	Thổ	21	2026-05-04 11:07:20	2026-05-04 11:07:20
22	Xtiêng	22	2026-05-04 11:07:20	2026-05-04 11:07:20
23	Khơmú	23	2026-05-04 11:07:20	2026-05-04 11:07:20
24	Bru-Vân Kiều	24	2026-05-04 11:07:20	2026-05-04 11:07:20
25	Giáy	25	2026-05-04 11:07:20	2026-05-04 11:07:20
26	Cơ-tu	26	2026-05-04 11:07:20	2026-05-04 11:07:20
27	Gié-Triêng	27	2026-05-04 11:07:20	2026-05-04 11:07:20
28	Ta-ôi	28	2026-05-04 11:07:20	2026-05-04 11:07:20
29	Mạ	29	2026-05-04 11:07:20	2026-05-04 11:07:20
30	Co	30	2026-05-04 11:07:20	2026-05-04 11:07:20
31	Chơ-ro	31	2026-05-04 11:07:20	2026-05-04 11:07:20
32	Hà Nhì	32	2026-05-04 11:07:20	2026-05-04 11:07:20
33	Xinh-mun	33	2026-05-04 11:07:20	2026-05-04 11:07:20
34	Chu-ru	34	2026-05-04 11:07:20	2026-05-04 11:07:20
35	Lào	35	2026-05-04 11:07:20	2026-05-04 11:07:20
36	La-chí	36	2026-05-04 11:07:20	2026-05-04 11:07:20
37	Phù Lá	37	2026-05-04 11:07:20	2026-05-04 11:07:20
38	La Hủ	38	2026-05-04 11:07:20	2026-05-04 11:07:20
39	Kháng	39	2026-05-04 11:07:20	2026-05-04 11:07:20
40	Lự	40	2026-05-04 11:07:20	2026-05-04 11:07:20
41	Pà Thẻn	41	2026-05-04 11:07:20	2026-05-04 11:07:20
42	LôLô	42	2026-05-04 11:07:20	2026-05-04 11:07:20
43	Chứt	43	2026-05-04 11:07:20	2026-05-04 11:07:20
44	Mảng	44	2026-05-04 11:07:20	2026-05-04 11:07:20
45	Cờ lao	45	2026-05-04 11:07:20	2026-05-04 11:07:20
46	Bố Y	46	2026-05-04 11:07:20	2026-05-04 11:07:20
47	La Ha	47	2026-05-04 11:07:20	2026-05-04 11:07:20
48	Cống	48	2026-05-04 11:07:20	2026-05-04 11:07:20
49	Ngái	49	2026-05-04 11:07:20	2026-05-04 11:07:20
50	Si La	50	2026-05-04 11:07:20	2026-05-04 11:07:20
51	Pu Péo	51	2026-05-04 11:07:20	2026-05-04 11:07:20
52	Brâu	52	2026-05-04 11:07:20	2026-05-04 11:07:20
53	Rơ-măm	53	2026-05-04 11:07:20	2026-05-04 11:07:20
54	Ơ-đu	54	2026-05-04 11:07:20	2026-05-04 11:07:20
\.


--
-- Data for Name: dang_ky_hoc_phans; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.dang_ky_hoc_phans (id, sinh_vien_id, hoc_ky_id, lop_hoc_phan_dang_ky_id, lop_hoc_phan_id, ma_hoc_phan, status, registered_at, created_at, updated_at) FROM stdin;
76	43	7	59	12	SOT355	registered	2026-05-23 17:50:38	2026-05-23 17:50:38	2026-05-23 17:50:38
54	41	7	59	12	SOT355	registered	2026-05-22 06:33:48	2026-05-22 06:17:26	2026-05-22 06:33:48
51	41	7	46	7	INS360	registered	2026-05-22 06:34:14	2026-05-22 06:17:18	2026-05-22 06:34:14
55	41	7	67	34	POL308	registered	2026-05-22 06:46:56	2026-05-22 06:46:56	2026-05-22 06:46:56
56	41	7	72	38	FLS315	registered	2026-05-22 06:47:19	2026-05-22 06:47:19	2026-05-22 06:47:19
58	44	7	48	13	NEC329	registered	2026-05-23 17:47:11	2026-05-23 17:47:11	2026-05-23 17:47:11
59	44	7	43	20	POL333	registered	2026-05-23 17:47:27	2026-05-23 17:47:27	2026-05-23 17:47:27
61	44	7	52	23	INS335	registered	2026-05-23 17:47:34	2026-05-23 17:47:34	2026-05-23 17:47:34
62	44	7	53	24	INS365	registered	2026-05-23 17:47:41	2026-05-23 17:47:41	2026-05-23 17:47:41
57	44	7	46	7	INS360	registered	2026-05-23 17:48:05	2026-05-23 17:47:00	2026-05-23 17:48:05
50	41	7	48	13	NEC329	registered	2026-05-23 17:48:24	2026-05-22 06:17:17	2026-05-23 17:48:24
63	41	7	13	18	POL333	registered	2026-05-23 17:48:29	2026-05-23 17:48:29	2026-05-23 17:48:29
64	43	7	72	38	FLS315	registered	2026-05-23 17:48:48	2026-05-23 17:48:48	2026-05-23 17:48:48
65	43	7	46	7	INS360	registered	2026-05-23 17:48:52	2026-05-23 17:48:52	2026-05-23 17:48:52
66	43	7	52	23	INS335	registered	2026-05-23 17:48:55	2026-05-23 17:48:55	2026-05-23 17:48:55
67	43	7	53	24	INS365	registered	2026-05-23 17:48:59	2026-05-23 17:48:59	2026-05-23 17:48:59
68	43	7	43	20	POL333	registered	2026-05-23 17:49:20	2026-05-23 17:49:20	2026-05-23 17:49:20
70	43	7	48	13	NEC329	registered	2026-05-23 17:49:29	2026-05-23 17:49:29	2026-05-23 17:49:29
71	42	7	72	38	FLS315	registered	2026-05-23 17:49:47	2026-05-23 17:49:47	2026-05-23 17:49:47
72	42	7	46	7	INS360	registered	2026-05-23 17:49:52	2026-05-23 17:49:52	2026-05-23 17:49:52
73	42	7	48	13	NEC329	registered	2026-05-23 17:49:55	2026-05-23 17:49:55	2026-05-23 17:49:55
75	42	7	79	45	SOT366	registered	2026-05-23 17:50:03	2026-05-23 17:50:03	2026-05-23 17:50:03
74	42	7	59	12	SOT355	registered	2026-05-23 17:50:21	2026-05-23 17:49:59	2026-05-23 17:50:21
77	52	7	52	23	INS335	registered	2026-05-23 17:51:09	2026-05-23 17:51:09	2026-05-23 17:51:09
78	52	7	46	7	INS360	registered	2026-05-23 17:51:15	2026-05-23 17:51:15	2026-05-23 17:51:15
79	52	7	48	13	NEC329	registered	2026-05-23 17:51:19	2026-05-23 17:51:19	2026-05-23 17:51:19
80	52	7	80	46	SOT332	registered	2026-05-23 17:51:23	2026-05-23 17:51:23	2026-05-23 17:51:23
81	52	7	59	12	SOT355	registered	2026-05-23 17:51:26	2026-05-23 17:51:26	2026-05-23 17:51:26
60	44	7	59	12	SOT355	registered	2026-05-23 17:51:42	2026-05-23 17:47:31	2026-05-23 17:51:42
84	46	7	76	42	INS330	registered	2026-05-23 17:52:07	2026-05-23 17:52:07	2026-05-23 17:52:07
82	46	7	58	29	FLS314	registered	2026-05-23 17:52:21	2026-05-23 17:51:56	2026-05-23 17:52:21
83	46	7	86	52	INS326	registered	2026-05-23 17:52:27	2026-05-23 17:52:04	2026-05-23 17:52:27
85	46	7	46	7	INS360	registered	2026-05-23 17:52:34	2026-05-23 17:52:34	2026-05-23 17:52:34
86	46	7	88	54	MAT327	registered	2026-05-23 17:52:42	2026-05-23 17:52:42	2026-05-23 17:52:42
87	46	7	67	34	POL308	registered	2026-05-23 17:52:54	2026-05-23 17:52:46	2026-05-23 17:52:54
88	46	7	83	49	SOT320	registered	2026-05-23 17:52:58	2026-05-23 17:52:58	2026-05-23 17:52:58
89	46	7	42	19	POL333	registered	2026-05-23 17:53:08	2026-05-23 17:53:08	2026-05-23 17:53:08
90	47	7	72	38	FLS315	registered	2026-05-23 17:54:05	2026-05-23 17:54:05	2026-05-23 17:54:05
91	47	7	85	51	INS326	registered	2026-05-23 17:54:08	2026-05-23 17:54:08	2026-05-23 17:54:08
92	47	7	76	42	INS330	registered	2026-05-23 17:54:11	2026-05-23 17:54:11	2026-05-23 17:54:11
93	47	7	45	6	INS360	registered	2026-05-23 17:54:19	2026-05-23 17:54:19	2026-05-23 17:54:19
94	47	7	89	55	MAT327	registered	2026-05-23 17:54:24	2026-05-23 17:54:24	2026-05-23 17:54:24
95	47	7	43	20	POL333	registered	2026-05-23 17:54:28	2026-05-23 17:54:28	2026-05-23 17:54:28
96	47	7	83	49	SOT320	registered	2026-05-23 17:54:30	2026-05-23 17:54:30	2026-05-23 17:54:30
97	47	7	80	46	SOT332	registered	2026-05-23 17:54:33	2026-05-23 17:54:33	2026-05-23 17:54:33
98	47	7	79	45	SOT366	registered	2026-05-23 17:54:37	2026-05-23 17:54:37	2026-05-23 17:54:37
99	48	7	55	26	FLS314	registered	2026-05-23 17:55:01	2026-05-23 17:54:54	2026-05-23 17:55:01
100	48	7	46	7	INS360	registered	2026-05-23 17:55:05	2026-05-23 17:55:05	2026-05-23 17:55:05
101	48	7	53	24	INS365	registered	2026-05-23 17:55:07	2026-05-23 17:55:07	2026-05-23 17:55:07
102	48	7	67	34	POL308	registered	2026-05-23 17:55:11	2026-05-23 17:55:11	2026-05-23 17:55:11
103	48	7	43	20	POL333	registered	2026-05-23 17:55:18	2026-05-23 17:55:18	2026-05-23 17:55:18
104	48	7	83	49	SOT320	registered	2026-05-23 17:55:23	2026-05-23 17:55:23	2026-05-23 17:55:23
105	48	7	61	8	SOT355	registered	2026-05-23 17:55:29	2026-05-23 17:55:29	2026-05-23 17:55:29
106	48	7	48	13	NEC329	registered	2026-05-23 17:56:12	2026-05-23 17:56:12	2026-05-23 17:56:12
107	50	7	72	38	FLS315	registered	2026-05-23 17:57:30	2026-05-23 17:57:30	2026-05-23 17:57:30
109	50	7	46	7	INS360	registered	2026-05-23 17:58:03	2026-05-23 17:58:03	2026-05-23 17:58:03
110	50	7	84	50	INS326	registered	2026-05-23 17:58:06	2026-05-23 17:58:06	2026-05-23 17:58:06
111	50	7	87	53	MAT327	registered	2026-05-23 17:58:13	2026-05-23 17:58:13	2026-05-23 17:58:13
112	50	7	48	13	NEC329	registered	2026-05-23 17:58:16	2026-05-23 17:58:16	2026-05-23 17:58:16
113	50	7	83	49	SOT320	registered	2026-05-23 17:58:19	2026-05-23 17:58:19	2026-05-23 17:58:19
114	50	7	61	8	SOT355	registered	2026-05-23 17:58:22	2026-05-23 17:58:22	2026-05-23 17:58:22
115	50	7	56	27	FLS314	registered	2026-05-23 17:58:28	2026-05-23 17:58:28	2026-05-23 17:58:28
116	51	7	46	7	INS360	registered	2026-05-23 17:59:03	2026-05-23 17:59:03	2026-05-23 17:59:03
117	51	7	59	12	SOT355	registered	2026-05-23 17:59:11	2026-05-23 17:59:11	2026-05-23 17:59:11
118	51	7	81	47	SOT320	registered	2026-05-23 17:59:15	2026-05-23 17:59:15	2026-05-23 17:59:15
119	51	7	67	34	POL308	registered	2026-05-23 17:59:19	2026-05-23 17:59:19	2026-05-23 17:59:19
120	51	7	89	55	MAT327	registered	2026-05-23 17:59:23	2026-05-23 17:59:23	2026-05-23 17:59:23
121	51	7	53	24	INS365	registered	2026-05-23 17:59:26	2026-05-23 17:59:26	2026-05-23 17:59:26
122	51	7	56	27	FLS314	registered	2026-05-23 17:59:30	2026-05-23 17:59:30	2026-05-23 17:59:30
123	51	7	52	23	INS335	registered	2026-05-23 17:59:33	2026-05-23 17:59:33	2026-05-23 17:59:33
124	53	7	72	38	FLS315	registered	2026-05-23 18:00:31	2026-05-23 18:00:31	2026-05-23 18:00:31
125	53	7	52	23	INS335	registered	2026-05-23 18:00:34	2026-05-23 18:00:34	2026-05-23 18:00:34
126	53	7	46	7	INS360	registered	2026-05-23 18:00:36	2026-05-23 18:00:36	2026-05-23 18:00:36
127	53	7	89	55	MAT327	registered	2026-05-23 18:00:39	2026-05-23 18:00:39	2026-05-23 18:00:39
128	53	7	49	14	NEC329	registered	2026-05-23 18:00:43	2026-05-23 18:00:43	2026-05-23 18:00:43
129	53	7	43	20	POL333	registered	2026-05-23 18:00:46	2026-05-23 18:00:46	2026-05-23 18:00:46
130	53	7	59	12	SOT355	registered	2026-05-23 18:00:49	2026-05-23 18:00:49	2026-05-23 18:00:49
131	54	7	52	23	INS335	registered	2026-05-23 18:01:27	2026-05-23 18:01:27	2026-05-23 18:01:27
132	54	7	46	7	INS360	registered	2026-05-23 18:01:30	2026-05-23 18:01:30	2026-05-23 18:01:30
133	54	7	53	24	INS365	registered	2026-05-23 18:01:33	2026-05-23 18:01:33	2026-05-23 18:01:33
134	54	7	48	13	NEC329	registered	2026-05-23 18:01:37	2026-05-23 18:01:37	2026-05-23 18:01:37
135	54	7	43	20	POL333	registered	2026-05-23 18:01:39	2026-05-23 18:01:39	2026-05-23 18:01:39
136	54	7	59	12	SOT355	registered	2026-05-23 18:01:44	2026-05-23 18:01:44	2026-05-23 18:01:44
137	55	7	72	38	FLS315	registered	2026-05-23 18:02:45	2026-05-23 18:02:45	2026-05-23 18:02:45
138	55	7	46	7	INS360	registered	2026-05-23 18:02:49	2026-05-23 18:02:49	2026-05-23 18:02:49
139	55	7	52	23	INS335	registered	2026-05-23 18:02:53	2026-05-23 18:02:53	2026-05-23 18:02:53
140	55	7	53	24	INS365	registered	2026-05-23 18:03:02	2026-05-23 18:03:02	2026-05-23 18:03:02
141	55	7	89	55	MAT327	registered	2026-05-23 18:03:04	2026-05-23 18:03:04	2026-05-23 18:03:04
142	55	7	49	14	NEC329	registered	2026-05-23 18:03:10	2026-05-23 18:03:10	2026-05-23 18:03:10
143	55	7	43	20	POL333	registered	2026-05-23 18:03:13	2026-05-23 18:03:13	2026-05-23 18:03:13
144	55	7	83	49	SOT320	registered	2026-05-23 18:03:21	2026-05-23 18:03:21	2026-05-23 18:03:21
145	55	7	60	11	SOT355	registered	2026-05-23 18:03:25	2026-05-23 18:03:25	2026-05-23 18:03:25
146	41	7	52	23	INS335	registered	2026-05-24 16:26:14	2026-05-24 16:26:14	2026-05-24 16:26:14
147	44	7	72	38	FLS315	registered	2026-05-25 23:54:36	2026-05-25 23:54:36	2026-05-25 23:54:36
148	256	7	72	38	FLS315	registered	2026-05-26 00:02:02	2026-05-26 00:02:02	2026-05-26 00:02:02
149	156	7	72	38	FLS315	registered	2026-05-26 00:15:57	2026-05-26 00:15:57	2026-05-26 00:15:57
155	42	8	106	69	SOT332	registered	2026-05-29 16:03:01	2026-05-29 16:03:01	2026-05-29 16:03:01
\.


--
-- Data for Name: districts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.districts (id, province_id, name, code, created_at, updated_at) FROM stdin;
1	1	Phường Ba Đình	00004	2026-06-01 15:26:50	2026-06-01 15:26:50
2	1	Phường Ngọc Hà	00008	2026-06-01 15:26:50	2026-06-01 15:26:50
3	1	Phường Giảng Võ	00025	2026-06-01 15:26:50	2026-06-01 15:26:50
4	1	Phường Hoàn Kiếm	00070	2026-06-01 15:26:50	2026-06-01 15:26:50
5	1	Phường Cửa Nam	00082	2026-06-01 15:26:50	2026-06-01 15:26:50
6	1	Phường Phú Thượng	00091	2026-06-01 15:26:50	2026-06-01 15:26:50
7	1	Phường Hồng Hà	00097	2026-06-01 15:26:50	2026-06-01 15:26:50
8	1	Phường Tây Hồ	00103	2026-06-01 15:26:50	2026-06-01 15:26:50
9	1	Phường Bồ Đề	00118	2026-06-01 15:26:50	2026-06-01 15:26:50
10	1	Phường Việt Hưng	00127	2026-06-01 15:26:50	2026-06-01 15:26:50
11	1	Phường Phúc Lợi	00136	2026-06-01 15:26:50	2026-06-01 15:26:50
12	1	Phường Long Biên	00145	2026-06-01 15:26:50	2026-06-01 15:26:50
13	1	Phường Nghĩa Đô	00160	2026-06-01 15:26:50	2026-06-01 15:26:50
14	1	Phường Cầu Giấy	00166	2026-06-01 15:26:50	2026-06-01 15:26:50
15	1	Phường Yên Hòa	00175	2026-06-01 15:26:50	2026-06-01 15:26:50
16	1	Phường Ô Chợ Dừa	00190	2026-06-01 15:26:50	2026-06-01 15:26:50
17	1	Phường Láng	00199	2026-06-01 15:26:50	2026-06-01 15:26:50
18	1	Phường Văn Miếu - Quốc Tử Giám	00226	2026-06-01 15:26:50	2026-06-01 15:26:50
19	1	Phường Kim Liên	00229	2026-06-01 15:26:50	2026-06-01 15:26:50
20	1	Phường Đống Đa	00235	2026-06-01 15:26:50	2026-06-01 15:26:50
21	1	Phường Hai Bà Trưng	00256	2026-06-01 15:26:50	2026-06-01 15:26:50
22	1	Phường Vĩnh Tuy	00283	2026-06-01 15:26:50	2026-06-01 15:26:50
23	1	Phường Bạch Mai	00292	2026-06-01 15:26:50	2026-06-01 15:26:50
24	1	Phường Vĩnh Hưng	00301	2026-06-01 15:26:50	2026-06-01 15:26:50
25	1	Phường Định Công	00316	2026-06-01 15:26:50	2026-06-01 15:26:50
26	1	Phường Tương Mai	00322	2026-06-01 15:26:50	2026-06-01 15:26:50
27	1	Phường Lĩnh Nam	00328	2026-06-01 15:26:50	2026-06-01 15:26:50
28	1	Phường Hoàng Mai	00331	2026-06-01 15:26:50	2026-06-01 15:26:50
29	1	Phường Hoàng Liệt	00337	2026-06-01 15:26:50	2026-06-01 15:26:50
30	1	Phường Yên Sở	00340	2026-06-01 15:26:50	2026-06-01 15:26:50
31	1	Phường Phương Liệt	00352	2026-06-01 15:26:50	2026-06-01 15:26:50
32	1	Phường Khương Đình	00364	2026-06-01 15:26:50	2026-06-01 15:26:50
33	1	Phường Thanh Xuân	00367	2026-06-01 15:26:50	2026-06-01 15:26:50
34	1	Phường Từ Liêm	00592	2026-06-01 15:26:50	2026-06-01 15:26:50
35	1	Phường Thượng Cát	00598	2026-06-01 15:26:50	2026-06-01 15:26:50
36	1	Phường Đông Ngạc	00602	2026-06-01 15:26:50	2026-06-01 15:26:50
37	1	Phường Xuân Đỉnh	00611	2026-06-01 15:26:50	2026-06-01 15:26:50
38	1	Phường Tây Tựu	00613	2026-06-01 15:26:50	2026-06-01 15:26:50
39	1	Phường Phú Diễn	00619	2026-06-01 15:26:50	2026-06-01 15:26:50
40	1	Phường Xuân Phương	00622	2026-06-01 15:26:50	2026-06-01 15:26:50
41	1	Phường Tây Mỗ	00634	2026-06-01 15:26:50	2026-06-01 15:26:50
42	1	Phường Đại Mỗ	00637	2026-06-01 15:26:50	2026-06-01 15:26:50
43	1	Phường Thanh Liệt	00643	2026-06-01 15:26:50	2026-06-01 15:26:50
44	1	Phường Kiến Hưng	09552	2026-06-01 15:26:50	2026-06-01 15:26:50
45	1	Phường Hà Đông	09556	2026-06-01 15:26:50	2026-06-01 15:26:50
46	1	Phường Yên Nghĩa	09562	2026-06-01 15:26:50	2026-06-01 15:26:50
47	1	Phường Phú Lương	09568	2026-06-01 15:26:50	2026-06-01 15:26:50
48	1	Phường Sơn Tây	09574	2026-06-01 15:26:50	2026-06-01 15:26:50
49	1	Phường Tùng Thiện	09604	2026-06-01 15:26:50	2026-06-01 15:26:50
50	1	Phường Dương Nội	09886	2026-06-01 15:26:50	2026-06-01 15:26:50
51	1	Phường Chương Mỹ	10015	2026-06-01 15:26:50	2026-06-01 15:26:50
52	1	Xã Sóc Sơn	00376	2026-06-01 15:26:50	2026-06-01 15:26:50
53	1	Xã Kim Anh	00382	2026-06-01 15:26:50	2026-06-01 15:26:50
54	1	Xã Trung Giã	00385	2026-06-01 15:26:50	2026-06-01 15:26:50
55	1	Xã Đa Phúc	00430	2026-06-01 15:26:50	2026-06-01 15:26:50
56	1	Xã Nội Bài	00433	2026-06-01 15:26:50	2026-06-01 15:26:50
57	1	Xã Đông Anh	00454	2026-06-01 15:26:50	2026-06-01 15:26:50
58	1	Xã Phúc Thịnh	00466	2026-06-01 15:26:50	2026-06-01 15:26:50
59	1	Xã Thư Lâm	00475	2026-06-01 15:26:50	2026-06-01 15:26:50
60	1	Xã Thiên Lộc	00493	2026-06-01 15:26:50	2026-06-01 15:26:50
61	1	Xã Vĩnh Thanh	00508	2026-06-01 15:26:50	2026-06-01 15:26:50
62	1	Xã Phù Đổng	00541	2026-06-01 15:26:50	2026-06-01 15:26:50
63	1	Xã Thuận An	00562	2026-06-01 15:26:50	2026-06-01 15:26:50
64	1	Xã Gia Lâm	00565	2026-06-01 15:26:50	2026-06-01 15:26:50
65	1	Xã Bát Tràng	00577	2026-06-01 15:26:50	2026-06-01 15:26:50
66	1	Xã Thanh Trì	00640	2026-06-01 15:26:50	2026-06-01 15:26:50
67	1	Xã Đại Thanh	00664	2026-06-01 15:26:50	2026-06-01 15:26:50
68	1	Xã Ngọc Hồi	00679	2026-06-01 15:26:50	2026-06-01 15:26:50
69	1	Xã Nam Phù	00685	2026-06-01 15:26:50	2026-06-01 15:26:50
70	1	Xã Yên Xuân	04930	2026-06-01 15:26:50	2026-06-01 15:26:50
71	1	Xã Quang Minh	08974	2026-06-01 15:26:50	2026-06-01 15:26:50
72	1	Xã Yên Lãng	08980	2026-06-01 15:26:50	2026-06-01 15:26:50
73	1	Xã Tiến Thắng	08995	2026-06-01 15:26:50	2026-06-01 15:26:50
74	1	Xã Mê Linh	09022	2026-06-01 15:26:50	2026-06-01 15:26:50
75	1	Xã Đoài Phương	09616	2026-06-01 15:26:50	2026-06-01 15:26:50
76	1	Xã Quảng Oai	09619	2026-06-01 15:26:50	2026-06-01 15:26:50
77	1	Xã Cổ Đô	09634	2026-06-01 15:26:50	2026-06-01 15:26:50
78	1	Xã Minh Châu	09661	2026-06-01 15:26:50	2026-06-01 15:26:50
79	1	Xã Vật Lại	09664	2026-06-01 15:26:50	2026-06-01 15:26:50
80	1	Xã Bất Bạt	09676	2026-06-01 15:26:50	2026-06-01 15:26:50
81	1	Xã Suối Hai	09694	2026-06-01 15:26:50	2026-06-01 15:26:50
82	1	Xã Ba Vì	09700	2026-06-01 15:26:50	2026-06-01 15:26:50
83	1	Xã Yên Bài	09706	2026-06-01 15:26:50	2026-06-01 15:26:50
84	1	Xã Phúc Thọ	09715	2026-06-01 15:26:50	2026-06-01 15:26:50
85	1	Xã Phúc Lộc	09739	2026-06-01 15:26:50	2026-06-01 15:26:50
86	1	Xã Hát Môn	09772	2026-06-01 15:26:50	2026-06-01 15:26:50
87	1	Xã Đan Phượng	09784	2026-06-01 15:26:50	2026-06-01 15:26:50
88	1	Xã Liên Minh	09787	2026-06-01 15:26:50	2026-06-01 15:26:50
89	1	Xã Ô Diên	09817	2026-06-01 15:26:50	2026-06-01 15:26:50
90	1	Xã Hoài Đức	09832	2026-06-01 15:26:50	2026-06-01 15:26:50
91	1	Xã Dương Hòa	09856	2026-06-01 15:26:50	2026-06-01 15:26:50
92	1	Xã Sơn Đồng	09871	2026-06-01 15:26:50	2026-06-01 15:26:50
93	1	Xã An Khánh	09877	2026-06-01 15:26:50	2026-06-01 15:26:50
94	1	Xã Quốc Oai	09895	2026-06-01 15:26:50	2026-06-01 15:26:50
95	1	Xã Kiều Phú	09910	2026-06-01 15:26:50	2026-06-01 15:26:50
96	1	Xã Hưng Đạo	09931	2026-06-01 15:26:50	2026-06-01 15:26:50
97	1	Xã Phú Cát	09952	2026-06-01 15:26:50	2026-06-01 15:26:50
98	1	Xã Thạch Thất	09955	2026-06-01 15:26:50	2026-06-01 15:26:50
99	1	Xã Hạ Bằng	09982	2026-06-01 15:26:50	2026-06-01 15:26:50
100	1	Xã Hòa Lạc	09988	2026-06-01 15:26:50	2026-06-01 15:26:50
101	1	Xã Tây Phương	10003	2026-06-01 15:26:50	2026-06-01 15:26:50
102	1	Xã Phú Nghĩa	10030	2026-06-01 15:26:50	2026-06-01 15:26:50
103	1	Xã Xuân Mai	10045	2026-06-01 15:26:50	2026-06-01 15:26:50
104	1	Xã Quảng Bị	10072	2026-06-01 15:26:50	2026-06-01 15:26:50
105	1	Xã Trần Phú	10081	2026-06-01 15:26:50	2026-06-01 15:26:50
106	1	Xã Hòa Phú	10096	2026-06-01 15:26:50	2026-06-01 15:26:50
107	1	Xã Thanh Oai	10114	2026-06-01 15:26:50	2026-06-01 15:26:50
108	1	Xã Bình Minh	10126	2026-06-01 15:26:50	2026-06-01 15:26:50
109	1	Xã Tam Hưng	10144	2026-06-01 15:26:50	2026-06-01 15:26:50
110	1	Xã Dân Hòa	10180	2026-06-01 15:26:50	2026-06-01 15:26:50
111	1	Xã Thường Tín	10183	2026-06-01 15:26:50	2026-06-01 15:26:50
112	1	Xã Hồng Vân	10210	2026-06-01 15:26:50	2026-06-01 15:26:50
113	1	Xã Thượng Phúc	10231	2026-06-01 15:26:50	2026-06-01 15:26:50
114	1	Xã Chương Dương	10237	2026-06-01 15:26:50	2026-06-01 15:26:50
115	1	Xã Phú Xuyên	10273	2026-06-01 15:26:50	2026-06-01 15:26:50
116	1	Xã Phượng Dực	10279	2026-06-01 15:26:50	2026-06-01 15:26:50
117	1	Xã Chuyên Mỹ	10330	2026-06-01 15:26:50	2026-06-01 15:26:50
118	1	Xã Đại Xuyên	10342	2026-06-01 15:26:50	2026-06-01 15:26:50
119	1	Xã Vân Đình	10354	2026-06-01 15:26:50	2026-06-01 15:26:50
120	1	Xã Ứng Thiên	10369	2026-06-01 15:26:50	2026-06-01 15:26:50
121	1	Xã Ứng Hòa	10402	2026-06-01 15:26:50	2026-06-01 15:26:50
122	1	Xã Hòa Xá	10417	2026-06-01 15:26:51	2026-06-01 15:26:51
123	1	Xã Mỹ Đức	10441	2026-06-01 15:26:51	2026-06-01 15:26:51
124	1	Xã Phúc Sơn	10459	2026-06-01 15:26:51	2026-06-01 15:26:51
125	1	Xã Hồng Sơn	10465	2026-06-01 15:26:51	2026-06-01 15:26:51
126	1	Xã Hương Sơn	10489	2026-06-01 15:26:51	2026-06-01 15:26:51
127	2	Phường Thục Phán	01273	2026-06-01 15:26:51	2026-06-01 15:26:51
128	2	Phường Nùng Trí Cao	01279	2026-06-01 15:26:51	2026-06-01 15:26:51
129	2	Phường Tân Giang	01288	2026-06-01 15:26:51	2026-06-01 15:26:51
130	2	Xã Bảo Lâm	01290	2026-06-01 15:26:51	2026-06-01 15:26:51
131	2	Xã Lý Bôn	01294	2026-06-01 15:26:51	2026-06-01 15:26:51
132	2	Xã Nam Quang	01297	2026-06-01 15:26:51	2026-06-01 15:26:51
133	2	Xã Quảng Lâm	01304	2026-06-01 15:26:51	2026-06-01 15:26:51
134	2	Xã Yên Thổ	01318	2026-06-01 15:26:51	2026-06-01 15:26:51
135	2	Xã Bảo Lạc	01321	2026-06-01 15:26:51	2026-06-01 15:26:51
136	2	Xã Cốc Pàng	01324	2026-06-01 15:26:51	2026-06-01 15:26:51
137	2	Xã Cô Ba	01327	2026-06-01 15:26:51	2026-06-01 15:26:51
138	2	Xã Khánh Xuân	01336	2026-06-01 15:26:51	2026-06-01 15:26:51
139	2	Xã Xuân Trường	01339	2026-06-01 15:26:51	2026-06-01 15:26:51
140	2	Xã Hưng Đạo	01351	2026-06-01 15:26:51	2026-06-01 15:26:51
141	2	Xã Huy Giáp	01354	2026-06-01 15:26:51	2026-06-01 15:26:51
142	2	Xã Sơn Lộ	01360	2026-06-01 15:26:51	2026-06-01 15:26:51
143	2	Xã Thông Nông	01363	2026-06-01 15:26:51	2026-06-01 15:26:51
144	2	Xã Cần Yên	01366	2026-06-01 15:26:51	2026-06-01 15:26:51
145	2	Xã Thanh Long	01387	2026-06-01 15:26:51	2026-06-01 15:26:51
146	2	Xã Trường Hà	01392	2026-06-01 15:26:51	2026-06-01 15:26:51
147	2	Xã Lũng Nặm	01393	2026-06-01 15:26:51	2026-06-01 15:26:51
148	2	Xã Tổng Cọt	01414	2026-06-01 15:26:51	2026-06-01 15:26:51
149	2	Xã Hà Quảng	01438	2026-06-01 15:26:51	2026-06-01 15:26:51
150	2	Xã Trà Lĩnh	01447	2026-06-01 15:26:51	2026-06-01 15:26:51
151	2	Xã Quang Hán	01456	2026-06-01 15:26:51	2026-06-01 15:26:51
152	2	Xã Quang Trung	01465	2026-06-01 15:26:51	2026-06-01 15:26:51
153	2	Xã Trùng Khánh	01477	2026-06-01 15:26:51	2026-06-01 15:26:51
154	2	Xã Đình Phong	01489	2026-06-01 15:26:51	2026-06-01 15:26:51
155	2	Xã Đàm Thủy	01501	2026-06-01 15:26:51	2026-06-01 15:26:51
156	2	Xã Đoài Dương	01525	2026-06-01 15:26:51	2026-06-01 15:26:51
157	2	Xã Lý Quốc	01537	2026-06-01 15:26:51	2026-06-01 15:26:51
158	2	Xã Quang Long	01552	2026-06-01 15:26:51	2026-06-01 15:26:51
159	2	Xã Hạ Lang	01558	2026-06-01 15:26:51	2026-06-01 15:26:51
160	2	Xã Vinh Quý	01561	2026-06-01 15:26:51	2026-06-01 15:26:51
161	2	Xã Quảng Uyên	01576	2026-06-01 15:26:51	2026-06-01 15:26:51
162	2	Xã Độc Lập	01594	2026-06-01 15:26:51	2026-06-01 15:26:51
163	2	Xã Hạnh Phúc	01618	2026-06-01 15:26:51	2026-06-01 15:26:51
164	2	Xã Bế Văn Đàn	01636	2026-06-01 15:26:51	2026-06-01 15:26:51
165	2	Xã Phục Hòa	01648	2026-06-01 15:26:51	2026-06-01 15:26:51
166	2	Xã Hòa An	01654	2026-06-01 15:26:51	2026-06-01 15:26:51
167	2	Xã Nam Tuấn	01660	2026-06-01 15:26:51	2026-06-01 15:26:51
168	2	Xã Nguyễn Huệ	01699	2026-06-01 15:26:51	2026-06-01 15:26:51
169	2	Xã Bạch Đằng	01708	2026-06-01 15:26:51	2026-06-01 15:26:51
170	2	Xã Nguyên Bình	01726	2026-06-01 15:26:51	2026-06-01 15:26:51
171	2	Xã Tĩnh Túc	01729	2026-06-01 15:26:51	2026-06-01 15:26:51
172	2	Xã Ca Thành	01738	2026-06-01 15:26:51	2026-06-01 15:26:51
173	2	Xã Minh Tâm	01747	2026-06-01 15:26:51	2026-06-01 15:26:51
174	2	Xã Phan Thanh	01768	2026-06-01 15:26:51	2026-06-01 15:26:51
175	2	Xã Tam Kim	01774	2026-06-01 15:26:51	2026-06-01 15:26:51
176	2	Xã Thành Công	01777	2026-06-01 15:26:51	2026-06-01 15:26:51
177	2	Xã Đông Khê	01786	2026-06-01 15:26:51	2026-06-01 15:26:51
178	2	Xã Canh Tân	01789	2026-06-01 15:26:51	2026-06-01 15:26:51
179	2	Xã Kim Đồng	01792	2026-06-01 15:26:51	2026-06-01 15:26:51
180	2	Xã Minh Khai	01795	2026-06-01 15:26:51	2026-06-01 15:26:51
181	2	Xã Thạch An	01807	2026-06-01 15:26:51	2026-06-01 15:26:51
182	2	Xã Đức Long	01822	2026-06-01 15:26:51	2026-06-01 15:26:51
183	3	Phường Hà Giang 2	00691	2026-06-01 15:26:51	2026-06-01 15:26:51
184	3	Phường Hà Giang 1	00694	2026-06-01 15:26:51	2026-06-01 15:26:51
185	3	Phường Nông Tiến	02212	2026-06-01 15:26:51	2026-06-01 15:26:51
186	3	Phường Minh Xuân	02215	2026-06-01 15:26:51	2026-06-01 15:26:51
187	3	Phường Mỹ Lâm	02509	2026-06-01 15:26:51	2026-06-01 15:26:51
188	3	Phường An Tường	02512	2026-06-01 15:26:51	2026-06-01 15:26:51
189	3	Phường Bình Thuận	02524	2026-06-01 15:26:51	2026-06-01 15:26:51
190	3	Xã Ngọc Đường	00700	2026-06-01 15:26:51	2026-06-01 15:26:51
191	3	Xã Phú Linh	00706	2026-06-01 15:26:51	2026-06-01 15:26:51
192	3	Xã Lũng Cú	00715	2026-06-01 15:26:51	2026-06-01 15:26:51
193	3	Xã Đồng Văn	00721	2026-06-01 15:26:51	2026-06-01 15:26:51
194	3	Xã Sà Phìn	00733	2026-06-01 15:26:51	2026-06-01 15:26:51
195	3	Xã Phó Bảng	00745	2026-06-01 15:26:51	2026-06-01 15:26:51
196	3	Xã Lũng Phìn	00763	2026-06-01 15:26:51	2026-06-01 15:26:51
197	3	Xã Mèo Vạc	00769	2026-06-01 15:26:51	2026-06-01 15:26:51
198	3	Xã Sơn Vĩ	00778	2026-06-01 15:26:51	2026-06-01 15:26:51
199	3	Xã Sủng Máng	00787	2026-06-01 15:26:51	2026-06-01 15:26:51
200	3	Xã Khâu Vai	00802	2026-06-01 15:26:51	2026-06-01 15:26:51
201	3	Xã Tát Ngà	00808	2026-06-01 15:26:51	2026-06-01 15:26:51
202	3	Xã Niêm Sơn	00817	2026-06-01 15:26:51	2026-06-01 15:26:51
203	3	Xã Yên Minh	00820	2026-06-01 15:26:51	2026-06-01 15:26:51
204	3	Xã Thắng Mố	00829	2026-06-01 15:26:51	2026-06-01 15:26:51
205	3	Xã Bạch Đích	00832	2026-06-01 15:26:51	2026-06-01 15:26:51
206	3	Xã Mậu Duệ	00847	2026-06-01 15:26:51	2026-06-01 15:26:51
207	3	Xã Ngọc Long	00859	2026-06-01 15:26:51	2026-06-01 15:26:51
208	3	Xã Đường Thượng	00865	2026-06-01 15:26:51	2026-06-01 15:26:51
209	3	Xã Du Già	00871	2026-06-01 15:26:51	2026-06-01 15:26:51
210	3	Xã Quản Bạ	00874	2026-06-01 15:26:51	2026-06-01 15:26:51
211	3	Xã Cán Tỷ	00883	2026-06-01 15:26:51	2026-06-01 15:26:51
212	3	Xã Nghĩa Thuận	00889	2026-06-01 15:26:51	2026-06-01 15:26:51
213	3	Xã Tùng Vài	00892	2026-06-01 15:26:51	2026-06-01 15:26:51
214	3	Xã Lùng Tám	00901	2026-06-01 15:26:51	2026-06-01 15:26:51
215	3	Xã Vị Xuyên	00913	2026-06-01 15:26:51	2026-06-01 15:26:51
216	3	Xã Minh Tân	00919	2026-06-01 15:26:51	2026-06-01 15:26:51
217	3	Xã Thuận Hòa	00922	2026-06-01 15:26:51	2026-06-01 15:26:51
218	3	Xã Tùng Bá	00925	2026-06-01 15:26:51	2026-06-01 15:26:51
219	3	Xã Thanh Thủy	00928	2026-06-01 15:26:51	2026-06-01 15:26:51
220	3	Xã Lao Chải	00937	2026-06-01 15:26:51	2026-06-01 15:26:51
221	3	Xã Cao Bồ	00952	2026-06-01 15:26:51	2026-06-01 15:26:51
222	3	Xã Thượng Sơn	00958	2026-06-01 15:26:51	2026-06-01 15:26:51
223	3	Xã Việt Lâm	00967	2026-06-01 15:26:51	2026-06-01 15:26:51
224	3	Xã Linh Hồ	00970	2026-06-01 15:26:51	2026-06-01 15:26:51
225	3	Xã Bạch Ngọc	00976	2026-06-01 15:26:51	2026-06-01 15:26:51
226	3	Xã Minh Sơn	00982	2026-06-01 15:26:51	2026-06-01 15:26:51
227	3	Xã Giáp Trung	00985	2026-06-01 15:26:51	2026-06-01 15:26:51
228	3	Xã Bắc Mê	00991	2026-06-01 15:26:51	2026-06-01 15:26:51
229	3	Xã Minh Ngọc	00994	2026-06-01 15:26:51	2026-06-01 15:26:51
230	3	Xã Yên Cường	01006	2026-06-01 15:26:51	2026-06-01 15:26:51
231	3	Xã Đường Hồng	01012	2026-06-01 15:26:51	2026-06-01 15:26:51
232	3	Xã Hoàng Su Phì	01021	2026-06-01 15:26:51	2026-06-01 15:26:51
233	3	Xã Bản Máy	01024	2026-06-01 15:26:51	2026-06-01 15:26:51
234	3	Xã Thàng Tín	01033	2026-06-01 15:26:51	2026-06-01 15:26:51
235	3	Xã Tân Tiến	01051	2026-06-01 15:26:51	2026-06-01 15:26:51
236	3	Xã Pờ Ly Ngài	01057	2026-06-01 15:26:51	2026-06-01 15:26:51
237	3	Xã Nậm Dịch	01075	2026-06-01 15:26:51	2026-06-01 15:26:51
238	3	Xã Hồ Thầu	01084	2026-06-01 15:26:51	2026-06-01 15:26:51
239	3	Xã Thông Nguyên	01090	2026-06-01 15:26:51	2026-06-01 15:26:51
240	3	Xã Pà Vầy Sủ	01096	2026-06-01 15:26:51	2026-06-01 15:26:51
241	3	Xã Xín Mần	01108	2026-06-01 15:26:51	2026-06-01 15:26:51
242	3	Xã Trung Thịnh	01117	2026-06-01 15:26:51	2026-06-01 15:26:51
243	3	Xã Nấm Dẩn	01141	2026-06-01 15:26:51	2026-06-01 15:26:51
244	3	Xã Quảng Nguyên	01144	2026-06-01 15:26:51	2026-06-01 15:26:51
245	3	Xã Khuôn Lùng	01147	2026-06-01 15:26:51	2026-06-01 15:26:51
246	3	Xã Bắc Quang	01153	2026-06-01 15:26:51	2026-06-01 15:26:51
247	3	Xã Vĩnh Tuy	01156	2026-06-01 15:26:51	2026-06-01 15:26:51
248	3	Xã Đồng Tâm	01165	2026-06-01 15:26:51	2026-06-01 15:26:51
249	3	Xã Tân Quang	01171	2026-06-01 15:26:51	2026-06-01 15:26:51
250	3	Xã Bằng Hành	01180	2026-06-01 15:26:51	2026-06-01 15:26:51
251	3	Xã Liên Hiệp	01192	2026-06-01 15:26:51	2026-06-01 15:26:51
252	3	Xã Hùng An	01201	2026-06-01 15:26:51	2026-06-01 15:26:51
253	3	Xã Đồng Yên	01216	2026-06-01 15:26:51	2026-06-01 15:26:51
254	3	Xã Tiên Nguyên	01225	2026-06-01 15:26:51	2026-06-01 15:26:51
255	3	Xã Yên Thành	01234	2026-06-01 15:26:51	2026-06-01 15:26:51
256	3	Xã Quang Bình	01237	2026-06-01 15:26:51	2026-06-01 15:26:51
257	3	Xã Tân Trịnh	01243	2026-06-01 15:26:51	2026-06-01 15:26:51
258	3	Xã Bằng Lang	01246	2026-06-01 15:26:51	2026-06-01 15:26:51
259	3	Xã Xuân Giang	01255	2026-06-01 15:26:51	2026-06-01 15:26:51
260	3	Xã Tiên Yên	01261	2026-06-01 15:26:51	2026-06-01 15:26:51
261	3	Xã Nà Hang	02221	2026-06-01 15:26:51	2026-06-01 15:26:51
262	3	Xã Thượng Nông	02239	2026-06-01 15:26:51	2026-06-01 15:26:51
263	3	Xã Côn Lôn	02245	2026-06-01 15:26:51	2026-06-01 15:26:51
264	3	Xã Yên Hoa	02248	2026-06-01 15:26:51	2026-06-01 15:26:51
265	3	Xã Hồng Thái	02260	2026-06-01 15:26:51	2026-06-01 15:26:51
266	3	Xã Lâm Bình	02266	2026-06-01 15:26:51	2026-06-01 15:26:51
267	3	Xã Thượng Lâm	02269	2026-06-01 15:26:51	2026-06-01 15:26:51
268	3	Xã Chiêm Hóa	02287	2026-06-01 15:26:51	2026-06-01 15:26:51
269	3	Xã Bình An	02296	2026-06-01 15:26:51	2026-06-01 15:26:51
270	3	Xã Minh Quang	02302	2026-06-01 15:26:51	2026-06-01 15:26:51
271	3	Xã Trung Hà	02305	2026-06-01 15:26:51	2026-06-01 15:26:51
272	3	Xã Tân Mỹ	02308	2026-06-01 15:26:51	2026-06-01 15:26:51
273	3	Xã Yên Lập	02317	2026-06-01 15:26:51	2026-06-01 15:26:51
274	3	Xã Tân An	02320	2026-06-01 15:26:51	2026-06-01 15:26:51
275	3	Xã Kiên Đài	02332	2026-06-01 15:26:51	2026-06-01 15:26:51
276	3	Xã Kim Bình	02350	2026-06-01 15:26:51	2026-06-01 15:26:51
277	3	Xã Hòa An	02353	2026-06-01 15:26:51	2026-06-01 15:26:51
278	3	Xã Tri Phú	02359	2026-06-01 15:26:51	2026-06-01 15:26:51
279	3	Xã Yên Nguyên	02365	2026-06-01 15:26:51	2026-06-01 15:26:51
280	3	Xã Hàm Yên	02374	2026-06-01 15:26:51	2026-06-01 15:26:51
281	3	Xã Bạch Xa	02380	2026-06-01 15:26:51	2026-06-01 15:26:51
282	3	Xã Phù Lưu	02392	2026-06-01 15:26:51	2026-06-01 15:26:51
283	3	Xã Yên Phú	02398	2026-06-01 15:26:51	2026-06-01 15:26:51
284	3	Xã Bình Xa	02404	2026-06-01 15:26:51	2026-06-01 15:26:51
285	3	Xã Thái Sơn	02407	2026-06-01 15:26:51	2026-06-01 15:26:51
286	3	Xã Thái Hòa	02419	2026-06-01 15:26:51	2026-06-01 15:26:51
287	3	Xã Hùng Đức	02425	2026-06-01 15:26:51	2026-06-01 15:26:51
288	3	Xã Lực Hành	02434	2026-06-01 15:26:51	2026-06-01 15:26:51
289	3	Xã Kiến Thiết	02437	2026-06-01 15:26:51	2026-06-01 15:26:51
290	3	Xã Xuân Vân	02449	2026-06-01 15:26:51	2026-06-01 15:26:51
291	3	Xã Hùng Lợi	02455	2026-06-01 15:26:51	2026-06-01 15:26:51
292	3	Xã Trung Sơn	02458	2026-06-01 15:26:51	2026-06-01 15:26:51
293	3	Xã Tân Long	02470	2026-06-01 15:26:51	2026-06-01 15:26:51
294	3	Xã Yên Sơn	02473	2026-06-01 15:26:51	2026-06-01 15:26:51
295	3	Xã Thái Bình	02494	2026-06-01 15:26:51	2026-06-01 15:26:51
296	3	Xã Nhữ Khê	02530	2026-06-01 15:26:51	2026-06-01 15:26:51
297	3	Xã Sơn Dương	02536	2026-06-01 15:26:51	2026-06-01 15:26:51
298	3	Xã Tân Trào	02545	2026-06-01 15:26:51	2026-06-01 15:26:51
299	3	Xã Bình Ca	02548	2026-06-01 15:26:51	2026-06-01 15:26:51
300	3	Xã Minh Thanh	02554	2026-06-01 15:26:51	2026-06-01 15:26:51
301	3	Xã Đông Thọ	02572	2026-06-01 15:26:51	2026-06-01 15:26:51
302	3	Xã Tân Thanh	02578	2026-06-01 15:26:51	2026-06-01 15:26:51
303	3	Xã Hồng Sơn	02608	2026-06-01 15:26:51	2026-06-01 15:26:51
304	3	Xã Phú Lương	02611	2026-06-01 15:26:51	2026-06-01 15:26:51
305	3	Xã Sơn Thủy	02620	2026-06-01 15:26:51	2026-06-01 15:26:51
306	3	Xã Trường Sinh	02623	2026-06-01 15:26:51	2026-06-01 15:26:51
307	4	Phường Điện Biên Phủ	03127	2026-06-01 15:26:51	2026-06-01 15:26:51
308	4	Phường Mường Lay	03151	2026-06-01 15:26:51	2026-06-01 15:26:51
309	4	Phường Mường Thanh	03334	2026-06-01 15:26:51	2026-06-01 15:26:51
310	4	Xã Sín Thầu	03158	2026-06-01 15:26:51	2026-06-01 15:26:51
311	4	Xã Mường Nhé	03160	2026-06-01 15:26:51	2026-06-01 15:26:51
312	4	Xã Nậm Kè	03162	2026-06-01 15:26:51	2026-06-01 15:26:51
313	4	Xã Mường Toong	03163	2026-06-01 15:26:51	2026-06-01 15:26:51
314	4	Xã Quảng Lâm	03164	2026-06-01 15:26:51	2026-06-01 15:26:51
315	4	Xã Mường Chà	03166	2026-06-01 15:26:51	2026-06-01 15:26:51
316	4	Xã Nà Hỳ	03169	2026-06-01 15:26:51	2026-06-01 15:26:51
317	4	Xã Na Sang	03172	2026-06-01 15:26:51	2026-06-01 15:26:51
318	4	Xã Chà Tở	03175	2026-06-01 15:26:51	2026-06-01 15:26:51
319	4	Xã Nà Bủng	03176	2026-06-01 15:26:51	2026-06-01 15:26:51
320	4	Xã Mường Tùng	03181	2026-06-01 15:26:51	2026-06-01 15:26:51
321	4	Xã Pa Ham	03193	2026-06-01 15:26:51	2026-06-01 15:26:51
322	4	Xã Nậm Nèn	03194	2026-06-01 15:26:51	2026-06-01 15:26:51
323	4	Xã Si Pa Phìn	03199	2026-06-01 15:26:51	2026-06-01 15:26:51
324	4	Xã Mường Pồn	03202	2026-06-01 15:26:51	2026-06-01 15:26:51
325	4	Xã Na Son	03203	2026-06-01 15:26:51	2026-06-01 15:26:51
326	4	Xã Xa Dung	03208	2026-06-01 15:26:51	2026-06-01 15:26:51
327	4	Xã Mường Luân	03214	2026-06-01 15:26:51	2026-06-01 15:26:51
328	4	Xã Tủa Chùa	03217	2026-06-01 15:26:51	2026-06-01 15:26:51
329	4	Xã Tủa Thàng	03220	2026-06-01 15:26:51	2026-06-01 15:26:51
330	4	Xã Sín Chải	03226	2026-06-01 15:26:51	2026-06-01 15:26:51
331	4	Xã Sính Phình	03241	2026-06-01 15:26:51	2026-06-01 15:26:51
332	4	Xã Sáng Nhè	03244	2026-06-01 15:26:51	2026-06-01 15:26:51
333	4	Xã Tuần Giáo	03253	2026-06-01 15:26:51	2026-06-01 15:26:51
334	4	Xã Mường Ảng	03256	2026-06-01 15:26:51	2026-06-01 15:26:51
335	4	Xã Pú Nhung	03260	2026-06-01 15:26:51	2026-06-01 15:26:51
336	4	Xã Mường Mùn	03268	2026-06-01 15:26:51	2026-06-01 15:26:51
337	4	Xã Chiềng Sinh	03283	2026-06-01 15:26:51	2026-06-01 15:26:51
338	4	Xã Quài Tở	03295	2026-06-01 15:26:51	2026-06-01 15:26:51
339	4	Xã Búng Lao	03301	2026-06-01 15:26:51	2026-06-01 15:26:51
340	4	Xã Mường Lạn	03313	2026-06-01 15:26:51	2026-06-01 15:26:51
341	4	Xã Nà Tấu	03316	2026-06-01 15:26:51	2026-06-01 15:26:51
342	4	Xã Mường Phăng	03325	2026-06-01 15:26:51	2026-06-01 15:26:51
343	4	Xã Thanh Nưa	03328	2026-06-01 15:26:51	2026-06-01 15:26:51
344	4	Xã Thanh Yên	03349	2026-06-01 15:26:51	2026-06-01 15:26:51
345	4	Xã Thanh An	03352	2026-06-01 15:26:51	2026-06-01 15:26:51
346	4	Xã Sam Mứn	03356	2026-06-01 15:26:51	2026-06-01 15:26:51
347	4	Xã Núa Ngam	03358	2026-06-01 15:26:51	2026-06-01 15:26:51
348	4	Xã Mường Nhà	03368	2026-06-01 15:26:51	2026-06-01 15:26:51
349	4	Xã Pu Nhi	03370	2026-06-01 15:26:51	2026-06-01 15:26:51
350	4	Xã Phình Giàng	03382	2026-06-01 15:26:51	2026-06-01 15:26:51
351	4	Xã Tìa Dình	03385	2026-06-01 15:26:51	2026-06-01 15:26:51
352	5	Phường Đoàn Kết	03388	2026-06-01 15:26:52	2026-06-01 15:26:52
353	5	Phường Tân Phong	03408	2026-06-01 15:26:52	2026-06-01 15:26:52
354	5	Xã Bình Lư	03390	2026-06-01 15:26:52	2026-06-01 15:26:52
355	5	Xã Sin Suối Hồ	03394	2026-06-01 15:26:52	2026-06-01 15:26:52
356	5	Xã Tả Lèng	03405	2026-06-01 15:26:52	2026-06-01 15:26:52
357	5	Xã Bản Bo	03424	2026-06-01 15:26:52	2026-06-01 15:26:52
358	5	Xã Khun Há	03430	2026-06-01 15:26:52	2026-06-01 15:26:52
359	5	Xã Bum Tở	03433	2026-06-01 15:26:52	2026-06-01 15:26:52
360	5	Xã Nậm Hàng	03434	2026-06-01 15:26:52	2026-06-01 15:26:52
361	5	Xã Thu Lũm	03439	2026-06-01 15:26:52	2026-06-01 15:26:52
362	5	Xã Pa Ủ	03442	2026-06-01 15:26:52	2026-06-01 15:26:52
363	5	Xã Mường Tè	03445	2026-06-01 15:26:52	2026-06-01 15:26:52
364	5	Xã Mù Cả	03451	2026-06-01 15:26:52	2026-06-01 15:26:52
365	5	Xã Hua Bum	03460	2026-06-01 15:26:52	2026-06-01 15:26:52
366	5	Xã Tà Tổng	03463	2026-06-01 15:26:52	2026-06-01 15:26:52
367	5	Xã Bum Nưa	03466	2026-06-01 15:26:52	2026-06-01 15:26:52
368	5	Xã Mường Mô	03472	2026-06-01 15:26:52	2026-06-01 15:26:52
369	5	Xã Sìn Hồ	03478	2026-06-01 15:26:52	2026-06-01 15:26:52
370	5	Xã Lê Lợi	03487	2026-06-01 15:26:52	2026-06-01 15:26:52
371	5	Xã Pa Tần	03503	2026-06-01 15:26:52	2026-06-01 15:26:52
372	5	Xã Hồng Thu	03508	2026-06-01 15:26:52	2026-06-01 15:26:52
373	5	Xã Nậm Tăm	03517	2026-06-01 15:26:52	2026-06-01 15:26:52
374	5	Xã Tủa Sín Chải	03529	2026-06-01 15:26:52	2026-06-01 15:26:52
375	5	Xã Pu Sam Cáp	03532	2026-06-01 15:26:52	2026-06-01 15:26:52
376	5	Xã Nậm Mạ	03538	2026-06-01 15:26:52	2026-06-01 15:26:52
377	5	Xã Nậm Cuổi	03544	2026-06-01 15:26:52	2026-06-01 15:26:52
378	5	Xã Phong Thổ	03549	2026-06-01 15:26:52	2026-06-01 15:26:52
379	5	Xã Sì Lở Lầu	03562	2026-06-01 15:26:52	2026-06-01 15:26:52
380	5	Xã Dào San	03571	2026-06-01 15:26:52	2026-06-01 15:26:52
381	5	Xã Khổng Lào	03583	2026-06-01 15:26:52	2026-06-01 15:26:52
382	5	Xã Than Uyên	03595	2026-06-01 15:26:52	2026-06-01 15:26:52
383	5	Xã Tân Uyên	03598	2026-06-01 15:26:52	2026-06-01 15:26:52
384	5	Xã Mường Khoa	03601	2026-06-01 15:26:52	2026-06-01 15:26:52
385	5	Xã Nậm Sỏ	03613	2026-06-01 15:26:52	2026-06-01 15:26:52
386	5	Xã Pắc Ta	03616	2026-06-01 15:26:52	2026-06-01 15:26:52
387	5	Xã Mường Than	03618	2026-06-01 15:26:52	2026-06-01 15:26:52
388	5	Xã Mường Kim	03637	2026-06-01 15:26:52	2026-06-01 15:26:52
389	5	Xã Khoen On	03640	2026-06-01 15:26:52	2026-06-01 15:26:52
390	6	Phường Tô Hiệu	03646	2026-06-01 15:26:52	2026-06-01 15:26:52
391	6	Phường Chiềng An	03664	2026-06-01 15:26:52	2026-06-01 15:26:52
392	6	Phường Chiềng Cơi	03670	2026-06-01 15:26:52	2026-06-01 15:26:52
393	6	Phường Chiềng Sinh	03679	2026-06-01 15:26:52	2026-06-01 15:26:52
394	6	Phường Mộc Sơn	03979	2026-06-01 15:26:52	2026-06-01 15:26:52
395	6	Phường Mộc Châu	03980	2026-06-01 15:26:52	2026-06-01 15:26:52
396	6	Phường Thảo Nguyên	03982	2026-06-01 15:26:52	2026-06-01 15:26:52
397	6	Phường Vân Sơn	04033	2026-06-01 15:26:52	2026-06-01 15:26:52
398	6	Xã Mường Chiên	03688	2026-06-01 15:26:52	2026-06-01 15:26:52
399	6	Xã Mường Giôn	03694	2026-06-01 15:26:52	2026-06-01 15:26:52
400	6	Xã Quỳnh Nhai	03703	2026-06-01 15:26:52	2026-06-01 15:26:52
401	6	Xã Mường Sại	03712	2026-06-01 15:26:52	2026-06-01 15:26:52
402	6	Xã Thuận Châu	03721	2026-06-01 15:26:52	2026-06-01 15:26:52
403	6	Xã Bình Thuận	03724	2026-06-01 15:26:52	2026-06-01 15:26:52
404	6	Xã Mường É	03727	2026-06-01 15:26:52	2026-06-01 15:26:52
405	6	Xã Chiềng La	03754	2026-06-01 15:26:52	2026-06-01 15:26:52
406	6	Xã Mường Khiêng	03757	2026-06-01 15:26:52	2026-06-01 15:26:52
407	6	Xã Mường Bám	03760	2026-06-01 15:26:52	2026-06-01 15:26:52
408	6	Xã Long Hẹ	03763	2026-06-01 15:26:52	2026-06-01 15:26:52
409	6	Xã Co Mạ	03781	2026-06-01 15:26:52	2026-06-01 15:26:52
410	6	Xã Nậm Lầu	03784	2026-06-01 15:26:52	2026-06-01 15:26:52
411	6	Xã Muổi Nọi	03799	2026-06-01 15:26:52	2026-06-01 15:26:52
412	6	Xã Mường La	03808	2026-06-01 15:26:52	2026-06-01 15:26:52
413	6	Xã Chiềng Lao	03814	2026-06-01 15:26:52	2026-06-01 15:26:52
414	6	Xã Ngọc Chiến	03820	2026-06-01 15:26:52	2026-06-01 15:26:52
415	6	Xã Mường Bú	03847	2026-06-01 15:26:52	2026-06-01 15:26:52
416	6	Xã Chiềng Hoa	03850	2026-06-01 15:26:52	2026-06-01 15:26:52
417	6	Xã Bắc Yên	03856	2026-06-01 15:26:52	2026-06-01 15:26:52
418	6	Xã Xím Vàng	03862	2026-06-01 15:26:52	2026-06-01 15:26:52
419	6	Xã Tà Xùa	03868	2026-06-01 15:26:52	2026-06-01 15:26:52
420	6	Xã Pắc Ngà	03871	2026-06-01 15:26:52	2026-06-01 15:26:52
421	6	Xã Tạ Khoa	03880	2026-06-01 15:26:52	2026-06-01 15:26:52
422	6	Xã Chiềng Sại	03892	2026-06-01 15:26:52	2026-06-01 15:26:52
423	6	Xã Suối Tọ	03901	2026-06-01 15:26:52	2026-06-01 15:26:52
424	6	Xã Mường Cơi	03907	2026-06-01 15:26:52	2026-06-01 15:26:52
425	6	Xã Phù Yên	03910	2026-06-01 15:26:52	2026-06-01 15:26:52
426	6	Xã Gia Phù	03922	2026-06-01 15:26:52	2026-06-01 15:26:52
427	6	Xã Mường Bang	03943	2026-06-01 15:26:52	2026-06-01 15:26:52
428	6	Xã Tường Hạ	03958	2026-06-01 15:26:52	2026-06-01 15:26:52
429	6	Xã Kim Bon	03961	2026-06-01 15:26:52	2026-06-01 15:26:52
430	6	Xã Tân Phong	03970	2026-06-01 15:26:52	2026-06-01 15:26:52
431	6	Xã Chiềng Sơn	03985	2026-06-01 15:26:52	2026-06-01 15:26:52
432	6	Xã Tân Yên	03997	2026-06-01 15:26:52	2026-06-01 15:26:52
433	6	Xã Đoàn Kết	04000	2026-06-01 15:26:52	2026-06-01 15:26:52
434	6	Xã Song Khủa	04006	2026-06-01 15:26:52	2026-06-01 15:26:52
435	6	Xã Tô Múa	04018	2026-06-01 15:26:52	2026-06-01 15:26:52
436	6	Xã Lóng Sập	04045	2026-06-01 15:26:52	2026-06-01 15:26:52
437	6	Xã Vân Hồ	04048	2026-06-01 15:26:52	2026-06-01 15:26:52
438	6	Xã Xuân Nha	04057	2026-06-01 15:26:52	2026-06-01 15:26:52
439	6	Xã Yên Châu	04075	2026-06-01 15:26:52	2026-06-01 15:26:52
440	6	Xã Chiềng Hặc	04078	2026-06-01 15:26:52	2026-06-01 15:26:52
441	6	Xã Yên Sơn	04087	2026-06-01 15:26:52	2026-06-01 15:26:52
442	6	Xã Lóng Phiêng	04096	2026-06-01 15:26:52	2026-06-01 15:26:52
443	6	Xã Phiêng Khoài	04099	2026-06-01 15:26:52	2026-06-01 15:26:52
444	6	Xã Mai Sơn	04105	2026-06-01 15:26:52	2026-06-01 15:26:52
445	6	Xã Chiềng Sung	04108	2026-06-01 15:26:52	2026-06-01 15:26:52
446	6	Xã Mường Chanh	04117	2026-06-01 15:26:52	2026-06-01 15:26:52
447	6	Xã Chiềng Mung	04123	2026-06-01 15:26:52	2026-06-01 15:26:52
448	6	Xã Chiềng Mai	04132	2026-06-01 15:26:52	2026-06-01 15:26:52
449	6	Xã Tà Hộc	04136	2026-06-01 15:26:52	2026-06-01 15:26:52
450	6	Xã Phiêng Cằm	04144	2026-06-01 15:26:52	2026-06-01 15:26:52
451	6	Xã Phiêng Pằn	04159	2026-06-01 15:26:52	2026-06-01 15:26:52
452	6	Xã Sông Mã	04168	2026-06-01 15:26:52	2026-06-01 15:26:52
453	6	Xã Bó Sinh	04171	2026-06-01 15:26:52	2026-06-01 15:26:52
454	6	Xã Mường Lầm	04183	2026-06-01 15:26:52	2026-06-01 15:26:52
455	6	Xã Nậm Ty	04186	2026-06-01 15:26:52	2026-06-01 15:26:52
456	6	Xã Chiềng Sơ	04195	2026-06-01 15:26:52	2026-06-01 15:26:52
457	6	Xã Chiềng Khoong	04204	2026-06-01 15:26:52	2026-06-01 15:26:52
458	6	Xã Huổi Một	04210	2026-06-01 15:26:52	2026-06-01 15:26:52
459	6	Xã Mường Hung	04219	2026-06-01 15:26:52	2026-06-01 15:26:52
460	6	Xã Chiềng Khương	04222	2026-06-01 15:26:52	2026-06-01 15:26:52
461	6	Xã Púng Bánh	04228	2026-06-01 15:26:52	2026-06-01 15:26:52
462	6	Xã Sốp Cộp	04231	2026-06-01 15:26:52	2026-06-01 15:26:52
463	6	Xã Mường Lèo	04240	2026-06-01 15:26:52	2026-06-01 15:26:52
464	6	Xã Mường Lạn	04246	2026-06-01 15:26:52	2026-06-01 15:26:52
465	7	Phường Lào Cai	02647	2026-06-01 15:26:52	2026-06-01 15:26:52
466	7	Phường Cam Đường	02671	2026-06-01 15:26:52	2026-06-01 15:26:52
467	7	Phường Sa Pa	03006	2026-06-01 15:26:52	2026-06-01 15:26:52
468	7	Phường Yên Bái	04252	2026-06-01 15:26:52	2026-06-01 15:26:52
469	7	Phường Nam Cường	04273	2026-06-01 15:26:52	2026-06-01 15:26:52
470	7	Phường Văn Phú	04279	2026-06-01 15:26:52	2026-06-01 15:26:52
471	7	Phường Nghĩa Lộ	04288	2026-06-01 15:26:52	2026-06-01 15:26:52
472	7	Phường Âu Lâu	04543	2026-06-01 15:26:52	2026-06-01 15:26:52
473	7	Phường Trung Tâm	04663	2026-06-01 15:26:52	2026-06-01 15:26:52
474	7	Phường Cầu Thia	04681	2026-06-01 15:26:52	2026-06-01 15:26:52
475	7	Xã Hợp Thành	02680	2026-06-01 15:26:52	2026-06-01 15:26:52
476	7	Xã Bát Xát	02683	2026-06-01 15:26:52	2026-06-01 15:26:52
477	7	Xã A Mú Sung	02686	2026-06-01 15:26:52	2026-06-01 15:26:52
478	7	Xã Trịnh Tường	02695	2026-06-01 15:26:52	2026-06-01 15:26:52
479	7	Xã Y Tý	02701	2026-06-01 15:26:52	2026-06-01 15:26:52
480	7	Xã Dền Sáng	02707	2026-06-01 15:26:52	2026-06-01 15:26:52
481	7	Xã Bản Xèo	02725	2026-06-01 15:26:52	2026-06-01 15:26:52
482	7	Xã Mường Hum	02728	2026-06-01 15:26:52	2026-06-01 15:26:52
483	7	Xã Cốc San	02746	2026-06-01 15:26:52	2026-06-01 15:26:52
484	7	Xã Pha Long	02752	2026-06-01 15:26:52	2026-06-01 15:26:52
485	7	Xã Mường Khương	02761	2026-06-01 15:26:52	2026-06-01 15:26:52
486	7	Xã Cao Sơn	02782	2026-06-01 15:26:52	2026-06-01 15:26:52
487	7	Xã Bản Lầu	02788	2026-06-01 15:26:52	2026-06-01 15:26:52
488	7	Xã Si Ma Cai	02809	2026-06-01 15:26:52	2026-06-01 15:26:52
489	7	Xã Sín Chéng	02824	2026-06-01 15:26:52	2026-06-01 15:26:52
490	7	Xã Bắc Hà	02839	2026-06-01 15:26:52	2026-06-01 15:26:52
491	7	Xã Tả Củ Tỷ	02842	2026-06-01 15:26:52	2026-06-01 15:26:52
492	7	Xã Lùng Phình	02848	2026-06-01 15:26:52	2026-06-01 15:26:52
493	7	Xã Bản Liền	02869	2026-06-01 15:26:52	2026-06-01 15:26:52
494	7	Xã Bảo Nhai	02890	2026-06-01 15:26:52	2026-06-01 15:26:52
495	7	Xã Cốc Lầu	02896	2026-06-01 15:26:52	2026-06-01 15:26:52
496	7	Xã Phong Hải	02902	2026-06-01 15:26:52	2026-06-01 15:26:52
497	7	Xã Bảo Thắng	02905	2026-06-01 15:26:52	2026-06-01 15:26:52
498	7	Xã Tằng Loỏng	02908	2026-06-01 15:26:52	2026-06-01 15:26:52
499	7	Xã Gia Phú	02923	2026-06-01 15:26:52	2026-06-01 15:26:52
500	7	Xã Xuân Quang	02926	2026-06-01 15:26:52	2026-06-01 15:26:52
501	7	Xã Bảo Yên	02947	2026-06-01 15:26:52	2026-06-01 15:26:52
502	7	Xã Nghĩa Đô	02953	2026-06-01 15:26:52	2026-06-01 15:26:52
503	7	Xã Xuân Hòa	02962	2026-06-01 15:26:52	2026-06-01 15:26:52
504	7	Xã Thượng Hà	02968	2026-06-01 15:26:52	2026-06-01 15:26:52
505	7	Xã Bảo Hà	02989	2026-06-01 15:26:52	2026-06-01 15:26:52
506	7	Xã Phúc Khánh	02998	2026-06-01 15:26:52	2026-06-01 15:26:52
507	7	Xã Ngũ Chỉ Sơn	03004	2026-06-01 15:26:52	2026-06-01 15:26:52
508	7	Xã Tả Phìn	03013	2026-06-01 15:26:52	2026-06-01 15:26:52
509	7	Xã Tả Van	03037	2026-06-01 15:26:52	2026-06-01 15:26:52
510	7	Xã Mường Bo	03043	2026-06-01 15:26:52	2026-06-01 15:26:52
511	7	Xã Bản Hồ	03046	2026-06-01 15:26:52	2026-06-01 15:26:52
512	7	Xã Võ Lao	03061	2026-06-01 15:26:52	2026-06-01 15:26:52
513	7	Xã Nậm Chày	03076	2026-06-01 15:26:52	2026-06-01 15:26:52
514	7	Xã Văn Bàn	03082	2026-06-01 15:26:52	2026-06-01 15:26:52
515	7	Xã Nậm Xé	03085	2026-06-01 15:26:52	2026-06-01 15:26:52
516	7	Xã Chiềng Ken	03091	2026-06-01 15:26:52	2026-06-01 15:26:52
517	7	Xã Khánh Yên	03103	2026-06-01 15:26:52	2026-06-01 15:26:52
518	7	Xã Dương Quỳ	03106	2026-06-01 15:26:52	2026-06-01 15:26:52
519	7	Xã Minh Lương	03121	2026-06-01 15:26:52	2026-06-01 15:26:52
520	7	Xã Lục Yên	04303	2026-06-01 15:26:52	2026-06-01 15:26:52
521	7	Xã Lâm Thượng	04309	2026-06-01 15:26:52	2026-06-01 15:26:52
522	7	Xã Tân Lĩnh	04336	2026-06-01 15:26:52	2026-06-01 15:26:52
523	7	Xã Khánh Hòa	04342	2026-06-01 15:26:52	2026-06-01 15:26:52
524	7	Xã Mường Lai	04345	2026-06-01 15:26:52	2026-06-01 15:26:52
525	7	Xã Phúc Lợi	04363	2026-06-01 15:26:52	2026-06-01 15:26:52
526	7	Xã Mậu A	04375	2026-06-01 15:26:52	2026-06-01 15:26:52
527	7	Xã Lâm Giang	04381	2026-06-01 15:26:52	2026-06-01 15:26:52
528	7	Xã Châu Quế	04387	2026-06-01 15:26:52	2026-06-01 15:26:52
529	7	Xã Đông Cuông	04399	2026-06-01 15:26:52	2026-06-01 15:26:52
530	7	Xã Phong Dụ Hạ	04402	2026-06-01 15:26:52	2026-06-01 15:26:52
531	7	Xã Phong Dụ Thượng	04423	2026-06-01 15:26:52	2026-06-01 15:26:52
532	7	Xã Tân Hợp	04429	2026-06-01 15:26:52	2026-06-01 15:26:52
533	7	Xã Xuân Ái	04441	2026-06-01 15:26:52	2026-06-01 15:26:52
534	7	Xã Mỏ Vàng	04450	2026-06-01 15:26:52	2026-06-01 15:26:52
535	7	Xã Mù Cang Chải	04456	2026-06-01 15:26:52	2026-06-01 15:26:52
536	7	Xã Nậm Có	04462	2026-06-01 15:26:52	2026-06-01 15:26:52
537	7	Xã Khao Mang	04465	2026-06-01 15:26:52	2026-06-01 15:26:52
538	7	Xã Lao Chải	04474	2026-06-01 15:26:52	2026-06-01 15:26:52
539	7	Xã Chế Tạo	04489	2026-06-01 15:26:52	2026-06-01 15:26:52
540	7	Xã Púng Luông	04492	2026-06-01 15:26:52	2026-06-01 15:26:52
541	7	Xã Trấn Yên	04498	2026-06-01 15:26:52	2026-06-01 15:26:52
542	7	Xã Quy Mông	04531	2026-06-01 15:26:52	2026-06-01 15:26:52
543	7	Xã Lương Thịnh	04537	2026-06-01 15:26:52	2026-06-01 15:26:52
544	7	Xã Việt Hồng	04564	2026-06-01 15:26:52	2026-06-01 15:26:52
545	7	Xã Hưng Khánh	04576	2026-06-01 15:26:52	2026-06-01 15:26:52
546	7	Xã Hạnh Phúc	04585	2026-06-01 15:26:52	2026-06-01 15:26:52
547	7	Xã Tà Xi Láng	04603	2026-06-01 15:26:52	2026-06-01 15:26:52
548	7	Xã Trạm Tấu	04606	2026-06-01 15:26:52	2026-06-01 15:26:52
549	7	Xã Phình Hồ	04609	2026-06-01 15:26:52	2026-06-01 15:26:52
550	7	Xã Tú Lệ	04630	2026-06-01 15:26:52	2026-06-01 15:26:52
551	7	Xã Gia Hội	04636	2026-06-01 15:26:52	2026-06-01 15:26:52
552	7	Xã Sơn Lương	04651	2026-06-01 15:26:52	2026-06-01 15:26:52
553	7	Xã Liên Sơn	04660	2026-06-01 15:26:52	2026-06-01 15:26:52
554	7	Xã Văn Chấn	04672	2026-06-01 15:26:52	2026-06-01 15:26:52
555	7	Xã Cát Thịnh	04693	2026-06-01 15:26:52	2026-06-01 15:26:52
556	7	Xã Chấn Thịnh	04699	2026-06-01 15:26:52	2026-06-01 15:26:52
557	7	Xã Thượng Bằng La	04705	2026-06-01 15:26:52	2026-06-01 15:26:52
558	7	Xã Nghĩa Tâm	04711	2026-06-01 15:26:52	2026-06-01 15:26:52
559	7	Xã Yên Bình	04714	2026-06-01 15:26:52	2026-06-01 15:26:52
560	7	Xã Thác Bà	04717	2026-06-01 15:26:52	2026-06-01 15:26:52
561	7	Xã Cảm Nhân	04726	2026-06-01 15:26:52	2026-06-01 15:26:52
562	7	Xã Yên Thành	04744	2026-06-01 15:26:52	2026-06-01 15:26:52
563	7	Xã Bảo Ái	04750	2026-06-01 15:26:52	2026-06-01 15:26:52
564	8	Phường Đức Xuân	01840	2026-06-01 15:26:52	2026-06-01 15:26:52
565	8	Phường Bắc Kạn	01843	2026-06-01 15:26:52	2026-06-01 15:26:52
566	8	Phường Phan Đình Phùng	05443	2026-06-01 15:26:52	2026-06-01 15:26:52
567	8	Phường Quyết Thắng	05455	2026-06-01 15:26:52	2026-06-01 15:26:52
568	8	Phường Gia Sàng	05467	2026-06-01 15:26:52	2026-06-01 15:26:52
569	8	Phường Quan Triều	05482	2026-06-01 15:26:52	2026-06-01 15:26:52
570	8	Phường Tích Lương	05500	2026-06-01 15:26:52	2026-06-01 15:26:52
571	8	Phường Sông Công	05518	2026-06-01 15:26:52	2026-06-01 15:26:52
572	8	Phường Bách Quang	05528	2026-06-01 15:26:52	2026-06-01 15:26:52
573	8	Phường Bá Xuyên	05533	2026-06-01 15:26:52	2026-06-01 15:26:52
574	8	Phường Linh Sơn	05710	2026-06-01 15:26:52	2026-06-01 15:26:52
575	8	Phường Phúc Thuận	05857	2026-06-01 15:26:52	2026-06-01 15:26:52
576	8	Phường Phổ Yên	05860	2026-06-01 15:26:52	2026-06-01 15:26:52
577	8	Phường Vạn Xuân	05890	2026-06-01 15:26:52	2026-06-01 15:26:52
578	8	Phường Trung Thành	05899	2026-06-01 15:26:52	2026-06-01 15:26:52
579	8	Xã Phong Quang	01849	2026-06-01 15:26:52	2026-06-01 15:26:52
580	8	Xã Bằng Thành	01864	2026-06-01 15:26:52	2026-06-01 15:26:52
581	8	Xã Cao Minh	01879	2026-06-01 15:26:52	2026-06-01 15:26:52
582	8	Xã Nghiên Loan	01882	2026-06-01 15:26:52	2026-06-01 15:26:52
583	8	Xã Phúc Lộc	01894	2026-06-01 15:26:52	2026-06-01 15:26:52
584	8	Xã Ba Bể	01906	2026-06-01 15:26:52	2026-06-01 15:26:52
585	8	Xã Chợ Rã	01912	2026-06-01 15:26:52	2026-06-01 15:26:52
586	8	Xã Thượng Minh	01921	2026-06-01 15:26:52	2026-06-01 15:26:52
587	8	Xã Đồng Phúc	01933	2026-06-01 15:26:52	2026-06-01 15:26:52
588	8	Xã Nà Phặc	01936	2026-06-01 15:26:52	2026-06-01 15:26:52
589	8	Xã Bằng Vân	01942	2026-06-01 15:26:52	2026-06-01 15:26:52
590	8	Xã Ngân Sơn	01954	2026-06-01 15:26:52	2026-06-01 15:26:52
591	8	Xã Thượng Quan	01957	2026-06-01 15:26:52	2026-06-01 15:26:52
592	8	Xã Hiệp Lực	01960	2026-06-01 15:26:52	2026-06-01 15:26:52
593	8	Xã Phủ Thông	01969	2026-06-01 15:26:52	2026-06-01 15:26:52
594	8	Xã Vĩnh Thông	01981	2026-06-01 15:26:52	2026-06-01 15:26:52
595	8	Xã Cẩm Giàng	02008	2026-06-01 15:26:52	2026-06-01 15:26:52
596	8	Xã Bạch Thông	02014	2026-06-01 15:26:52	2026-06-01 15:26:52
597	8	Xã Chợ Đồn	02020	2026-06-01 15:26:52	2026-06-01 15:26:52
598	8	Xã Nam Cường	02026	2026-06-01 15:26:52	2026-06-01 15:26:52
599	8	Xã Quảng Bạch	02038	2026-06-01 15:26:52	2026-06-01 15:26:52
600	8	Xã Yên Thịnh	02044	2026-06-01 15:26:52	2026-06-01 15:26:52
601	8	Xã Nghĩa Tá	02071	2026-06-01 15:26:52	2026-06-01 15:26:52
602	8	Xã Yên Phong	02083	2026-06-01 15:26:52	2026-06-01 15:26:52
603	8	Xã Chợ Mới	02086	2026-06-01 15:26:52	2026-06-01 15:26:52
604	8	Xã Thanh Mai	02101	2026-06-01 15:26:52	2026-06-01 15:26:52
605	8	Xã Tân Kỳ	02104	2026-06-01 15:26:52	2026-06-01 15:26:52
606	8	Xã Thanh Thịnh	02107	2026-06-01 15:26:52	2026-06-01 15:26:52
607	8	Xã Yên Bình	02116	2026-06-01 15:26:52	2026-06-01 15:26:52
608	8	Xã Văn Lang	02143	2026-06-01 15:26:52	2026-06-01 15:26:52
609	8	Xã Cường Lợi	02152	2026-06-01 15:26:52	2026-06-01 15:26:52
610	8	Xã Na Rì	02155	2026-06-01 15:26:52	2026-06-01 15:26:52
611	8	Xã Trần Phú	02176	2026-06-01 15:26:52	2026-06-01 15:26:52
612	8	Xã Côn Minh	02185	2026-06-01 15:26:52	2026-06-01 15:26:52
613	8	Xã Xuân Dương	02191	2026-06-01 15:26:52	2026-06-01 15:26:52
614	8	Xã Đại Phúc	05488	2026-06-01 15:26:52	2026-06-01 15:26:52
615	8	Xã Tân Cương	05503	2026-06-01 15:26:52	2026-06-01 15:26:52
616	8	Xã Lam Vỹ	05542	2026-06-01 15:26:52	2026-06-01 15:26:52
617	8	Xã Kim Phượng	05551	2026-06-01 15:26:52	2026-06-01 15:26:52
618	8	Xã Phượng Tiến	05563	2026-06-01 15:26:52	2026-06-01 15:26:52
619	8	Xã Định Hóa	05569	2026-06-01 15:26:52	2026-06-01 15:26:52
620	8	Xã Trung Hội	05581	2026-06-01 15:26:52	2026-06-01 15:26:52
621	8	Xã Bình Yên	05587	2026-06-01 15:26:52	2026-06-01 15:26:52
622	8	Xã Phú Đình	05602	2026-06-01 15:26:52	2026-06-01 15:26:52
623	8	Xã Bình Thành	05605	2026-06-01 15:26:52	2026-06-01 15:26:52
624	8	Xã Phú Lương	05611	2026-06-01 15:26:52	2026-06-01 15:26:52
625	8	Xã Yên Trạch	05620	2026-06-01 15:26:52	2026-06-01 15:26:52
626	8	Xã Hợp Thành	05632	2026-06-01 15:26:52	2026-06-01 15:26:52
627	8	Xã Vô Tranh	05641	2026-06-01 15:26:52	2026-06-01 15:26:52
628	8	Xã Trại Cau	05662	2026-06-01 15:26:52	2026-06-01 15:26:52
629	8	Xã Văn Lăng	05665	2026-06-01 15:26:52	2026-06-01 15:26:52
630	8	Xã Quang Sơn	05674	2026-06-01 15:26:52	2026-06-01 15:26:52
631	8	Xã Văn Hán	05680	2026-06-01 15:26:52	2026-06-01 15:26:52
632	8	Xã Đồng Hỷ	05692	2026-06-01 15:26:52	2026-06-01 15:26:52
633	8	Xã Nam Hòa	05707	2026-06-01 15:26:52	2026-06-01 15:26:52
634	8	Xã Võ Nhai	05716	2026-06-01 15:26:52	2026-06-01 15:26:52
635	8	Xã Sảng Mộc	05719	2026-06-01 15:26:52	2026-06-01 15:26:52
636	8	Xã Nghinh Tường	05722	2026-06-01 15:26:52	2026-06-01 15:26:52
637	8	Xã Thần Sa	05725	2026-06-01 15:26:52	2026-06-01 15:26:52
638	8	Xã La Hiên	05740	2026-06-01 15:26:52	2026-06-01 15:26:52
639	8	Xã Tràng Xá	05746	2026-06-01 15:26:52	2026-06-01 15:26:52
640	8	Xã Dân Tiến	05755	2026-06-01 15:26:52	2026-06-01 15:26:52
641	8	Xã Phú Xuyên	05773	2026-06-01 15:26:52	2026-06-01 15:26:52
642	8	Xã Đức Lương	05776	2026-06-01 15:26:52	2026-06-01 15:26:52
643	8	Xã Phú Lạc	05788	2026-06-01 15:26:52	2026-06-01 15:26:52
644	8	Xã Phú Thịnh	05800	2026-06-01 15:26:52	2026-06-01 15:26:52
645	8	Xã An Khánh	05809	2026-06-01 15:26:52	2026-06-01 15:26:52
646	8	Xã La Bằng	05818	2026-06-01 15:26:52	2026-06-01 15:26:52
647	8	Xã Đại Từ	05830	2026-06-01 15:26:52	2026-06-01 15:26:52
648	8	Xã Vạn Phú	05845	2026-06-01 15:26:52	2026-06-01 15:26:52
649	8	Xã Quân Chu	05851	2026-06-01 15:26:52	2026-06-01 15:26:52
650	8	Xã Thành Công	05881	2026-06-01 15:26:52	2026-06-01 15:26:52
651	8	Xã Phú Bình	05908	2026-06-01 15:26:52	2026-06-01 15:26:52
652	8	Xã Tân Khánh	05917	2026-06-01 15:26:52	2026-06-01 15:26:52
653	8	Xã Tân Thành	05923	2026-06-01 15:26:52	2026-06-01 15:26:52
654	8	Xã Điềm Thụy	05941	2026-06-01 15:26:52	2026-06-01 15:26:52
655	8	Xã Kha Sơn	05953	2026-06-01 15:26:52	2026-06-01 15:26:52
656	9	Phường Đông Kinh	05977	2026-06-01 15:26:52	2026-06-01 15:26:52
657	9	Phường Lương Văn Tri	05983	2026-06-01 15:26:52	2026-06-01 15:26:52
658	9	Phường Tam Thanh	05986	2026-06-01 15:26:52	2026-06-01 15:26:52
659	9	Phường Kỳ Lừa	06187	2026-06-01 15:26:52	2026-06-01 15:26:52
660	9	Xã Đoàn Kết	06001	2026-06-01 15:26:52	2026-06-01 15:26:52
661	9	Xã Quốc Khánh	06004	2026-06-01 15:26:52	2026-06-01 15:26:52
662	9	Xã Tân Tiến	06019	2026-06-01 15:26:52	2026-06-01 15:26:52
663	9	Xã Kháng Chiến	06037	2026-06-01 15:26:52	2026-06-01 15:26:52
664	9	Xã Thất Khê	06040	2026-06-01 15:26:52	2026-06-01 15:26:52
665	9	Xã Tràng Định	06046	2026-06-01 15:26:52	2026-06-01 15:26:52
666	9	Xã Quốc Việt	06058	2026-06-01 15:26:52	2026-06-01 15:26:52
667	9	Xã Hoa Thám	06073	2026-06-01 15:26:52	2026-06-01 15:26:52
668	9	Xã Quý Hòa	06076	2026-06-01 15:26:52	2026-06-01 15:26:52
669	9	Xã Hồng Phong	06079	2026-06-01 15:26:52	2026-06-01 15:26:52
670	9	Xã Thiện Hòa	06085	2026-06-01 15:26:52	2026-06-01 15:26:52
671	9	Xã Thiện Thuật	06091	2026-06-01 15:26:52	2026-06-01 15:26:52
672	9	Xã Thiện Long	06103	2026-06-01 15:26:53	2026-06-01 15:26:53
673	9	Xã Bình Gia	06112	2026-06-01 15:26:53	2026-06-01 15:26:53
674	9	Xã Tân Văn	06115	2026-06-01 15:26:53	2026-06-01 15:26:53
675	9	Xã Na Sầm	06124	2026-06-01 15:26:53	2026-06-01 15:26:53
676	9	Xã Thụy Hùng	06148	2026-06-01 15:26:53	2026-06-01 15:26:53
677	9	Xã Hội Hoan	06151	2026-06-01 15:26:53	2026-06-01 15:26:53
678	9	Xã Văn Lãng	06154	2026-06-01 15:26:53	2026-06-01 15:26:53
679	9	Xã Hoàng Văn Thụ	06172	2026-06-01 15:26:53	2026-06-01 15:26:53
680	9	Xã Đồng Đăng	06184	2026-06-01 15:26:53	2026-06-01 15:26:53
681	9	Xã Ba Sơn	06196	2026-06-01 15:26:53	2026-06-01 15:26:53
682	9	Xã Cao Lộc	06211	2026-06-01 15:26:53	2026-06-01 15:26:53
683	9	Xã Công Sơn	06220	2026-06-01 15:26:53	2026-06-01 15:26:53
684	9	Xã Văn Quan	06253	2026-06-01 15:26:53	2026-06-01 15:26:53
685	9	Xã Điềm He	06280	2026-06-01 15:26:53	2026-06-01 15:26:53
686	9	Xã Khánh Khê	06286	2026-06-01 15:26:53	2026-06-01 15:26:53
687	9	Xã Yên Phúc	06298	2026-06-01 15:26:53	2026-06-01 15:26:53
688	9	Xã Tri Lễ	06313	2026-06-01 15:26:53	2026-06-01 15:26:53
689	9	Xã Tân Đoàn	06316	2026-06-01 15:26:53	2026-06-01 15:26:53
690	9	Xã Bắc Sơn	06325	2026-06-01 15:26:53	2026-06-01 15:26:53
691	9	Xã Tân Tri	06337	2026-06-01 15:26:53	2026-06-01 15:26:53
692	9	Xã Hưng Vũ	06349	2026-06-01 15:26:53	2026-06-01 15:26:53
693	9	Xã Vũ Lễ	06364	2026-06-01 15:26:53	2026-06-01 15:26:53
694	9	Xã Vũ Lãng	06367	2026-06-01 15:26:53	2026-06-01 15:26:53
695	9	Xã Nhất Hòa	06376	2026-06-01 15:26:53	2026-06-01 15:26:53
696	9	Xã Hữu Lũng	06385	2026-06-01 15:26:53	2026-06-01 15:26:53
697	9	Xã Yên Bình	06391	2026-06-01 15:26:53	2026-06-01 15:26:53
698	9	Xã Hữu Liên	06400	2026-06-01 15:26:53	2026-06-01 15:26:53
699	9	Xã Vân Nham	06415	2026-06-01 15:26:53	2026-06-01 15:26:53
700	9	Xã Cai Kinh	06427	2026-06-01 15:26:53	2026-06-01 15:26:53
701	9	Xã Thiện Tân	06436	2026-06-01 15:26:53	2026-06-01 15:26:53
702	9	Xã Tân Thành	06445	2026-06-01 15:26:53	2026-06-01 15:26:53
703	9	Xã Tuấn Sơn	06457	2026-06-01 15:26:53	2026-06-01 15:26:53
704	9	Xã Chi Lăng	06463	2026-06-01 15:26:53	2026-06-01 15:26:53
705	9	Xã Bằng Mạc	06475	2026-06-01 15:26:53	2026-06-01 15:26:53
706	9	Xã Chiến Thắng	06481	2026-06-01 15:26:53	2026-06-01 15:26:53
707	9	Xã Nhân Lý	06496	2026-06-01 15:26:53	2026-06-01 15:26:53
708	9	Xã Vạn Linh	06505	2026-06-01 15:26:53	2026-06-01 15:26:53
709	9	Xã Quan Sơn	06517	2026-06-01 15:26:53	2026-06-01 15:26:53
710	9	Xã Na Dương	06526	2026-06-01 15:26:53	2026-06-01 15:26:53
711	9	Xã Lộc Bình	06529	2026-06-01 15:26:53	2026-06-01 15:26:53
712	9	Xã Mẫu Sơn	06541	2026-06-01 15:26:53	2026-06-01 15:26:53
713	9	Xã Khuất Xá	06565	2026-06-01 15:26:53	2026-06-01 15:26:53
714	9	Xã Thống Nhất	06577	2026-06-01 15:26:53	2026-06-01 15:26:53
715	9	Xã Lợi Bác	06601	2026-06-01 15:26:53	2026-06-01 15:26:53
716	9	Xã Xuân Dương	06607	2026-06-01 15:26:53	2026-06-01 15:26:53
717	9	Xã Đình Lập	06613	2026-06-01 15:26:53	2026-06-01 15:26:53
718	9	Xã Thái Bình	06616	2026-06-01 15:26:53	2026-06-01 15:26:53
719	9	Xã Kiên Mộc	06625	2026-06-01 15:26:53	2026-06-01 15:26:53
720	9	Xã Châu Sơn	06637	2026-06-01 15:26:53	2026-06-01 15:26:53
721	10	Phường Hà Tu	06652	2026-06-01 15:26:53	2026-06-01 15:26:53
722	10	Phường Cao Xanh	06658	2026-06-01 15:26:53	2026-06-01 15:26:53
723	10	Phường Việt Hưng	06661	2026-06-01 15:26:53	2026-06-01 15:26:53
724	10	Phường Bãi Cháy	06673	2026-06-01 15:26:53	2026-06-01 15:26:53
725	10	Phường Hà Lầm	06676	2026-06-01 15:26:53	2026-06-01 15:26:53
726	10	Phường Hồng Gai	06685	2026-06-01 15:26:53	2026-06-01 15:26:53
727	10	Phường Hạ Long	06688	2026-06-01 15:26:53	2026-06-01 15:26:53
728	10	Phường Tuần Châu	06706	2026-06-01 15:26:53	2026-06-01 15:26:53
729	10	Phường Móng Cái 2	06709	2026-06-01 15:26:53	2026-06-01 15:26:53
730	10	Phường Móng Cái 1	06712	2026-06-01 15:26:53	2026-06-01 15:26:53
731	10	Phường Móng Cái 3	06736	2026-06-01 15:26:53	2026-06-01 15:26:53
732	10	Phường Mông Dương	06760	2026-06-01 15:26:53	2026-06-01 15:26:53
733	10	Phường Quang Hanh	06778	2026-06-01 15:26:53	2026-06-01 15:26:53
734	10	Phường Cửa Ông	06781	2026-06-01 15:26:53	2026-06-01 15:26:53
735	10	Phường Cẩm Phả	06793	2026-06-01 15:26:53	2026-06-01 15:26:53
736	10	Phường Uông Bí	06811	2026-06-01 15:26:53	2026-06-01 15:26:53
737	10	Phường Vàng Danh	06820	2026-06-01 15:26:53	2026-06-01 15:26:53
738	10	Phường Yên Tử	06832	2026-06-01 15:26:53	2026-06-01 15:26:53
739	10	Phường Hoành Bồ	07030	2026-06-01 15:26:53	2026-06-01 15:26:53
740	10	Phường Mạo Khê	07069	2026-06-01 15:26:53	2026-06-01 15:26:53
741	10	Phường Bình Khê	07081	2026-06-01 15:26:53	2026-06-01 15:26:53
742	10	Phường An Sinh	07090	2026-06-01 15:26:53	2026-06-01 15:26:53
743	10	Phường Đông Triều	07093	2026-06-01 15:26:53	2026-06-01 15:26:53
744	10	Phường Hoàng Quế	07114	2026-06-01 15:26:53	2026-06-01 15:26:53
745	10	Phường Quảng Yên	07132	2026-06-01 15:26:53	2026-06-01 15:26:53
746	10	Phường Đông Mai	07135	2026-06-01 15:26:53	2026-06-01 15:26:53
747	10	Phường Hiệp Hòa	07147	2026-06-01 15:26:53	2026-06-01 15:26:53
748	10	Phường Hà An	07168	2026-06-01 15:26:53	2026-06-01 15:26:53
749	10	Phường Liên Hòa	07180	2026-06-01 15:26:53	2026-06-01 15:26:53
750	10	Phường Phong Cốc	07183	2026-06-01 15:26:53	2026-06-01 15:26:53
751	10	Xã Hải Sơn	06724	2026-06-01 15:26:53	2026-06-01 15:26:53
752	10	Xã Hải Ninh	06733	2026-06-01 15:26:53	2026-06-01 15:26:53
753	10	Xã Vĩnh Thực	06757	2026-06-01 15:26:53	2026-06-01 15:26:53
754	10	Xã Hải Hòa	06799	2026-06-01 15:26:53	2026-06-01 15:26:53
755	10	Xã Bình Liêu	06838	2026-06-01 15:26:53	2026-06-01 15:26:53
756	10	Xã Hoành Mô	06841	2026-06-01 15:26:53	2026-06-01 15:26:53
757	10	Xã Lục Hồn	06856	2026-06-01 15:26:53	2026-06-01 15:26:53
758	10	Xã Tiên Yên	06862	2026-06-01 15:26:53	2026-06-01 15:26:53
759	10	Xã Điền Xá	06874	2026-06-01 15:26:53	2026-06-01 15:26:53
760	10	Xã Đông Ngũ	06877	2026-06-01 15:26:53	2026-06-01 15:26:53
761	10	Xã Hải Lạng	06886	2026-06-01 15:26:53	2026-06-01 15:26:53
762	10	Xã Đầm Hà	06895	2026-06-01 15:26:53	2026-06-01 15:26:53
763	10	Xã Quảng Tân	06913	2026-06-01 15:26:53	2026-06-01 15:26:53
764	10	Xã Quảng Hà	06922	2026-06-01 15:26:53	2026-06-01 15:26:53
765	10	Xã Quảng Đức	06931	2026-06-01 15:26:53	2026-06-01 15:26:53
766	10	Xã Đường Hoa	06946	2026-06-01 15:26:53	2026-06-01 15:26:53
767	10	Xã Cái Chiên	06967	2026-06-01 15:26:53	2026-06-01 15:26:53
768	10	Xã Ba Chẽ	06978	2026-06-01 15:26:53	2026-06-01 15:26:53
769	10	Xã Kỳ Thượng	06979	2026-06-01 15:26:53	2026-06-01 15:26:53
770	10	Xã Lương Minh	06985	2026-06-01 15:26:53	2026-06-01 15:26:53
771	10	Xã Quảng La	07054	2026-06-01 15:26:53	2026-06-01 15:26:53
772	10	Xã Thống Nhất	07060	2026-06-01 15:26:53	2026-06-01 15:26:53
773	10	Đặc khu Vân Đồn	06994	2026-06-01 15:26:53	2026-06-01 15:26:53
774	10	Đặc khu Cô Tô	07192	2026-06-01 15:26:53	2026-06-01 15:26:53
775	11	Phường Bắc Giang	07210	2026-06-01 15:26:53	2026-06-01 15:26:53
776	11	Phường Đa Mai	07228	2026-06-01 15:26:53	2026-06-01 15:26:53
777	11	Phường Chũ	07525	2026-06-01 15:26:53	2026-06-01 15:26:53
778	11	Phường Phượng Sơn	07612	2026-06-01 15:26:53	2026-06-01 15:26:53
779	11	Phường Yên Dũng	07681	2026-06-01 15:26:53	2026-06-01 15:26:53
780	11	Phường Tân An	07682	2026-06-01 15:26:53	2026-06-01 15:26:53
781	11	Phường Tiền Phong	07696	2026-06-01 15:26:53	2026-06-01 15:26:53
782	11	Phường Tân Tiến	07699	2026-06-01 15:26:53	2026-06-01 15:26:53
783	11	Phường Cảnh Thụy	07738	2026-06-01 15:26:53	2026-06-01 15:26:53
784	11	Phường Tự Lạn	07774	2026-06-01 15:26:53	2026-06-01 15:26:53
785	11	Phường Việt Yên	07777	2026-06-01 15:26:53	2026-06-01 15:26:53
786	11	Phường Nếnh	07795	2026-06-01 15:26:53	2026-06-01 15:26:53
787	11	Phường Vân Hà	07798	2026-06-01 15:26:53	2026-06-01 15:26:53
788	11	Phường Vũ Ninh	09169	2026-06-01 15:26:53	2026-06-01 15:26:53
789	11	Phường Kinh Bắc	09187	2026-06-01 15:26:53	2026-06-01 15:26:53
790	11	Phường Võ Cường	09190	2026-06-01 15:26:53	2026-06-01 15:26:53
791	11	Phường Quế Võ	09247	2026-06-01 15:26:53	2026-06-01 15:26:53
792	11	Phường Nhân Hòa	09253	2026-06-01 15:26:53	2026-06-01 15:26:53
793	11	Phường Phương Liễu	09265	2026-06-01 15:26:53	2026-06-01 15:26:53
794	11	Phường Nam Sơn	09286	2026-06-01 15:26:53	2026-06-01 15:26:53
795	11	Phường Bồng Lai	09295	2026-06-01 15:26:53	2026-06-01 15:26:53
796	11	Phường Đào Viên	09301	2026-06-01 15:26:53	2026-06-01 15:26:53
797	11	Phường Hạp Lĩnh	09325	2026-06-01 15:26:53	2026-06-01 15:26:53
798	11	Phường Từ Sơn	09367	2026-06-01 15:26:53	2026-06-01 15:26:53
799	11	Phường Tam Sơn	09370	2026-06-01 15:26:53	2026-06-01 15:26:53
800	11	Phường Phù Khê	09379	2026-06-01 15:26:53	2026-06-01 15:26:53
801	11	Phường Đồng Nguyên	09385	2026-06-01 15:26:53	2026-06-01 15:26:53
802	11	Phường Thuận Thành	09400	2026-06-01 15:26:53	2026-06-01 15:26:53
803	11	Phường Mão Điền	09409	2026-06-01 15:26:53	2026-06-01 15:26:53
804	11	Phường Trí Quả	09427	2026-06-01 15:26:53	2026-06-01 15:26:53
805	11	Phường Trạm Lộ	09430	2026-06-01 15:26:53	2026-06-01 15:26:53
806	11	Phường Song Liễu	09433	2026-06-01 15:26:53	2026-06-01 15:26:53
807	11	Phường Ninh Xá	09445	2026-06-01 15:26:53	2026-06-01 15:26:53
808	11	Xã Xuân Lương	07246	2026-06-01 15:26:53	2026-06-01 15:26:53
809	11	Xã Tam Tiến	07264	2026-06-01 15:26:53	2026-06-01 15:26:53
810	11	Xã Đồng Kỳ	07282	2026-06-01 15:26:53	2026-06-01 15:26:53
811	11	Xã Yên Thế	07288	2026-06-01 15:26:53	2026-06-01 15:26:53
812	11	Xã Bố Hạ	07294	2026-06-01 15:26:53	2026-06-01 15:26:53
813	11	Xã Nhã Nam	07306	2026-06-01 15:26:53	2026-06-01 15:26:53
814	11	Xã Phúc Hòa	07330	2026-06-01 15:26:53	2026-06-01 15:26:53
815	11	Xã Quang Trung	07333	2026-06-01 15:26:53	2026-06-01 15:26:53
816	11	Xã Tân Yên	07339	2026-06-01 15:26:53	2026-06-01 15:26:53
817	11	Xã Ngọc Thiện	07351	2026-06-01 15:26:53	2026-06-01 15:26:53
818	11	Xã Lạng Giang	07375	2026-06-01 15:26:53	2026-06-01 15:26:53
819	11	Xã Tiên Lục	07381	2026-06-01 15:26:53	2026-06-01 15:26:53
820	11	Xã Kép	07399	2026-06-01 15:26:53	2026-06-01 15:26:53
821	11	Xã Mỹ Thái	07420	2026-06-01 15:26:53	2026-06-01 15:26:53
822	11	Xã Tân Dĩnh	07432	2026-06-01 15:26:53	2026-06-01 15:26:53
823	11	Xã Lục Nam	07444	2026-06-01 15:26:53	2026-06-01 15:26:53
824	11	Xã Đông Phú	07450	2026-06-01 15:26:53	2026-06-01 15:26:53
825	11	Xã Bảo Đài	07462	2026-06-01 15:26:53	2026-06-01 15:26:53
826	11	Xã Nghĩa Phương	07486	2026-06-01 15:26:53	2026-06-01 15:26:53
827	11	Xã Trường Sơn	07489	2026-06-01 15:26:53	2026-06-01 15:26:53
828	11	Xã Lục Sơn	07492	2026-06-01 15:26:53	2026-06-01 15:26:53
829	11	Xã Bắc Lũng	07498	2026-06-01 15:26:53	2026-06-01 15:26:53
830	11	Xã Cẩm Lý	07519	2026-06-01 15:26:53	2026-06-01 15:26:53
831	11	Xã Tân Sơn	07531	2026-06-01 15:26:53	2026-06-01 15:26:53
832	11	Xã Sa Lý	07534	2026-06-01 15:26:53	2026-06-01 15:26:53
833	11	Xã Biên Sơn	07537	2026-06-01 15:26:53	2026-06-01 15:26:53
834	11	Xã Sơn Hải	07543	2026-06-01 15:26:53	2026-06-01 15:26:53
835	11	Xã Kiên Lao	07552	2026-06-01 15:26:53	2026-06-01 15:26:53
836	11	Xã Biển Động	07573	2026-06-01 15:26:53	2026-06-01 15:26:53
837	11	Xã Lục Ngạn	07582	2026-06-01 15:26:53	2026-06-01 15:26:53
838	11	Xã Đèo Gia	07594	2026-06-01 15:26:53	2026-06-01 15:26:53
839	11	Xã Nam Dương	07603	2026-06-01 15:26:53	2026-06-01 15:26:53
840	11	Xã Sơn Động	07615	2026-06-01 15:26:53	2026-06-01 15:26:53
841	11	Xã Tây Yên Tử	07616	2026-06-01 15:26:53	2026-06-01 15:26:53
842	11	Xã Vân Sơn	07621	2026-06-01 15:26:53	2026-06-01 15:26:53
843	11	Xã Đại Sơn	07627	2026-06-01 15:26:53	2026-06-01 15:26:53
844	11	Xã Yên Định	07642	2026-06-01 15:26:53	2026-06-01 15:26:53
845	11	Xã An Lạc	07654	2026-06-01 15:26:53	2026-06-01 15:26:53
846	11	Xã Tuấn Đạo	07663	2026-06-01 15:26:53	2026-06-01 15:26:53
847	11	Xã Dương Hưu	07672	2026-06-01 15:26:53	2026-06-01 15:26:53
848	11	Xã Đồng Việt	07735	2026-06-01 15:26:53	2026-06-01 15:26:53
849	11	Xã Hoàng Vân	07822	2026-06-01 15:26:53	2026-06-01 15:26:53
850	11	Xã Hiệp Hòa	07840	2026-06-01 15:26:53	2026-06-01 15:26:53
851	11	Xã Hợp Thịnh	07864	2026-06-01 15:26:53	2026-06-01 15:26:53
852	11	Xã Xuân Cẩm	07870	2026-06-01 15:26:53	2026-06-01 15:26:53
853	11	Xã Yên Phong	09193	2026-06-01 15:26:53	2026-06-01 15:26:53
854	11	Xã Tam Giang	09202	2026-06-01 15:26:53	2026-06-01 15:26:53
855	11	Xã Yên Trung	09205	2026-06-01 15:26:53	2026-06-01 15:26:53
856	11	Xã Tam Đa	09208	2026-06-01 15:26:53	2026-06-01 15:26:53
857	11	Xã Văn Môn	09238	2026-06-01 15:26:53	2026-06-01 15:26:53
858	11	Xã Phù Lãng	09292	2026-06-01 15:26:53	2026-06-01 15:26:53
859	11	Xã Chi Lăng	09313	2026-06-01 15:26:53	2026-06-01 15:26:53
860	11	Xã Tiên Du	09319	2026-06-01 15:26:53	2026-06-01 15:26:53
861	11	Xã Liên Bão	09334	2026-06-01 15:26:53	2026-06-01 15:26:53
862	11	Xã Đại Đồng	09340	2026-06-01 15:26:53	2026-06-01 15:26:53
863	11	Xã Tân Chi	09343	2026-06-01 15:26:53	2026-06-01 15:26:53
864	11	Xã Phật Tích	09349	2026-06-01 15:26:53	2026-06-01 15:26:53
865	11	Xã Gia Bình	09454	2026-06-01 15:26:53	2026-06-01 15:26:53
866	11	Xã Cao Đức	09466	2026-06-01 15:26:53	2026-06-01 15:26:53
867	11	Xã Đại Lai	09469	2026-06-01 15:26:53	2026-06-01 15:26:53
868	11	Xã Nhân Thắng	09475	2026-06-01 15:26:53	2026-06-01 15:26:53
869	11	Xã Đông Cứu	09487	2026-06-01 15:26:53	2026-06-01 15:26:53
870	11	Xã Lương Tài	09496	2026-06-01 15:26:53	2026-06-01 15:26:53
871	11	Xã Trung Kênh	09499	2026-06-01 15:26:53	2026-06-01 15:26:53
872	11	Xã Trung Chính	09523	2026-06-01 15:26:53	2026-06-01 15:26:53
873	11	Xã Lâm Thao	09529	2026-06-01 15:26:53	2026-06-01 15:26:53
874	12	Phường Tân Hòa	04792	2026-06-01 15:26:53	2026-06-01 15:26:53
875	12	Phường Hòa Bình	04795	2026-06-01 15:26:53	2026-06-01 15:26:53
876	12	Phường Thống Nhất	04828	2026-06-01 15:26:53	2026-06-01 15:26:53
877	12	Phường Kỳ Sơn	04894	2026-06-01 15:26:53	2026-06-01 15:26:53
878	12	Phường Nông Trang	07894	2026-06-01 15:26:53	2026-06-01 15:26:53
879	12	Phường Việt Trì	07900	2026-06-01 15:26:53	2026-06-01 15:26:53
880	12	Phường Thanh Miếu	07909	2026-06-01 15:26:53	2026-06-01 15:26:53
881	12	Phường Vân Phú	07918	2026-06-01 15:26:53	2026-06-01 15:26:53
882	12	Phường Phú Thọ	07942	2026-06-01 15:26:53	2026-06-01 15:26:53
883	12	Phường Âu Cơ	07948	2026-06-01 15:26:53	2026-06-01 15:26:53
884	12	Phường Phong Châu	07954	2026-06-01 15:26:53	2026-06-01 15:26:53
885	12	Phường Vĩnh Yên	08707	2026-06-01 15:26:53	2026-06-01 15:26:53
886	12	Phường Vĩnh Phúc	08716	2026-06-01 15:26:53	2026-06-01 15:26:53
887	12	Phường Phúc Yên	08740	2026-06-01 15:26:53	2026-06-01 15:26:53
888	12	Phường Xuân Hòa	08746	2026-06-01 15:26:53	2026-06-01 15:26:53
889	12	Xã Đà Bắc	04831	2026-06-01 15:26:53	2026-06-01 15:26:53
890	12	Xã Đức Nhàn	04846	2026-06-01 15:26:53	2026-06-01 15:26:53
891	12	Xã Tân Pheo	04849	2026-06-01 15:26:53	2026-06-01 15:26:53
892	12	Xã Quy Đức	04873	2026-06-01 15:26:53	2026-06-01 15:26:53
893	12	Xã Cao Sơn	04876	2026-06-01 15:26:53	2026-06-01 15:26:53
894	12	Xã Tiền Phong	04891	2026-06-01 15:26:53	2026-06-01 15:26:53
895	12	Xã Thịnh Minh	04897	2026-06-01 15:26:53	2026-06-01 15:26:53
896	12	Xã Lương Sơn	04924	2026-06-01 15:26:53	2026-06-01 15:26:53
897	12	Xã Liên Sơn	04960	2026-06-01 15:26:53	2026-06-01 15:26:53
898	12	Xã Kim Bôi	04978	2026-06-01 15:26:53	2026-06-01 15:26:53
899	12	Xã Nật Sơn	04990	2026-06-01 15:26:53	2026-06-01 15:26:53
900	12	Xã Mường Động	05014	2026-06-01 15:26:53	2026-06-01 15:26:53
901	12	Xã Cao Dương	05047	2026-06-01 15:26:53	2026-06-01 15:26:53
902	12	Xã Hợp Kim	05068	2026-06-01 15:26:53	2026-06-01 15:26:53
903	12	Xã Dũng Tiến	05086	2026-06-01 15:26:53	2026-06-01 15:26:53
904	12	Xã Cao Phong	05089	2026-06-01 15:26:53	2026-06-01 15:26:53
905	12	Xã Thung Nai	05092	2026-06-01 15:26:53	2026-06-01 15:26:53
906	12	Xã Mường Thàng	05116	2026-06-01 15:26:53	2026-06-01 15:26:53
907	12	Xã Tân Lạc	05128	2026-06-01 15:26:53	2026-06-01 15:26:53
908	12	Xã Mường Hoa	05134	2026-06-01 15:26:53	2026-06-01 15:26:53
909	12	Xã Vân Sơn	05152	2026-06-01 15:26:53	2026-06-01 15:26:53
910	12	Xã Mường Bi	05158	2026-06-01 15:26:53	2026-06-01 15:26:53
911	12	Xã Toàn Thắng	05191	2026-06-01 15:26:53	2026-06-01 15:26:53
912	12	Xã Mai Châu	05200	2026-06-01 15:26:53	2026-06-01 15:26:53
913	12	Xã Tân Mai	05206	2026-06-01 15:26:53	2026-06-01 15:26:53
914	12	Xã Pà Cò	05212	2026-06-01 15:26:53	2026-06-01 15:26:53
915	12	Xã Bao La	05245	2026-06-01 15:26:53	2026-06-01 15:26:53
916	12	Xã Mai Hạ	05251	2026-06-01 15:26:53	2026-06-01 15:26:53
917	12	Xã Lạc Sơn	05266	2026-06-01 15:26:53	2026-06-01 15:26:53
918	12	Xã Mường Vang	05287	2026-06-01 15:26:53	2026-06-01 15:26:53
919	12	Xã Nhân Nghĩa	05290	2026-06-01 15:26:53	2026-06-01 15:26:53
920	12	Xã Thượng Cốc	05293	2026-06-01 15:26:53	2026-06-01 15:26:53
921	12	Xã Yên Phú	05305	2026-06-01 15:26:53	2026-06-01 15:26:53
922	12	Xã Quyết Thắng	05323	2026-06-01 15:26:53	2026-06-01 15:26:53
923	12	Xã Ngọc Sơn	05329	2026-06-01 15:26:53	2026-06-01 15:26:53
924	12	Xã Đại Đồng	05347	2026-06-01 15:26:53	2026-06-01 15:26:53
925	12	Xã Yên Thủy	05353	2026-06-01 15:26:53	2026-06-01 15:26:53
926	12	Xã Lạc Lương	05362	2026-06-01 15:26:53	2026-06-01 15:26:53
927	12	Xã Yên Trị	05386	2026-06-01 15:26:53	2026-06-01 15:26:53
928	12	Xã Lạc Thủy	05392	2026-06-01 15:26:53	2026-06-01 15:26:53
929	12	Xã An Nghĩa	05395	2026-06-01 15:26:53	2026-06-01 15:26:53
930	12	Xã An Bình	05425	2026-06-01 15:26:53	2026-06-01 15:26:53
931	12	Xã Đoan Hùng	07969	2026-06-01 15:26:53	2026-06-01 15:26:53
932	12	Xã Băng Luân	07996	2026-06-01 15:26:53	2026-06-01 15:26:53
933	12	Xã Chí Đám	07999	2026-06-01 15:26:53	2026-06-01 15:26:53
934	12	Xã Tây Cốc	08023	2026-06-01 15:26:53	2026-06-01 15:26:53
935	12	Xã Chân Mộng	08038	2026-06-01 15:26:53	2026-06-01 15:26:53
936	12	Xã Hạ Hòa	08053	2026-06-01 15:26:53	2026-06-01 15:26:53
937	12	Xã Đan Thượng	08071	2026-06-01 15:26:53	2026-06-01 15:26:53
938	12	Xã Hiền Lương	08110	2026-06-01 15:26:53	2026-06-01 15:26:53
939	12	Xã Yên Kỳ	08113	2026-06-01 15:26:53	2026-06-01 15:26:53
940	12	Xã Văn Lang	08134	2026-06-01 15:26:53	2026-06-01 15:26:53
941	12	Xã Vĩnh Chân	08143	2026-06-01 15:26:53	2026-06-01 15:26:53
942	12	Xã Thanh Ba	08152	2026-06-01 15:26:53	2026-06-01 15:26:53
943	12	Xã Quảng Yên	08173	2026-06-01 15:26:53	2026-06-01 15:26:53
944	12	Xã Hoàng Cương	08203	2026-06-01 15:26:53	2026-06-01 15:26:53
945	12	Xã Đông Thành	08209	2026-06-01 15:26:53	2026-06-01 15:26:53
946	12	Xã Chí Tiên	08218	2026-06-01 15:26:53	2026-06-01 15:26:53
947	12	Xã Liên Minh	08227	2026-06-01 15:26:53	2026-06-01 15:26:53
948	12	Xã Phù Ninh	08230	2026-06-01 15:26:53	2026-06-01 15:26:53
949	12	Xã Phú Mỹ	08236	2026-06-01 15:26:53	2026-06-01 15:26:53
950	12	Xã Trạm Thản	08245	2026-06-01 15:26:53	2026-06-01 15:26:53
951	12	Xã Dân Chủ	08254	2026-06-01 15:26:53	2026-06-01 15:26:53
952	12	Xã Bình Phú	08275	2026-06-01 15:26:53	2026-06-01 15:26:53
953	12	Xã Yên Lập	08290	2026-06-01 15:26:53	2026-06-01 15:26:53
954	12	Xã Sơn Lương	08296	2026-06-01 15:26:53	2026-06-01 15:26:53
955	12	Xã Xuân Viên	08305	2026-06-01 15:26:53	2026-06-01 15:26:53
956	12	Xã Trung Sơn	08311	2026-06-01 15:26:53	2026-06-01 15:26:53
957	12	Xã Thượng Long	08323	2026-06-01 15:26:53	2026-06-01 15:26:53
958	12	Xã Minh Hòa	08338	2026-06-01 15:26:53	2026-06-01 15:26:53
959	12	Xã Cẩm Khê	08341	2026-06-01 15:26:54	2026-06-01 15:26:54
960	12	Xã Tiên Lương	08344	2026-06-01 15:26:54	2026-06-01 15:26:54
961	12	Xã Vân Bán	08377	2026-06-01 15:26:54	2026-06-01 15:26:54
962	12	Xã Phú Khê	08398	2026-06-01 15:26:54	2026-06-01 15:26:54
963	12	Xã Hùng Việt	08416	2026-06-01 15:26:54	2026-06-01 15:26:54
964	12	Xã Đồng Lương	08431	2026-06-01 15:26:54	2026-06-01 15:26:54
965	12	Xã Tam Nông	08434	2026-06-01 15:26:54	2026-06-01 15:26:54
966	12	Xã Hiền Quan	08443	2026-06-01 15:26:54	2026-06-01 15:26:54
967	12	Xã Vạn Xuân	08467	2026-06-01 15:26:54	2026-06-01 15:26:54
968	12	Xã Thọ Văn	08479	2026-06-01 15:26:54	2026-06-01 15:26:54
969	12	Xã Lâm Thao	08494	2026-06-01 15:26:54	2026-06-01 15:26:54
970	12	Xã Xuân Lũng	08500	2026-06-01 15:26:54	2026-06-01 15:26:54
971	12	Xã Hy Cương	08515	2026-06-01 15:26:54	2026-06-01 15:26:54
972	12	Xã Phùng Nguyên	08521	2026-06-01 15:26:54	2026-06-01 15:26:54
973	12	Xã Bản Nguyên	08527	2026-06-01 15:26:54	2026-06-01 15:26:54
974	12	Xã Thanh Sơn	08542	2026-06-01 15:26:54	2026-06-01 15:26:54
975	12	Xã Thu Cúc	08545	2026-06-01 15:26:54	2026-06-01 15:26:54
976	12	Xã Lai Đồng	08560	2026-06-01 15:26:54	2026-06-01 15:26:54
977	12	Xã Tân Sơn	08566	2026-06-01 15:26:54	2026-06-01 15:26:54
978	12	Xã Võ Miếu	08584	2026-06-01 15:26:54	2026-06-01 15:26:54
979	12	Xã Xuân Đài	08590	2026-06-01 15:26:54	2026-06-01 15:26:54
980	12	Xã Minh Đài	08593	2026-06-01 15:26:54	2026-06-01 15:26:54
981	12	Xã Văn Miếu	08611	2026-06-01 15:26:54	2026-06-01 15:26:54
982	12	Xã Cự Đồng	08614	2026-06-01 15:26:54	2026-06-01 15:26:54
983	12	Xã Long Cốc	08620	2026-06-01 15:26:54	2026-06-01 15:26:54
984	12	Xã Hương Cần	08632	2026-06-01 15:26:54	2026-06-01 15:26:54
985	12	Xã Khả Cửu	08635	2026-06-01 15:26:54	2026-06-01 15:26:54
986	12	Xã Yên Sơn	08656	2026-06-01 15:26:54	2026-06-01 15:26:54
987	12	Xã Đào Xá	08662	2026-06-01 15:26:54	2026-06-01 15:26:54
988	12	Xã Thanh Thủy	08674	2026-06-01 15:26:54	2026-06-01 15:26:54
989	12	Xã Tu Vũ	08686	2026-06-01 15:26:54	2026-06-01 15:26:54
990	12	Xã Lập Thạch	08761	2026-06-01 15:26:54	2026-06-01 15:26:54
991	12	Xã Hợp Lý	08770	2026-06-01 15:26:54	2026-06-01 15:26:54
992	12	Xã Yên Lãng	08773	2026-06-01 15:26:54	2026-06-01 15:26:54
993	12	Xã Hải Lựu	08782	2026-06-01 15:26:54	2026-06-01 15:26:54
994	12	Xã Thái Hòa	08788	2026-06-01 15:26:54	2026-06-01 15:26:54
995	12	Xã Liên Hòa	08812	2026-06-01 15:26:54	2026-06-01 15:26:54
996	12	Xã Tam Sơn	08824	2026-06-01 15:26:54	2026-06-01 15:26:54
997	12	Xã Tiên Lữ	08842	2026-06-01 15:26:54	2026-06-01 15:26:54
998	12	Xã Sông Lô	08848	2026-06-01 15:26:54	2026-06-01 15:26:54
999	12	Xã Sơn Đông	08866	2026-06-01 15:26:54	2026-06-01 15:26:54
1000	12	Xã Tam Dương	08869	2026-06-01 15:26:54	2026-06-01 15:26:54
1001	12	Xã Tam Dương Bắc	08872	2026-06-01 15:26:54	2026-06-01 15:26:54
1002	12	Xã Hoàng An	08896	2026-06-01 15:26:54	2026-06-01 15:26:54
1003	12	Xã Hội Thịnh	08905	2026-06-01 15:26:54	2026-06-01 15:26:54
1004	12	Xã Tam Đảo	08911	2026-06-01 15:26:54	2026-06-01 15:26:54
1005	12	Xã Đạo Trù	08914	2026-06-01 15:26:54	2026-06-01 15:26:54
1006	12	Xã Đại Đình	08923	2026-06-01 15:26:54	2026-06-01 15:26:54
1007	12	Xã Bình Nguyên	08935	2026-06-01 15:26:54	2026-06-01 15:26:54
1008	12	Xã Bình Tuyền	08944	2026-06-01 15:26:54	2026-06-01 15:26:54
1009	12	Xã Bình Xuyên	08950	2026-06-01 15:26:54	2026-06-01 15:26:54
1010	12	Xã Xuân Lãng	08971	2026-06-01 15:26:54	2026-06-01 15:26:54
1011	12	Xã Yên Lạc	09025	2026-06-01 15:26:54	2026-06-01 15:26:54
1012	12	Xã Tề Lỗ	09040	2026-06-01 15:26:54	2026-06-01 15:26:54
1013	12	Xã Tam Hồng	09043	2026-06-01 15:26:54	2026-06-01 15:26:54
1014	12	Xã Nguyệt Đức	09052	2026-06-01 15:26:54	2026-06-01 15:26:54
1015	12	Xã Liên Châu	09064	2026-06-01 15:26:54	2026-06-01 15:26:54
1016	12	Xã Vĩnh Tường	09076	2026-06-01 15:26:54	2026-06-01 15:26:54
1017	12	Xã Vĩnh An	09079	2026-06-01 15:26:54	2026-06-01 15:26:54
1018	12	Xã Vĩnh Hưng	09100	2026-06-01 15:26:54	2026-06-01 15:26:54
1019	12	Xã Vĩnh Thành	09106	2026-06-01 15:26:54	2026-06-01 15:26:54
1020	12	Xã Thổ Tang	09112	2026-06-01 15:26:54	2026-06-01 15:26:54
1021	12	Xã Vĩnh Phú	09154	2026-06-01 15:26:54	2026-06-01 15:26:54
1022	13	Phường Thành Đông	10507	2026-06-01 15:26:54	2026-06-01 15:26:54
1023	13	Phường Hải Dương	10525	2026-06-01 15:26:54	2026-06-01 15:26:54
1024	13	Phường Lê Thanh Nghị	10532	2026-06-01 15:26:54	2026-06-01 15:26:54
1025	13	Phường Tân Hưng	10537	2026-06-01 15:26:54	2026-06-01 15:26:54
1026	13	Phường Việt Hòa	10543	2026-06-01 15:26:54	2026-06-01 15:26:54
1027	13	Phường Chí Linh	10546	2026-06-01 15:26:54	2026-06-01 15:26:54
1028	13	Phường Chu Văn An	10549	2026-06-01 15:26:54	2026-06-01 15:26:54
1029	13	Phường Nguyễn Trãi	10552	2026-06-01 15:26:54	2026-06-01 15:26:54
1030	13	Phường Trần Hưng Đạo	10570	2026-06-01 15:26:54	2026-06-01 15:26:54
1031	13	Phường Trần Nhân Tông	10573	2026-06-01 15:26:54	2026-06-01 15:26:54
1032	13	Phường Lê Đại Hành	10603	2026-06-01 15:26:54	2026-06-01 15:26:54
1033	13	Phường Ái Quốc	10660	2026-06-01 15:26:54	2026-06-01 15:26:54
1034	13	Phường Kinh Môn	10675	2026-06-01 15:26:54	2026-06-01 15:26:54
1035	13	Phường Bắc An Phụ	10678	2026-06-01 15:26:54	2026-06-01 15:26:54
1036	13	Phường Nhị Chiểu	10714	2026-06-01 15:26:54	2026-06-01 15:26:54
1037	13	Phường Phạm Sư Mạnh	10726	2026-06-01 15:26:54	2026-06-01 15:26:54
1038	13	Phường Trần Liễu	10729	2026-06-01 15:26:54	2026-06-01 15:26:54
1039	13	Phường Nguyễn Đại Năng	10744	2026-06-01 15:26:54	2026-06-01 15:26:54
1040	13	Phường Nam Đồng	10837	2026-06-01 15:26:54	2026-06-01 15:26:54
1041	13	Phường Tứ Minh	10891	2026-06-01 15:26:54	2026-06-01 15:26:54
1042	13	Phường Thạch Khôi	11002	2026-06-01 15:26:54	2026-06-01 15:26:54
1043	13	Phường Hồng Bàng	11311	2026-06-01 15:26:54	2026-06-01 15:26:54
1044	13	Phường Ngô Quyền	11329	2026-06-01 15:26:54	2026-06-01 15:26:54
1045	13	Phường Gia Viên	11359	2026-06-01 15:26:54	2026-06-01 15:26:54
1046	13	Phường Lê Chân	11383	2026-06-01 15:26:54	2026-06-01 15:26:54
1047	13	Phường An Biên	11407	2026-06-01 15:26:54	2026-06-01 15:26:54
1048	13	Phường Đông Hải	11411	2026-06-01 15:26:54	2026-06-01 15:26:54
1049	13	Phường Hải An	11413	2026-06-01 15:26:54	2026-06-01 15:26:54
1050	13	Phường Kiến An	11443	2026-06-01 15:26:54	2026-06-01 15:26:54
1051	13	Phường Phù Liễn	11446	2026-06-01 15:26:54	2026-06-01 15:26:54
1052	13	Phường Đồ Sơn	11455	2026-06-01 15:26:54	2026-06-01 15:26:54
1053	13	Phường Bạch Đằng	11473	2026-06-01 15:26:54	2026-06-01 15:26:54
1054	13	Phường Lưu Kiếm	11488	2026-06-01 15:26:54	2026-06-01 15:26:54
1055	13	Phường Lê Ích Mộc	11506	2026-06-01 15:26:54	2026-06-01 15:26:54
1056	13	Phường Hòa Bình	11533	2026-06-01 15:26:54	2026-06-01 15:26:54
1057	13	Phường Nam Triệu	11542	2026-06-01 15:26:54	2026-06-01 15:26:54
1058	13	Phường Thiên Hương	11557	2026-06-01 15:26:54	2026-06-01 15:26:54
1059	13	Phường Thủy Nguyên	11560	2026-06-01 15:26:54	2026-06-01 15:26:54
1060	13	Phường An Dương	11581	2026-06-01 15:26:54	2026-06-01 15:26:54
1061	13	Phường An Phong	11593	2026-06-01 15:26:54	2026-06-01 15:26:54
1062	13	Phường Hồng An	11602	2026-06-01 15:26:54	2026-06-01 15:26:54
1063	13	Phường An Hải	11617	2026-06-01 15:26:54	2026-06-01 15:26:54
1064	13	Phường Hưng Đạo	11689	2026-06-01 15:26:54	2026-06-01 15:26:54
1065	13	Phường Dương Kinh	11692	2026-06-01 15:26:54	2026-06-01 15:26:54
1066	13	Phường Nam Đồ Sơn	11737	2026-06-01 15:26:54	2026-06-01 15:26:54
1067	13	Xã Nam Sách	10606	2026-06-01 15:26:54	2026-06-01 15:26:54
1068	13	Xã Hợp Tiến	10615	2026-06-01 15:26:54	2026-06-01 15:26:54
1069	13	Xã Trần Phú	10633	2026-06-01 15:26:54	2026-06-01 15:26:54
1070	13	Xã Thái Tân	10642	2026-06-01 15:26:54	2026-06-01 15:26:54
1071	13	Xã An Phú	10645	2026-06-01 15:26:54	2026-06-01 15:26:54
1072	13	Xã Nam An Phụ	10705	2026-06-01 15:26:54	2026-06-01 15:26:54
1073	13	Xã Phú Thái	10750	2026-06-01 15:26:54	2026-06-01 15:26:54
1074	13	Xã Lai Khê	10756	2026-06-01 15:26:54	2026-06-01 15:26:54
1075	13	Xã An Thành	10792	2026-06-01 15:26:54	2026-06-01 15:26:54
1076	13	Xã Kim Thành	10804	2026-06-01 15:26:54	2026-06-01 15:26:54
1077	13	Xã Thanh Hà	10813	2026-06-01 15:26:54	2026-06-01 15:26:54
1078	13	Xã Hà Bắc	10816	2026-06-01 15:26:54	2026-06-01 15:26:54
1079	13	Xã Hà Nam	10843	2026-06-01 15:26:54	2026-06-01 15:26:54
1080	13	Xã Hà Tây	10846	2026-06-01 15:26:54	2026-06-01 15:26:54
1081	13	Xã Hà Đông	10882	2026-06-01 15:26:54	2026-06-01 15:26:54
1082	13	Xã Cẩm Giang	10888	2026-06-01 15:26:54	2026-06-01 15:26:54
1083	13	Xã Cẩm Giàng	10903	2026-06-01 15:26:54	2026-06-01 15:26:54
1084	13	Xã Tuệ Tĩnh	10909	2026-06-01 15:26:54	2026-06-01 15:26:54
1085	13	Xã Mao Điền	10930	2026-06-01 15:26:54	2026-06-01 15:26:54
1086	13	Xã Kẻ Sặt	10945	2026-06-01 15:26:54	2026-06-01 15:26:54
1087	13	Xã Bình Giang	10966	2026-06-01 15:26:54	2026-06-01 15:26:54
1088	13	Xã Đường An	10972	2026-06-01 15:26:54	2026-06-01 15:26:54
1089	13	Xã Thượng Hồng	10993	2026-06-01 15:26:54	2026-06-01 15:26:54
1090	13	Xã Gia Lộc	10999	2026-06-01 15:26:54	2026-06-01 15:26:54
1091	13	Xã Yết Kiêu	11020	2026-06-01 15:26:54	2026-06-01 15:26:54
1092	13	Xã Gia Phúc	11050	2026-06-01 15:26:54	2026-06-01 15:26:54
1093	13	Xã Trường Tân	11065	2026-06-01 15:26:54	2026-06-01 15:26:54
1094	13	Xã Tứ Kỳ	11074	2026-06-01 15:26:54	2026-06-01 15:26:54
1095	13	Xã Đại Sơn	11086	2026-06-01 15:26:54	2026-06-01 15:26:54
1096	13	Xã Tân Kỳ	11113	2026-06-01 15:26:54	2026-06-01 15:26:54
1097	13	Xã Chí Minh	11131	2026-06-01 15:26:54	2026-06-01 15:26:54
1098	13	Xã Lạc Phượng	11140	2026-06-01 15:26:54	2026-06-01 15:26:54
1099	13	Xã Nguyên Giáp	11146	2026-06-01 15:26:54	2026-06-01 15:26:54
1100	13	Xã Vĩnh Lại	11164	2026-06-01 15:26:54	2026-06-01 15:26:54
1101	13	Xã Tân An	11167	2026-06-01 15:26:54	2026-06-01 15:26:54
1102	13	Xã Ninh Giang	11203	2026-06-01 15:26:54	2026-06-01 15:26:54
1103	13	Xã Hồng Châu	11218	2026-06-01 15:26:54	2026-06-01 15:26:54
1104	13	Xã Khúc Thừa Dụ	11224	2026-06-01 15:26:54	2026-06-01 15:26:54
1105	13	Xã Thanh Miện	11239	2026-06-01 15:26:54	2026-06-01 15:26:54
1106	13	Xã Nguyễn Lương Bằng	11242	2026-06-01 15:26:54	2026-06-01 15:26:54
1107	13	Xã Bắc Thanh Miện	11254	2026-06-01 15:26:54	2026-06-01 15:26:54
1108	13	Xã Hải Hưng	11257	2026-06-01 15:26:54	2026-06-01 15:26:54
1109	13	Xã Nam Thanh Miện	11284	2026-06-01 15:26:54	2026-06-01 15:26:54
1110	13	Xã Việt Khê	11503	2026-06-01 15:26:54	2026-06-01 15:26:54
1111	13	Xã An Lão	11629	2026-06-01 15:26:54	2026-06-01 15:26:54
1112	13	Xã An Trường	11635	2026-06-01 15:26:54	2026-06-01 15:26:54
1113	13	Xã An Quang	11647	2026-06-01 15:26:54	2026-06-01 15:26:54
1114	13	Xã An Khánh	11668	2026-06-01 15:26:54	2026-06-01 15:26:54
1115	13	Xã An Hưng	11674	2026-06-01 15:26:54	2026-06-01 15:26:54
1116	13	Xã Kiến Thụy	11680	2026-06-01 15:26:54	2026-06-01 15:26:54
1117	13	Xã Nghi Dương	11713	2026-06-01 15:26:54	2026-06-01 15:26:54
1118	13	Xã Kiến Minh	11725	2026-06-01 15:26:54	2026-06-01 15:26:54
1119	13	Xã Kiến Hưng	11728	2026-06-01 15:26:54	2026-06-01 15:26:54
1120	13	Xã Kiến Hải	11749	2026-06-01 15:26:54	2026-06-01 15:26:54
1121	13	Xã Tiên Lãng	11755	2026-06-01 15:26:54	2026-06-01 15:26:54
1122	13	Xã Quyết Thắng	11761	2026-06-01 15:26:54	2026-06-01 15:26:54
1123	13	Xã Tân Minh	11779	2026-06-01 15:26:54	2026-06-01 15:26:54
1124	13	Xã Tiên Minh	11791	2026-06-01 15:26:54	2026-06-01 15:26:54
1125	13	Xã Chấn Hưng	11806	2026-06-01 15:26:54	2026-06-01 15:26:54
1126	13	Xã Hùng Thắng	11809	2026-06-01 15:26:54	2026-06-01 15:26:54
1127	13	Xã Vĩnh Bảo	11824	2026-06-01 15:26:54	2026-06-01 15:26:54
1128	13	Xã Vĩnh Thịnh	11836	2026-06-01 15:26:54	2026-06-01 15:26:54
1129	13	Xã Vĩnh Thuận	11842	2026-06-01 15:26:54	2026-06-01 15:26:54
1130	13	Xã Vĩnh Hòa	11848	2026-06-01 15:26:54	2026-06-01 15:26:54
1131	13	Xã Vĩnh Hải	11875	2026-06-01 15:26:54	2026-06-01 15:26:54
1132	13	Xã Vĩnh Am	11887	2026-06-01 15:26:54	2026-06-01 15:26:54
1133	13	Xã Nguyễn Bỉnh Khiêm	11911	2026-06-01 15:26:54	2026-06-01 15:26:54
1134	13	Đặc khu Cát Hải	11914	2026-06-01 15:26:54	2026-06-01 15:26:54
1135	13	Đặc khu Bạch Long Vĩ	11948	2026-06-01 15:26:54	2026-06-01 15:26:54
1136	14	Phường Phố Hiến	11953	2026-06-01 15:26:54	2026-06-01 15:26:54
1137	14	Phường Hồng Châu	11980	2026-06-01 15:26:54	2026-06-01 15:26:54
1138	14	Phường Sơn Nam	11983	2026-06-01 15:26:54	2026-06-01 15:26:54
1139	14	Phường Mỹ Hào	12103	2026-06-01 15:26:54	2026-06-01 15:26:54
1140	14	Phường Thượng Hồng	12127	2026-06-01 15:26:54	2026-06-01 15:26:54
1141	14	Phường Đường Hào	12133	2026-06-01 15:26:54	2026-06-01 15:26:54
1142	14	Phường Trần Hưng Đạo	12452	2026-06-01 15:26:54	2026-06-01 15:26:54
1143	14	Phường Trần Lãm	12454	2026-06-01 15:26:54	2026-06-01 15:26:54
1144	14	Phường Vũ Phúc	12466	2026-06-01 15:26:54	2026-06-01 15:26:54
1145	14	Phường Trà Lý	12817	2026-06-01 15:26:54	2026-06-01 15:26:54
1146	14	Phường Thái Bình	13225	2026-06-01 15:26:54	2026-06-01 15:26:54
1147	14	Xã Tân Hưng	11977	2026-06-01 15:26:54	2026-06-01 15:26:54
1148	14	Xã Lạc Đạo	11992	2026-06-01 15:26:54	2026-06-01 15:26:54
1149	14	Xã Đại Đồng	11995	2026-06-01 15:26:54	2026-06-01 15:26:54
1150	14	Xã Như Quỳnh	12004	2026-06-01 15:26:54	2026-06-01 15:26:54
1151	14	Xã Văn Giang	12019	2026-06-01 15:26:54	2026-06-01 15:26:54
1152	14	Xã Phụng Công	12025	2026-06-01 15:26:54	2026-06-01 15:26:54
1153	14	Xã Nghĩa Trụ	12031	2026-06-01 15:26:54	2026-06-01 15:26:54
1154	14	Xã Mễ Sở	12049	2026-06-01 15:26:54	2026-06-01 15:26:54
1155	14	Xã Nguyễn Văn Linh	12064	2026-06-01 15:26:54	2026-06-01 15:26:54
1156	14	Xã Hoàn Long	12070	2026-06-01 15:26:54	2026-06-01 15:26:54
1157	14	Xã Yên Mỹ	12073	2026-06-01 15:26:54	2026-06-01 15:26:54
1158	14	Xã Việt Yên	12091	2026-06-01 15:26:54	2026-06-01 15:26:54
1159	14	Xã Ân Thi	12142	2026-06-01 15:26:54	2026-06-01 15:26:54
1160	14	Xã Phạm Ngũ Lão	12148	2026-06-01 15:26:54	2026-06-01 15:26:54
1161	14	Xã Xuân Trúc	12166	2026-06-01 15:26:54	2026-06-01 15:26:54
1162	14	Xã Nguyễn Trãi	12184	2026-06-01 15:26:54	2026-06-01 15:26:54
1163	14	Xã Hồng Quang	12196	2026-06-01 15:26:54	2026-06-01 15:26:54
1164	14	Xã Khoái Châu	12205	2026-06-01 15:26:54	2026-06-01 15:26:54
1165	14	Xã Triệu Việt Vương	12223	2026-06-01 15:26:54	2026-06-01 15:26:54
1166	14	Xã Việt Tiến	12238	2026-06-01 15:26:54	2026-06-01 15:26:54
1167	14	Xã Châu Ninh	12247	2026-06-01 15:26:54	2026-06-01 15:26:54
1168	14	Xã Chí Minh	12271	2026-06-01 15:26:54	2026-06-01 15:26:54
1169	14	Xã Lương Bằng	12280	2026-06-01 15:26:54	2026-06-01 15:26:54
1170	14	Xã Nghĩa Dân	12286	2026-06-01 15:26:54	2026-06-01 15:26:54
1171	14	Xã Đức Hợp	12313	2026-06-01 15:26:54	2026-06-01 15:26:54
1172	14	Xã Hiệp Cường	12322	2026-06-01 15:26:54	2026-06-01 15:26:54
1173	14	Xã Hoàng Hoa Thám	12337	2026-06-01 15:26:54	2026-06-01 15:26:54
1174	14	Xã Tiên Hoa	12361	2026-06-01 15:26:54	2026-06-01 15:26:54
1175	14	Xã Tiên Lữ	12364	2026-06-01 15:26:54	2026-06-01 15:26:54
1176	14	Xã Quang Hưng	12391	2026-06-01 15:26:54	2026-06-01 15:26:54
1177	14	Xã Đoàn Đào	12406	2026-06-01 15:26:54	2026-06-01 15:26:54
1178	14	Xã Tiên Tiến	12424	2026-06-01 15:26:54	2026-06-01 15:26:54
1179	14	Xã Tống Trân	12427	2026-06-01 15:26:54	2026-06-01 15:26:54
1180	14	Xã Quỳnh Phụ	12472	2026-06-01 15:26:54	2026-06-01 15:26:54
1181	14	Xã A Sào	12499	2026-06-01 15:26:54	2026-06-01 15:26:54
1182	14	Xã Minh Thọ	12511	2026-06-01 15:26:54	2026-06-01 15:26:54
1183	14	Xã Ngọc Lâm	12517	2026-06-01 15:26:54	2026-06-01 15:26:54
1184	14	Xã Phụ Dực	12523	2026-06-01 15:26:54	2026-06-01 15:26:54
1185	14	Xã Đồng Bằng	12526	2026-06-01 15:26:54	2026-06-01 15:26:54
1186	14	Xã Nguyễn Du	12532	2026-06-01 15:26:54	2026-06-01 15:26:54
1187	14	Xã Quỳnh An	12577	2026-06-01 15:26:54	2026-06-01 15:26:54
1188	14	Xã Tân Tiến	12583	2026-06-01 15:26:54	2026-06-01 15:26:54
1189	14	Xã Hưng Hà	12586	2026-06-01 15:26:54	2026-06-01 15:26:54
1190	14	Xã Ngự Thiên	12595	2026-06-01 15:26:54	2026-06-01 15:26:54
1191	14	Xã Long Hưng	12613	2026-06-01 15:26:54	2026-06-01 15:26:54
1192	14	Xã Diên Hà	12619	2026-06-01 15:26:54	2026-06-01 15:26:54
1193	14	Xã Thần Khê	12631	2026-06-01 15:26:54	2026-06-01 15:26:54
1194	14	Xã Tiên La	12634	2026-06-01 15:26:54	2026-06-01 15:26:54
1195	14	Xã Lê Quý Đôn	12676	2026-06-01 15:26:54	2026-06-01 15:26:54
1196	14	Xã Hồng Minh	12685	2026-06-01 15:26:54	2026-06-01 15:26:54
1197	14	Xã Đông Hưng	12688	2026-06-01 15:26:54	2026-06-01 15:26:54
1198	14	Xã Bắc Đông Hưng	12694	2026-06-01 15:26:54	2026-06-01 15:26:54
1199	14	Xã Bắc Tiên Hưng	12700	2026-06-01 15:26:54	2026-06-01 15:26:54
1200	14	Xã Đông Tiên Hưng	12736	2026-06-01 15:26:54	2026-06-01 15:26:54
1201	14	Xã Bắc Đông Quan	12745	2026-06-01 15:26:54	2026-06-01 15:26:54
1202	14	Xã Tiên Hưng	12754	2026-06-01 15:26:54	2026-06-01 15:26:54
1203	14	Xã Nam Tiên Hưng	12763	2026-06-01 15:26:54	2026-06-01 15:26:54
1204	14	Xã Nam Đông Hưng	12775	2026-06-01 15:26:54	2026-06-01 15:26:54
1205	14	Xã Đông Quan	12793	2026-06-01 15:26:54	2026-06-01 15:26:54
1206	14	Xã Thái Thụy	12826	2026-06-01 15:26:54	2026-06-01 15:26:54
1207	14	Xã Tây Thụy Anh	12850	2026-06-01 15:26:54	2026-06-01 15:26:54
1208	14	Xã Bắc Thụy Anh	12859	2026-06-01 15:26:54	2026-06-01 15:26:54
1209	14	Xã Đông Thụy Anh	12862	2026-06-01 15:26:54	2026-06-01 15:26:54
1210	14	Xã Thụy Anh	12865	2026-06-01 15:26:54	2026-06-01 15:26:54
1211	14	Xã Nam Thụy Anh	12904	2026-06-01 15:26:54	2026-06-01 15:26:54
1212	14	Xã Bắc Thái Ninh	12916	2026-06-01 15:26:54	2026-06-01 15:26:54
1213	14	Xã Tây Thái Ninh	12919	2026-06-01 15:26:54	2026-06-01 15:26:54
1214	14	Xã Thái Ninh	12922	2026-06-01 15:26:54	2026-06-01 15:26:54
1215	14	Xã Đông Thái Ninh	12943	2026-06-01 15:26:54	2026-06-01 15:26:54
1216	14	Xã Nam Thái Ninh	12961	2026-06-01 15:26:54	2026-06-01 15:26:54
1217	14	Xã Tiền Hải	12970	2026-06-01 15:26:54	2026-06-01 15:26:54
1218	14	Xã Đông Tiền Hải	12988	2026-06-01 15:26:54	2026-06-01 15:26:54
1219	14	Xã Đồng Châu	13003	2026-06-01 15:26:54	2026-06-01 15:26:54
1220	14	Xã Ái Quốc	13021	2026-06-01 15:26:54	2026-06-01 15:26:54
1221	14	Xã Tây Tiền Hải	13039	2026-06-01 15:26:54	2026-06-01 15:26:54
1222	14	Xã Nam Cường	13057	2026-06-01 15:26:54	2026-06-01 15:26:54
1223	14	Xã Nam Tiền Hải	13063	2026-06-01 15:26:54	2026-06-01 15:26:54
1224	14	Xã Hưng Phú	13066	2026-06-01 15:26:54	2026-06-01 15:26:54
1225	14	Xã Kiến Xương	13075	2026-06-01 15:26:54	2026-06-01 15:26:54
1226	14	Xã Trà Giang	13093	2026-06-01 15:26:54	2026-06-01 15:26:54
1227	14	Xã Bình Nguyên	13096	2026-06-01 15:26:54	2026-06-01 15:26:54
1228	14	Xã Lê Lợi	13120	2026-06-01 15:26:54	2026-06-01 15:26:54
1229	14	Xã Quang Lịch	13132	2026-06-01 15:26:54	2026-06-01 15:26:54
1230	14	Xã Vũ Quý	13141	2026-06-01 15:26:54	2026-06-01 15:26:54
1231	14	Xã Hồng Vũ	13159	2026-06-01 15:26:54	2026-06-01 15:26:54
1232	14	Xã Bình Thanh	13183	2026-06-01 15:26:54	2026-06-01 15:26:54
1233	14	Xã Bình Định	13186	2026-06-01 15:26:54	2026-06-01 15:26:54
1234	14	Xã Vũ Thư	13192	2026-06-01 15:26:54	2026-06-01 15:26:54
1235	14	Xã Vạn Xuân	13219	2026-06-01 15:26:54	2026-06-01 15:26:54
1236	14	Xã Thư Trì	13222	2026-06-01 15:26:54	2026-06-01 15:26:54
1237	14	Xã Tân Thuận	13246	2026-06-01 15:26:54	2026-06-01 15:26:54
1238	14	Xã Thư Vũ	13264	2026-06-01 15:26:54	2026-06-01 15:26:54
1239	14	Xã Vũ Tiên	13279	2026-06-01 15:26:54	2026-06-01 15:26:54
1240	15	Phường Phủ Lý	13285	2026-06-01 15:26:54	2026-06-01 15:26:54
1241	15	Phường Phù Vân	13291	2026-06-01 15:26:54	2026-06-01 15:26:54
1242	15	Phường Châu Sơn	13318	2026-06-01 15:26:54	2026-06-01 15:26:54
1243	15	Phường Duy Tiên	13324	2026-06-01 15:26:54	2026-06-01 15:26:54
1244	15	Phường Duy Tân	13330	2026-06-01 15:26:54	2026-06-01 15:26:54
1245	15	Phường Duy Hà	13336	2026-06-01 15:26:54	2026-06-01 15:26:54
1246	15	Phường Đồng Văn	13348	2026-06-01 15:26:54	2026-06-01 15:26:54
1247	15	Phường Tiên Sơn	13363	2026-06-01 15:26:54	2026-06-01 15:26:54
1248	15	Phường Hà Nam	13366	2026-06-01 15:26:54	2026-06-01 15:26:54
1249	15	Phường Kim Bảng	13384	2026-06-01 15:26:54	2026-06-01 15:26:54
1250	15	Phường Lê Hồ	13393	2026-06-01 15:26:54	2026-06-01 15:26:54
1251	15	Phường Nguyễn Úy	13396	2026-06-01 15:26:54	2026-06-01 15:26:54
1252	15	Phường Kim Thanh	13402	2026-06-01 15:26:54	2026-06-01 15:26:54
1253	15	Phường Tam Chúc	13420	2026-06-01 15:26:54	2026-06-01 15:26:54
1254	15	Phường Lý Thường Kiệt	13435	2026-06-01 15:26:54	2026-06-01 15:26:54
1255	15	Phường Liêm Tuyền	13444	2026-06-01 15:26:54	2026-06-01 15:26:54
1256	15	Phường Nam Định	13669	2026-06-01 15:26:54	2026-06-01 15:26:54
1257	15	Phường Thiên Trường	13684	2026-06-01 15:26:54	2026-06-01 15:26:54
1258	15	Phường Đông A	13693	2026-06-01 15:26:54	2026-06-01 15:26:54
1259	15	Phường Thành Nam	13699	2026-06-01 15:26:55	2026-06-01 15:26:55
1260	15	Phường Mỹ Lộc	13708	2026-06-01 15:26:55	2026-06-01 15:26:55
1261	15	Phường Trường Thi	13777	2026-06-01 15:26:55	2026-06-01 15:26:55
1262	15	Phường Vị Khê	13972	2026-06-01 15:26:55	2026-06-01 15:26:55
1263	15	Phường Hồng Quang	13984	2026-06-01 15:26:55	2026-06-01 15:26:55
1264	15	Phường Hoa Lư	14329	2026-06-01 15:26:55	2026-06-01 15:26:55
1265	15	Phường Nam Hoa Lư	14359	2026-06-01 15:26:55	2026-06-01 15:26:55
1266	15	Phường Tam Điệp	14362	2026-06-01 15:26:55	2026-06-01 15:26:55
1267	15	Phường Trung Sơn	14365	2026-06-01 15:26:55	2026-06-01 15:26:55
1268	15	Phường Yên Sơn	14371	2026-06-01 15:26:55	2026-06-01 15:26:55
1269	15	Phường Tây Hoa Lư	14533	2026-06-01 15:26:55	2026-06-01 15:26:55
1270	15	Phường Đông Hoa Lư	14566	2026-06-01 15:26:55	2026-06-01 15:26:55
1271	15	Phường Yên Thắng	14725	2026-06-01 15:26:55	2026-06-01 15:26:55
1272	15	Xã Liêm Hà	13456	2026-06-01 15:26:55	2026-06-01 15:26:55
1273	15	Xã Tân Thanh	13474	2026-06-01 15:26:55	2026-06-01 15:26:55
1274	15	Xã Thanh Bình	13483	2026-06-01 15:26:55	2026-06-01 15:26:55
1275	15	Xã Thanh Lâm	13489	2026-06-01 15:26:55	2026-06-01 15:26:55
1276	15	Xã Thanh Liêm	13495	2026-06-01 15:26:55	2026-06-01 15:26:55
1277	15	Xã Bình Mỹ	13501	2026-06-01 15:26:55	2026-06-01 15:26:55
1278	15	Xã Bình Lục	13504	2026-06-01 15:26:55	2026-06-01 15:26:55
1279	15	Xã Bình Giang	13531	2026-06-01 15:26:55	2026-06-01 15:26:55
1280	15	Xã Bình An	13540	2026-06-01 15:26:55	2026-06-01 15:26:55
1281	15	Xã Bình Sơn	13558	2026-06-01 15:26:55	2026-06-01 15:26:55
1282	15	Xã Lý Nhân	13573	2026-06-01 15:26:55	2026-06-01 15:26:55
1283	15	Xã Bắc Lý	13579	2026-06-01 15:26:55	2026-06-01 15:26:55
1284	15	Xã Nam Xang	13591	2026-06-01 15:26:55	2026-06-01 15:26:55
1285	15	Xã Trần Thương	13594	2026-06-01 15:26:55	2026-06-01 15:26:55
1286	15	Xã Vĩnh Trụ	13597	2026-06-01 15:26:55	2026-06-01 15:26:55
1287	15	Xã Nhân Hà	13609	2026-06-01 15:26:55	2026-06-01 15:26:55
1288	15	Xã Nam Lý	13627	2026-06-01 15:26:55	2026-06-01 15:26:55
1289	15	Xã Vụ Bản	13741	2026-06-01 15:26:55	2026-06-01 15:26:55
1290	15	Xã Minh Tân	13750	2026-06-01 15:26:55	2026-06-01 15:26:55
1291	15	Xã Hiển Khánh	13753	2026-06-01 15:26:55	2026-06-01 15:26:55
1292	15	Xã Liên Minh	13786	2026-06-01 15:26:55	2026-06-01 15:26:55
1293	15	Xã Ý Yên	13795	2026-06-01 15:26:55	2026-06-01 15:26:55
1294	15	Xã Tân Minh	13807	2026-06-01 15:26:55	2026-06-01 15:26:55
1295	15	Xã Phong Doanh	13822	2026-06-01 15:26:55	2026-06-01 15:26:55
1296	15	Xã Vũ Dương	13834	2026-06-01 15:26:55	2026-06-01 15:26:55
1297	15	Xã Vạn Thắng	13864	2026-06-01 15:26:55	2026-06-01 15:26:55
1298	15	Xã Yên Cường	13870	2026-06-01 15:26:55	2026-06-01 15:26:55
1299	15	Xã Yên Đồng	13879	2026-06-01 15:26:55	2026-06-01 15:26:55
1300	15	Xã Nghĩa Hưng	13891	2026-06-01 15:26:55	2026-06-01 15:26:55
1301	15	Xã Rạng Đông	13894	2026-06-01 15:26:55	2026-06-01 15:26:55
1302	15	Xã Đồng Thịnh	13900	2026-06-01 15:26:55	2026-06-01 15:26:55
1303	15	Xã Nghĩa Sơn	13918	2026-06-01 15:26:55	2026-06-01 15:26:55
1304	15	Xã Hồng Phong	13927	2026-06-01 15:26:55	2026-06-01 15:26:55
1305	15	Xã Quỹ Nhất	13939	2026-06-01 15:26:55	2026-06-01 15:26:55
1306	15	Xã Nghĩa Lâm	13957	2026-06-01 15:26:55	2026-06-01 15:26:55
1307	15	Xã Nam Trực	13966	2026-06-01 15:26:55	2026-06-01 15:26:55
1308	15	Xã Nam Hồng	13987	2026-06-01 15:26:55	2026-06-01 15:26:55
1309	15	Xã Nam Ninh	14005	2026-06-01 15:26:55	2026-06-01 15:26:55
1310	15	Xã Nam Minh	14011	2026-06-01 15:26:55	2026-06-01 15:26:55
1311	15	Xã Nam Đồng	14014	2026-06-01 15:26:55	2026-06-01 15:26:55
1312	15	Xã Cổ Lễ	14026	2026-06-01 15:26:55	2026-06-01 15:26:55
1313	15	Xã Ninh Giang	14038	2026-06-01 15:26:55	2026-06-01 15:26:55
1314	15	Xã Trực Ninh	14053	2026-06-01 15:26:55	2026-06-01 15:26:55
1315	15	Xã Cát Thành	14056	2026-06-01 15:26:55	2026-06-01 15:26:55
1316	15	Xã Quang Hưng	14062	2026-06-01 15:26:55	2026-06-01 15:26:55
1317	15	Xã Minh Thái	14071	2026-06-01 15:26:55	2026-06-01 15:26:55
1318	15	Xã Ninh Cường	14077	2026-06-01 15:26:55	2026-06-01 15:26:55
1319	15	Xã Xuân Trường	14089	2026-06-01 15:26:55	2026-06-01 15:26:55
1320	15	Xã Xuân Hồng	14095	2026-06-01 15:26:55	2026-06-01 15:26:55
1321	15	Xã Xuân Giang	14104	2026-06-01 15:26:55	2026-06-01 15:26:55
1322	15	Xã Xuân Hưng	14122	2026-06-01 15:26:55	2026-06-01 15:26:55
1323	15	Xã Giao Minh	14161	2026-06-01 15:26:55	2026-06-01 15:26:55
1324	15	Xã Giao Thủy	14167	2026-06-01 15:26:55	2026-06-01 15:26:55
1325	15	Xã Giao Hưng	14179	2026-06-01 15:26:55	2026-06-01 15:26:55
1326	15	Xã Giao Hòa	14182	2026-06-01 15:26:55	2026-06-01 15:26:55
1327	15	Xã Giao Bình	14194	2026-06-01 15:26:55	2026-06-01 15:26:55
1328	15	Xã Giao Phúc	14203	2026-06-01 15:26:55	2026-06-01 15:26:55
1329	15	Xã Giao Ninh	14212	2026-06-01 15:26:55	2026-06-01 15:26:55
1330	15	Xã Hải Hậu	14215	2026-06-01 15:26:55	2026-06-01 15:26:55
1331	15	Xã Hải Tiến	14218	2026-06-01 15:26:55	2026-06-01 15:26:55
1332	15	Xã Hải Thịnh	14221	2026-06-01 15:26:55	2026-06-01 15:26:55
1333	15	Xã Hải Anh	14236	2026-06-01 15:26:55	2026-06-01 15:26:55
1334	15	Xã Hải Hưng	14248	2026-06-01 15:26:55	2026-06-01 15:26:55
1335	15	Xã Hải An	14281	2026-06-01 15:26:55	2026-06-01 15:26:55
1336	15	Xã Hải Quang	14287	2026-06-01 15:26:55	2026-06-01 15:26:55
1337	15	Xã Hải Xuân	14308	2026-06-01 15:26:55	2026-06-01 15:26:55
1338	15	Xã Gia Lâm	14389	2026-06-01 15:26:55	2026-06-01 15:26:55
1339	15	Xã Gia Tường	14401	2026-06-01 15:26:55	2026-06-01 15:26:55
1340	15	Xã Cúc Phương	14404	2026-06-01 15:26:55	2026-06-01 15:26:55
1341	15	Xã Phú Sơn	14407	2026-06-01 15:26:55	2026-06-01 15:26:55
1342	15	Xã Nho Quan	14428	2026-06-01 15:26:55	2026-06-01 15:26:55
1343	15	Xã Thanh Sơn	14434	2026-06-01 15:26:55	2026-06-01 15:26:55
1344	15	Xã Quỳnh Lưu	14452	2026-06-01 15:26:55	2026-06-01 15:26:55
1345	15	Xã Phú Long	14458	2026-06-01 15:26:55	2026-06-01 15:26:55
1346	15	Xã Gia Viễn	14464	2026-06-01 15:26:55	2026-06-01 15:26:55
1347	15	Xã Gia Hưng	14482	2026-06-01 15:26:55	2026-06-01 15:26:55
1348	15	Xã Gia Vân	14488	2026-06-01 15:26:55	2026-06-01 15:26:55
1349	15	Xã Gia Trấn	14494	2026-06-01 15:26:55	2026-06-01 15:26:55
1350	15	Xã Đại Hoàng	14500	2026-06-01 15:26:55	2026-06-01 15:26:55
1351	15	Xã Gia Phong	14524	2026-06-01 15:26:55	2026-06-01 15:26:55
1352	15	Xã Yên Khánh	14560	2026-06-01 15:26:55	2026-06-01 15:26:55
1353	15	Xã Khánh Thiện	14563	2026-06-01 15:26:55	2026-06-01 15:26:55
1354	15	Xã Khánh Trung	14608	2026-06-01 15:26:55	2026-06-01 15:26:55
1355	15	Xã Khánh Nhạc	14611	2026-06-01 15:26:55	2026-06-01 15:26:55
1356	15	Xã Khánh Hội	14614	2026-06-01 15:26:55	2026-06-01 15:26:55
1357	15	Xã Phát Diệm	14620	2026-06-01 15:26:55	2026-06-01 15:26:55
1358	15	Xã Bình Minh	14623	2026-06-01 15:26:55	2026-06-01 15:26:55
1359	15	Xã Kim Sơn	14638	2026-06-01 15:26:55	2026-06-01 15:26:55
1360	15	Xã Quang Thiện	14647	2026-06-01 15:26:55	2026-06-01 15:26:55
1361	15	Xã Chất Bình	14653	2026-06-01 15:26:55	2026-06-01 15:26:55
1362	15	Xã Lai Thành	14674	2026-06-01 15:26:55	2026-06-01 15:26:55
1363	15	Xã Định Hóa	14677	2026-06-01 15:26:55	2026-06-01 15:26:55
1364	15	Xã Kim Đông	14698	2026-06-01 15:26:55	2026-06-01 15:26:55
1365	15	Xã Yên Mô	14701	2026-06-01 15:26:55	2026-06-01 15:26:55
1366	15	Xã Yên Từ	14728	2026-06-01 15:26:55	2026-06-01 15:26:55
1367	15	Xã Yên Mạc	14743	2026-06-01 15:26:55	2026-06-01 15:26:55
1368	15	Xã Đồng Thái	14746	2026-06-01 15:26:55	2026-06-01 15:26:55
1369	16	Phường Hàm Rồng	14758	2026-06-01 15:26:55	2026-06-01 15:26:55
1370	16	Phường Hạc Thành	14797	2026-06-01 15:26:55	2026-06-01 15:26:55
1371	16	Phường Bỉm Sơn	14812	2026-06-01 15:26:55	2026-06-01 15:26:55
1372	16	Phường Quang Trung	14818	2026-06-01 15:26:55	2026-06-01 15:26:55
1373	16	Phường Đông Tiến	15853	2026-06-01 15:26:55	2026-06-01 15:26:55
1374	16	Phường Nguyệt Viên	15925	2026-06-01 15:26:55	2026-06-01 15:26:55
1375	16	Phường Đông Sơn	16378	2026-06-01 15:26:55	2026-06-01 15:26:55
1376	16	Phường Đông Quang	16417	2026-06-01 15:26:55	2026-06-01 15:26:55
1377	16	Phường Nam Sầm Sơn	16516	2026-06-01 15:26:55	2026-06-01 15:26:55
1378	16	Phường Quảng Phú	16522	2026-06-01 15:26:55	2026-06-01 15:26:55
1379	16	Phường Sầm Sơn	16531	2026-06-01 15:26:55	2026-06-01 15:26:55
1380	16	Phường Tĩnh Gia	16561	2026-06-01 15:26:55	2026-06-01 15:26:55
1381	16	Phường Ngọc Sơn	16576	2026-06-01 15:26:55	2026-06-01 15:26:55
1382	16	Phường Tân Dân	16594	2026-06-01 15:26:55	2026-06-01 15:26:55
1383	16	Phường Hải Lĩnh	16597	2026-06-01 15:26:55	2026-06-01 15:26:55
1384	16	Phường Đào Duy Từ	16609	2026-06-01 15:26:55	2026-06-01 15:26:55
1385	16	Phường Trúc Lâm	16624	2026-06-01 15:26:55	2026-06-01 15:26:55
1386	16	Phường Hải Bình	16645	2026-06-01 15:26:55	2026-06-01 15:26:55
1387	16	Phường Nghi Sơn	16654	2026-06-01 15:26:55	2026-06-01 15:26:55
1388	16	Xã Mường Lát	14845	2026-06-01 15:26:55	2026-06-01 15:26:55
1389	16	Xã Tam Chung	14848	2026-06-01 15:26:55	2026-06-01 15:26:55
1390	16	Xã Mường Lý	14854	2026-06-01 15:26:55	2026-06-01 15:26:55
1391	16	Xã Trung Lý	14857	2026-06-01 15:26:55	2026-06-01 15:26:55
1392	16	Xã Quang Chiểu	14860	2026-06-01 15:26:55	2026-06-01 15:26:55
1393	16	Xã Pù Nhi	14863	2026-06-01 15:26:55	2026-06-01 15:26:55
1394	16	Xã Nhi Sơn	14864	2026-06-01 15:26:55	2026-06-01 15:26:55
1395	16	Xã Mường Chanh	14866	2026-06-01 15:26:55	2026-06-01 15:26:55
1396	16	Xã Hồi Xuân	14869	2026-06-01 15:26:55	2026-06-01 15:26:55
1397	16	Xã Trung Thành	14872	2026-06-01 15:26:55	2026-06-01 15:26:55
1398	16	Xã Trung Sơn	14875	2026-06-01 15:26:55	2026-06-01 15:26:55
1399	16	Xã Phú Lệ	14878	2026-06-01 15:26:55	2026-06-01 15:26:55
1400	16	Xã Phú Xuân	14890	2026-06-01 15:26:55	2026-06-01 15:26:55
1401	16	Xã Hiền Kiệt	14896	2026-06-01 15:26:55	2026-06-01 15:26:55
1402	16	Xã Nam Xuân	14902	2026-06-01 15:26:55	2026-06-01 15:26:55
1403	16	Xã Thiên Phủ	14908	2026-06-01 15:26:55	2026-06-01 15:26:55
1404	16	Xã Bá Thước	14923	2026-06-01 15:26:55	2026-06-01 15:26:55
1405	16	Xã Điền Quang	14932	2026-06-01 15:26:55	2026-06-01 15:26:55
1406	16	Xã Điền Lư	14950	2026-06-01 15:26:55	2026-06-01 15:26:55
1407	16	Xã Quý Lương	14953	2026-06-01 15:26:55	2026-06-01 15:26:55
1408	16	Xã Pù Luông	14956	2026-06-01 15:26:55	2026-06-01 15:26:55
1409	16	Xã Cổ Lũng	14959	2026-06-01 15:26:55	2026-06-01 15:26:55
1410	16	Xã Văn Nho	14974	2026-06-01 15:26:55	2026-06-01 15:26:55
1411	16	Xã Thiết Ống	14980	2026-06-01 15:26:55	2026-06-01 15:26:55
1412	16	Xã Trung Hạ	15001	2026-06-01 15:26:55	2026-06-01 15:26:55
1413	16	Xã Tam Thanh	15007	2026-06-01 15:26:55	2026-06-01 15:26:55
1414	16	Xã Sơn Thủy	15010	2026-06-01 15:26:55	2026-06-01 15:26:55
1415	16	Xã Na Mèo	15013	2026-06-01 15:26:55	2026-06-01 15:26:55
1416	16	Xã Quan Sơn	15016	2026-06-01 15:26:55	2026-06-01 15:26:55
1417	16	Xã Tam Lư	15019	2026-06-01 15:26:55	2026-06-01 15:26:55
1418	16	Xã Sơn Điện	15022	2026-06-01 15:26:55	2026-06-01 15:26:55
1419	16	Xã Mường Mìn	15025	2026-06-01 15:26:55	2026-06-01 15:26:55
1420	16	Xã Yên Khương	15031	2026-06-01 15:26:55	2026-06-01 15:26:55
1421	16	Xã Yên Thắng	15034	2026-06-01 15:26:55	2026-06-01 15:26:55
1422	16	Xã Giao An	15043	2026-06-01 15:26:55	2026-06-01 15:26:55
1423	16	Xã Văn Phú	15049	2026-06-01 15:26:55	2026-06-01 15:26:55
1424	16	Xã Linh Sơn	15055	2026-06-01 15:26:55	2026-06-01 15:26:55
1425	16	Xã Đồng Lương	15058	2026-06-01 15:26:55	2026-06-01 15:26:55
1426	16	Xã Ngọc Lặc	15061	2026-06-01 15:26:55	2026-06-01 15:26:55
1427	16	Xã Thạch Lập	15085	2026-06-01 15:26:55	2026-06-01 15:26:55
1428	16	Xã Ngọc Liên	15091	2026-06-01 15:26:55	2026-06-01 15:26:55
1429	16	Xã Nguyệt Ấn	15106	2026-06-01 15:26:55	2026-06-01 15:26:55
1430	16	Xã Kiên Thọ	15112	2026-06-01 15:26:55	2026-06-01 15:26:55
1431	16	Xã Minh Sơn	15124	2026-06-01 15:26:55	2026-06-01 15:26:55
1432	16	Xã Cẩm Thủy	15127	2026-06-01 15:26:55	2026-06-01 15:26:55
1433	16	Xã Cẩm Thạch	15142	2026-06-01 15:26:55	2026-06-01 15:26:55
1434	16	Xã Cẩm Tú	15148	2026-06-01 15:26:55	2026-06-01 15:26:55
1435	16	Xã Cẩm Vân	15163	2026-06-01 15:26:55	2026-06-01 15:26:55
1436	16	Xã Cẩm Tân	15178	2026-06-01 15:26:55	2026-06-01 15:26:55
1437	16	Xã Kim Tân	15187	2026-06-01 15:26:55	2026-06-01 15:26:55
1438	16	Xã Vân Du	15190	2026-06-01 15:26:55	2026-06-01 15:26:55
1439	16	Xã Thạch Quảng	15199	2026-06-01 15:26:55	2026-06-01 15:26:55
1440	16	Xã Thạch Bình	15211	2026-06-01 15:26:55	2026-06-01 15:26:55
1441	16	Xã Thành Vinh	15229	2026-06-01 15:26:55	2026-06-01 15:26:55
1442	16	Xã Ngọc Trạo	15250	2026-06-01 15:26:55	2026-06-01 15:26:55
1443	16	Xã Hà Trung	15271	2026-06-01 15:26:55	2026-06-01 15:26:55
1444	16	Xã Hà Long	15274	2026-06-01 15:26:55	2026-06-01 15:26:55
1445	16	Xã Hoạt Giang	15286	2026-06-01 15:26:55	2026-06-01 15:26:55
1446	16	Xã Lĩnh Toại	15298	2026-06-01 15:26:55	2026-06-01 15:26:55
1447	16	Xã Tống Sơn	15316	2026-06-01 15:26:55	2026-06-01 15:26:55
1448	16	Xã Vĩnh Lộc	15349	2026-06-01 15:26:55	2026-06-01 15:26:55
1449	16	Xã Tây Đô	15361	2026-06-01 15:26:55	2026-06-01 15:26:55
1450	16	Xã Biện Thượng	15382	2026-06-01 15:26:55	2026-06-01 15:26:55
1451	16	Xã Yên Phú	15409	2026-06-01 15:26:55	2026-06-01 15:26:55
1452	16	Xã Quý Lộc	15412	2026-06-01 15:26:55	2026-06-01 15:26:55
1453	16	Xã Yên Trường	15421	2026-06-01 15:26:55	2026-06-01 15:26:55
1454	16	Xã Yên Ninh	15442	2026-06-01 15:26:55	2026-06-01 15:26:55
1455	16	Xã Định Hòa	15448	2026-06-01 15:26:55	2026-06-01 15:26:55
1456	16	Xã Định Tân	15457	2026-06-01 15:26:55	2026-06-01 15:26:55
1457	16	Xã Yên Định	15469	2026-06-01 15:26:55	2026-06-01 15:26:55
1458	16	Xã Thọ Xuân	15499	2026-06-01 15:26:55	2026-06-01 15:26:55
1459	16	Xã Thọ Long	15505	2026-06-01 15:26:55	2026-06-01 15:26:55
1460	16	Xã Xuân Hòa	15520	2026-06-01 15:26:55	2026-06-01 15:26:55
1461	16	Xã Lam Sơn	15544	2026-06-01 15:26:55	2026-06-01 15:26:55
1462	16	Xã Sao Vàng	15553	2026-06-01 15:26:55	2026-06-01 15:26:55
1463	16	Xã Thọ Lập	15568	2026-06-01 15:26:55	2026-06-01 15:26:55
1464	16	Xã Xuân Tín	15574	2026-06-01 15:26:55	2026-06-01 15:26:55
1465	16	Xã Xuân Lập	15592	2026-06-01 15:26:55	2026-06-01 15:26:55
1466	16	Xã Bát Mọt	15607	2026-06-01 15:26:55	2026-06-01 15:26:55
1467	16	Xã Yên Nhân	15610	2026-06-01 15:26:55	2026-06-01 15:26:55
1468	16	Xã Vạn Xuân	15622	2026-06-01 15:26:55	2026-06-01 15:26:55
1469	16	Xã Lương Sơn	15628	2026-06-01 15:26:55	2026-06-01 15:26:55
1470	16	Xã Luận Thành	15634	2026-06-01 15:26:55	2026-06-01 15:26:55
1471	16	Xã Thắng Lộc	15643	2026-06-01 15:26:55	2026-06-01 15:26:55
1472	16	Xã Thường Xuân	15646	2026-06-01 15:26:55	2026-06-01 15:26:55
1473	16	Xã Xuân Chinh	15658	2026-06-01 15:26:55	2026-06-01 15:26:55
1474	16	Xã Tân Thành	15661	2026-06-01 15:26:55	2026-06-01 15:26:55
1475	16	Xã Triệu Sơn	15664	2026-06-01 15:26:55	2026-06-01 15:26:55
1476	16	Xã Thọ Bình	15667	2026-06-01 15:26:55	2026-06-01 15:26:55
1477	16	Xã Hợp Tiến	15682	2026-06-01 15:26:55	2026-06-01 15:26:55
1478	16	Xã Tân Ninh	15715	2026-06-01 15:26:55	2026-06-01 15:26:55
1479	16	Xã Đồng Tiến	15724	2026-06-01 15:26:55	2026-06-01 15:26:55
1480	16	Xã Thọ Ngọc	15754	2026-06-01 15:26:55	2026-06-01 15:26:55
1481	16	Xã Thọ Phú	15763	2026-06-01 15:26:55	2026-06-01 15:26:55
1482	16	Xã An Nông	15766	2026-06-01 15:26:55	2026-06-01 15:26:55
1483	16	Xã Thiệu Hóa	15772	2026-06-01 15:26:55	2026-06-01 15:26:55
1484	16	Xã Thiệu Tiến	15778	2026-06-01 15:26:55	2026-06-01 15:26:55
1485	16	Xã Thiệu Quang	15796	2026-06-01 15:26:55	2026-06-01 15:26:55
1486	16	Xã Thiệu Toán	15820	2026-06-01 15:26:55	2026-06-01 15:26:55
1487	16	Xã Thiệu Trung	15835	2026-06-01 15:26:55	2026-06-01 15:26:55
1488	16	Xã Hoằng Hóa	15865	2026-06-01 15:26:55	2026-06-01 15:26:55
1489	16	Xã Hoằng Giang	15880	2026-06-01 15:26:55	2026-06-01 15:26:55
1490	16	Xã Hoằng Phú	15889	2026-06-01 15:26:55	2026-06-01 15:26:55
1491	16	Xã Hoằng Sơn	15910	2026-06-01 15:26:55	2026-06-01 15:26:55
1492	16	Xã Hoằng Lộc	15961	2026-06-01 15:26:55	2026-06-01 15:26:55
1493	16	Xã Hoằng Châu	15976	2026-06-01 15:26:55	2026-06-01 15:26:55
1494	16	Xã Hoằng Tiến	15991	2026-06-01 15:26:55	2026-06-01 15:26:55
1495	16	Xã Hoằng Thanh	16000	2026-06-01 15:26:55	2026-06-01 15:26:55
1496	16	Xã Hậu Lộc	16012	2026-06-01 15:26:55	2026-06-01 15:26:55
1497	16	Xã Triệu Lộc	16021	2026-06-01 15:26:55	2026-06-01 15:26:55
1498	16	Xã Đông Thành	16033	2026-06-01 15:26:55	2026-06-01 15:26:55
1499	16	Xã Hoa Lộc	16072	2026-06-01 15:26:55	2026-06-01 15:26:55
1500	16	Xã Vạn Lộc	16078	2026-06-01 15:26:55	2026-06-01 15:26:55
1501	16	Xã Nga Sơn	16093	2026-06-01 15:26:55	2026-06-01 15:26:55
1502	16	Xã Tân Tiến	16108	2026-06-01 15:26:55	2026-06-01 15:26:55
1503	16	Xã Nga Thắng	16114	2026-06-01 15:26:55	2026-06-01 15:26:55
1504	16	Xã Hồ Vương	16138	2026-06-01 15:26:55	2026-06-01 15:26:55
1505	16	Xã Nga An	16144	2026-06-01 15:26:55	2026-06-01 15:26:55
1506	16	Xã Ba Đình	16171	2026-06-01 15:26:55	2026-06-01 15:26:55
1507	16	Xã Như Xuân	16174	2026-06-01 15:26:55	2026-06-01 15:26:55
1508	16	Xã Xuân Bình	16177	2026-06-01 15:26:55	2026-06-01 15:26:55
1509	16	Xã Hóa Quỳ	16186	2026-06-01 15:26:55	2026-06-01 15:26:55
1510	16	Xã Thanh Phong	16213	2026-06-01 15:26:55	2026-06-01 15:26:55
1511	16	Xã Thanh Quân	16222	2026-06-01 15:26:55	2026-06-01 15:26:55
1512	16	Xã Thượng Ninh	16225	2026-06-01 15:26:55	2026-06-01 15:26:55
1513	16	Xã Như Thanh	16228	2026-06-01 15:26:55	2026-06-01 15:26:55
1514	16	Xã Xuân Du	16234	2026-06-01 15:26:55	2026-06-01 15:26:55
1515	16	Xã Mậu Lâm	16249	2026-06-01 15:26:55	2026-06-01 15:26:55
1516	16	Xã Xuân Thái	16258	2026-06-01 15:26:55	2026-06-01 15:26:55
1517	16	Xã Yên Thọ	16264	2026-06-01 15:26:55	2026-06-01 15:26:55
1518	16	Xã Thanh Kỳ	16273	2026-06-01 15:26:55	2026-06-01 15:26:55
1519	16	Xã Nông Cống	16279	2026-06-01 15:26:55	2026-06-01 15:26:55
1520	16	Xã Trung Chính	16297	2026-06-01 15:26:55	2026-06-01 15:26:55
1521	16	Xã Thắng Lợi	16309	2026-06-01 15:26:55	2026-06-01 15:26:55
1522	16	Xã Thăng Bình	16342	2026-06-01 15:26:55	2026-06-01 15:26:55
1523	16	Xã Trường Văn	16348	2026-06-01 15:26:55	2026-06-01 15:26:55
1524	16	Xã Tượng Lĩnh	16363	2026-06-01 15:26:55	2026-06-01 15:26:55
1525	16	Xã Công Chính	16369	2026-06-01 15:26:55	2026-06-01 15:26:55
1526	16	Xã Lưu Vệ	16438	2026-06-01 15:26:55	2026-06-01 15:26:55
1527	16	Xã Quảng Yên	16480	2026-06-01 15:26:55	2026-06-01 15:26:55
1528	16	Xã Quảng Chính	16489	2026-06-01 15:26:55	2026-06-01 15:26:55
1529	16	Xã Quảng Ngọc	16498	2026-06-01 15:26:55	2026-06-01 15:26:55
1530	16	Xã Quảng Ninh	16540	2026-06-01 15:26:55	2026-06-01 15:26:55
1531	16	Xã Quảng Bình	16543	2026-06-01 15:26:55	2026-06-01 15:26:55
1532	16	Xã Tiên Trang	16549	2026-06-01 15:26:55	2026-06-01 15:26:55
1533	16	Xã Các Sơn	16591	2026-06-01 15:26:55	2026-06-01 15:26:55
1534	16	Xã Trường Lâm	16636	2026-06-01 15:26:55	2026-06-01 15:26:55
1535	17	Phường Thành Vinh	16681	2026-06-01 15:26:55	2026-06-01 15:26:55
1536	17	Phường Trường Vinh	16690	2026-06-01 15:26:55	2026-06-01 15:26:55
1537	17	Phường Vinh Phú	16702	2026-06-01 15:26:55	2026-06-01 15:26:55
1538	17	Phường Vinh Lộc	16708	2026-06-01 15:26:55	2026-06-01 15:26:55
1539	17	Phường Cửa Lò	16732	2026-06-01 15:26:55	2026-06-01 15:26:55
1540	17	Phường Thái Hòa	16939	2026-06-01 15:26:55	2026-06-01 15:26:55
1541	17	Phường Tây Hiếu	17011	2026-06-01 15:26:55	2026-06-01 15:26:55
1542	17	Phường Hoàng Mai	17110	2026-06-01 15:26:55	2026-06-01 15:26:55
1543	17	Phường Quỳnh Mai	17125	2026-06-01 15:26:55	2026-06-01 15:26:55
1544	17	Phường Tân Mai	17128	2026-06-01 15:26:55	2026-06-01 15:26:55
1545	17	Phường Vinh Hưng	17920	2026-06-01 15:26:55	2026-06-01 15:26:55
1546	17	Xã Quế Phong	16738	2026-06-01 15:26:55	2026-06-01 15:26:55
1547	17	Xã Thông Thụ	16744	2026-06-01 15:26:55	2026-06-01 15:26:55
1548	17	Xã Tiền Phong	16750	2026-06-01 15:26:55	2026-06-01 15:26:55
1549	17	Xã Tri Lễ	16756	2026-06-01 15:26:55	2026-06-01 15:26:55
1550	17	Xã Mường Quàng	16774	2026-06-01 15:26:55	2026-06-01 15:26:55
1551	17	Xã Quỳ Châu	16777	2026-06-01 15:26:55	2026-06-01 15:26:55
1552	17	Xã Châu Tiến	16792	2026-06-01 15:26:55	2026-06-01 15:26:55
1553	17	Xã Hùng Chân	16801	2026-06-01 15:26:55	2026-06-01 15:26:55
1554	17	Xã Châu Bình	16804	2026-06-01 15:26:55	2026-06-01 15:26:55
1555	17	Xã Mường Xén	16813	2026-06-01 15:26:55	2026-06-01 15:26:55
1556	17	Xã Mỹ Lý	16816	2026-06-01 15:26:55	2026-06-01 15:26:55
1557	17	Xã Bắc Lý	16819	2026-06-01 15:26:55	2026-06-01 15:26:55
1558	17	Xã Keng Đu	16822	2026-06-01 15:26:55	2026-06-01 15:26:55
1559	17	Xã Huồi Tụ	16828	2026-06-01 15:26:55	2026-06-01 15:26:55
1560	17	Xã Mường Lống	16831	2026-06-01 15:26:55	2026-06-01 15:26:55
1561	17	Xã Na Loi	16834	2026-06-01 15:26:55	2026-06-01 15:26:55
1562	17	Xã Nậm Cắn	16837	2026-06-01 15:26:55	2026-06-01 15:26:55
1563	17	Xã Hữu Kiệm	16849	2026-06-01 15:26:55	2026-06-01 15:26:55
1564	17	Xã Chiêu Lưu	16855	2026-06-01 15:26:55	2026-06-01 15:26:55
1565	17	Xã Mường Típ	16858	2026-06-01 15:26:55	2026-06-01 15:26:55
1566	17	Xã Na Ngoi	16870	2026-06-01 15:26:55	2026-06-01 15:26:55
1567	17	Xã Tương Dương	16876	2026-06-01 15:26:55	2026-06-01 15:26:55
1568	17	Xã Nhôn Mai	16882	2026-06-01 15:26:55	2026-06-01 15:26:55
1569	17	Xã Hữu Khuông	16885	2026-06-01 15:26:55	2026-06-01 15:26:55
1570	17	Xã Nga My	16903	2026-06-01 15:26:55	2026-06-01 15:26:55
1571	17	Xã Lượng Minh	16906	2026-06-01 15:26:55	2026-06-01 15:26:55
1572	17	Xã Yên Hòa	16909	2026-06-01 15:26:55	2026-06-01 15:26:55
1573	17	Xã Yên Na	16912	2026-06-01 15:26:55	2026-06-01 15:26:55
1574	17	Xã Tam Quang	16933	2026-06-01 15:26:55	2026-06-01 15:26:55
1575	17	Xã Tam Thái	16936	2026-06-01 15:26:55	2026-06-01 15:26:55
1576	17	Xã Nghĩa Đàn	16941	2026-06-01 15:26:55	2026-06-01 15:26:55
1577	17	Xã Nghĩa Lâm	16951	2026-06-01 15:26:55	2026-06-01 15:26:55
1578	17	Xã Nghĩa Thọ	16969	2026-06-01 15:26:55	2026-06-01 15:26:55
1579	17	Xã Nghĩa Hưng	16972	2026-06-01 15:26:55	2026-06-01 15:26:55
1580	17	Xã Nghĩa Mai	16975	2026-06-01 15:26:55	2026-06-01 15:26:55
1581	17	Xã Đông Hiếu	17017	2026-06-01 15:26:55	2026-06-01 15:26:55
1582	17	Xã Nghĩa Lộc	17029	2026-06-01 15:26:55	2026-06-01 15:26:55
1583	17	Xã Nghĩa Khánh	17032	2026-06-01 15:26:55	2026-06-01 15:26:55
1584	17	Xã Quỳ Hợp	17035	2026-06-01 15:26:55	2026-06-01 15:26:55
1585	17	Xã Châu Hồng	17044	2026-06-01 15:26:55	2026-06-01 15:26:55
1586	17	Xã Châu Lộc	17056	2026-06-01 15:26:55	2026-06-01 15:26:55
1587	17	Xã Tam Hợp	17059	2026-06-01 15:26:55	2026-06-01 15:26:55
1588	17	Xã Minh Hợp	17071	2026-06-01 15:26:55	2026-06-01 15:26:55
1589	17	Xã Mường Ham	17077	2026-06-01 15:26:55	2026-06-01 15:26:55
1590	17	Xã Mường Chọng	17089	2026-06-01 15:26:55	2026-06-01 15:26:55
1591	17	Xã Quỳnh Văn	17143	2026-06-01 15:26:55	2026-06-01 15:26:55
1592	17	Xã Quỳnh Tam	17149	2026-06-01 15:26:55	2026-06-01 15:26:55
1593	17	Xã Quỳnh Sơn	17170	2026-06-01 15:26:55	2026-06-01 15:26:55
1594	17	Xã Quỳnh Anh	17176	2026-06-01 15:26:55	2026-06-01 15:26:55
1595	17	Xã Quỳnh Lưu	17179	2026-06-01 15:26:55	2026-06-01 15:26:55
1596	17	Xã Quỳnh Phú	17212	2026-06-01 15:26:55	2026-06-01 15:26:55
1597	17	Xã Quỳnh Thắng	17224	2026-06-01 15:26:55	2026-06-01 15:26:55
1598	17	Xã Bình Chuẩn	17230	2026-06-01 15:26:55	2026-06-01 15:26:55
1599	17	Xã Mậu Thạch	17239	2026-06-01 15:26:55	2026-06-01 15:26:55
1600	17	Xã Cam Phục	17242	2026-06-01 15:26:55	2026-06-01 15:26:55
1601	17	Xã Châu Khê	17248	2026-06-01 15:26:55	2026-06-01 15:26:55
1602	17	Xã Con Cuông	17254	2026-06-01 15:26:55	2026-06-01 15:26:55
1603	17	Xã Môn Sơn	17263	2026-06-01 15:26:55	2026-06-01 15:26:55
1604	17	Xã Tân Kỳ	17266	2026-06-01 15:26:55	2026-06-01 15:26:55
1605	17	Xã Tân Phú	17272	2026-06-01 15:26:55	2026-06-01 15:26:55
1606	17	Xã Giai Xuân	17278	2026-06-01 15:26:55	2026-06-01 15:26:55
1607	17	Xã Nghĩa Đồng	17284	2026-06-01 15:26:55	2026-06-01 15:26:55
1608	17	Xã Tiên Đồng	17287	2026-06-01 15:26:55	2026-06-01 15:26:55
1609	17	Xã Tân An	17305	2026-06-01 15:26:55	2026-06-01 15:26:55
1610	17	Xã Nghĩa Hành	17326	2026-06-01 15:26:55	2026-06-01 15:26:55
1611	17	Xã Anh Sơn	17329	2026-06-01 15:26:55	2026-06-01 15:26:55
1612	17	Xã Thành Bình Thọ	17335	2026-06-01 15:26:55	2026-06-01 15:26:55
1613	17	Xã Nhân Hòa	17344	2026-06-01 15:26:55	2026-06-01 15:26:55
1614	17	Xã Vĩnh Tường	17357	2026-06-01 15:26:55	2026-06-01 15:26:55
1615	17	Xã Anh Sơn Đông	17365	2026-06-01 15:26:55	2026-06-01 15:26:55
1616	17	Xã Yên Xuân	17380	2026-06-01 15:26:56	2026-06-01 15:26:56
1617	17	Xã Hùng Châu	17395	2026-06-01 15:26:56	2026-06-01 15:26:56
1618	17	Xã Đức Châu	17416	2026-06-01 15:26:56	2026-06-01 15:26:56
1619	17	Xã Hải Châu	17419	2026-06-01 15:26:56	2026-06-01 15:26:56
1620	17	Xã Quảng Châu	17443	2026-06-01 15:26:56	2026-06-01 15:26:56
1621	17	Xã Diễn Châu	17464	2026-06-01 15:26:56	2026-06-01 15:26:56
1622	17	Xã Minh Châu	17476	2026-06-01 15:26:56	2026-06-01 15:26:56
1623	17	Xã An Châu	17479	2026-06-01 15:26:56	2026-06-01 15:26:56
1624	17	Xã Tân Châu	17488	2026-06-01 15:26:56	2026-06-01 15:26:56
1625	17	Xã Yên Thành	17506	2026-06-01 15:26:56	2026-06-01 15:26:56
1626	17	Xã Bình Minh	17515	2026-06-01 15:26:56	2026-06-01 15:26:56
1627	17	Xã Quang Đồng	17521	2026-06-01 15:26:56	2026-06-01 15:26:56
1628	17	Xã Giai Lạc	17524	2026-06-01 15:26:56	2026-06-01 15:26:56
1629	17	Xã Đông Thành	17530	2026-06-01 15:26:56	2026-06-01 15:26:56
1630	17	Xã Vân Du	17560	2026-06-01 15:26:56	2026-06-01 15:26:56
1631	17	Xã Quan Thành	17569	2026-06-01 15:26:56	2026-06-01 15:26:56
1632	17	Xã Hợp Minh	17605	2026-06-01 15:26:56	2026-06-01 15:26:56
1633	17	Xã Vân Tụ	17611	2026-06-01 15:26:56	2026-06-01 15:26:56
1634	17	Xã Bạch Ngọc	17623	2026-06-01 15:26:56	2026-06-01 15:26:56
1635	17	Xã Lương Sơn	17641	2026-06-01 15:26:56	2026-06-01 15:26:56
1636	17	Xã Đô Lương	17662	2026-06-01 15:26:56	2026-06-01 15:26:56
1637	17	Xã Văn Hiến	17677	2026-06-01 15:26:56	2026-06-01 15:26:56
1638	17	Xã Thuần Trung	17689	2026-06-01 15:26:56	2026-06-01 15:26:56
1639	17	Xã Bạch Hà	17707	2026-06-01 15:26:56	2026-06-01 15:26:56
1640	17	Xã Đại Đồng	17713	2026-06-01 15:26:56	2026-06-01 15:26:56
1641	17	Xã Hạnh Lâm	17722	2026-06-01 15:26:56	2026-06-01 15:26:56
1642	17	Xã Cát Ngạn	17728	2026-06-01 15:26:56	2026-06-01 15:26:56
1643	17	Xã Tam Đồng	17743	2026-06-01 15:26:56	2026-06-01 15:26:56
1644	17	Xã Sơn Lâm	17759	2026-06-01 15:26:56	2026-06-01 15:26:56
1645	17	Xã Hoa Quân	17770	2026-06-01 15:26:56	2026-06-01 15:26:56
1646	17	Xã Xuân Lâm	17779	2026-06-01 15:26:56	2026-06-01 15:26:56
1647	17	Xã Kim Bảng	17791	2026-06-01 15:26:56	2026-06-01 15:26:56
1648	17	Xã Bích Hào	17818	2026-06-01 15:26:56	2026-06-01 15:26:56
1649	17	Xã Nghi Lộc	17827	2026-06-01 15:26:56	2026-06-01 15:26:56
1650	17	Xã Hải Lộc	17833	2026-06-01 15:26:56	2026-06-01 15:26:56
1651	17	Xã Thần Lĩnh	17842	2026-06-01 15:26:56	2026-06-01 15:26:56
1652	17	Xã Văn Kiều	17854	2026-06-01 15:26:56	2026-06-01 15:26:56
1653	17	Xã Phúc Lộc	17857	2026-06-01 15:26:56	2026-06-01 15:26:56
1654	17	Xã Trung Lộc	17866	2026-06-01 15:26:56	2026-06-01 15:26:56
1655	17	Xã Đông Lộc	17878	2026-06-01 15:26:56	2026-06-01 15:26:56
1656	17	Xã Nam Đàn	17935	2026-06-01 15:26:56	2026-06-01 15:26:56
1657	17	Xã Đại Huệ	17944	2026-06-01 15:26:56	2026-06-01 15:26:56
1658	17	Xã Vạn An	17950	2026-06-01 15:26:56	2026-06-01 15:26:56
1659	17	Xã Kim Liên	17971	2026-06-01 15:26:56	2026-06-01 15:26:56
1660	17	Xã Thiên Nhẫn	17989	2026-06-01 15:26:56	2026-06-01 15:26:56
1661	17	Xã Hưng Nguyên	18001	2026-06-01 15:26:56	2026-06-01 15:26:56
1662	17	Xã Yên Trung	18007	2026-06-01 15:26:56	2026-06-01 15:26:56
1663	17	Xã Hưng Nguyên Nam	18028	2026-06-01 15:26:56	2026-06-01 15:26:56
1664	17	Xã Lam Thành	18040	2026-06-01 15:26:56	2026-06-01 15:26:56
1665	18	Phường Thành Sen	18073	2026-06-01 15:26:56	2026-06-01 15:26:56
1666	18	Phường Trần Phú	18100	2026-06-01 15:26:56	2026-06-01 15:26:56
1667	18	Phường Bắc Hồng Lĩnh	18115	2026-06-01 15:26:56	2026-06-01 15:26:56
1668	18	Phường Nam Hồng Lĩnh	18118	2026-06-01 15:26:56	2026-06-01 15:26:56
1669	18	Phường Hà Huy Tập	18652	2026-06-01 15:26:56	2026-06-01 15:26:56
1670	18	Phường Sông Trí	18754	2026-06-01 15:26:56	2026-06-01 15:26:56
1671	18	Phường Hải Ninh	18781	2026-06-01 15:26:56	2026-06-01 15:26:56
1672	18	Phường Vũng Áng	18823	2026-06-01 15:26:56	2026-06-01 15:26:56
1673	18	Phường Hoành Sơn	18832	2026-06-01 15:26:56	2026-06-01 15:26:56
1674	18	Xã Hương Sơn	18133	2026-06-01 15:26:56	2026-06-01 15:26:56
1675	18	Xã Sơn Hồng	18160	2026-06-01 15:26:56	2026-06-01 15:26:56
1676	18	Xã Sơn Tiến	18163	2026-06-01 15:26:56	2026-06-01 15:26:56
1677	18	Xã Sơn Tây	18172	2026-06-01 15:26:56	2026-06-01 15:26:56
1678	18	Xã Sơn Giang	18184	2026-06-01 15:26:56	2026-06-01 15:26:56
1679	18	Xã Sơn Kim 1	18196	2026-06-01 15:26:56	2026-06-01 15:26:56
1680	18	Xã Sơn Kim 2	18199	2026-06-01 15:26:56	2026-06-01 15:26:56
1681	18	Xã Tứ Mỹ	18202	2026-06-01 15:26:56	2026-06-01 15:26:56
1682	18	Xã Kim Hoa	18223	2026-06-01 15:26:56	2026-06-01 15:26:56
1683	18	Xã Đức Thọ	18229	2026-06-01 15:26:56	2026-06-01 15:26:56
1684	18	Xã Đức Minh	18244	2026-06-01 15:26:56	2026-06-01 15:26:56
1685	18	Xã Đức Quang	18262	2026-06-01 15:26:56	2026-06-01 15:26:56
1686	18	Xã Đức Thịnh	18277	2026-06-01 15:26:56	2026-06-01 15:26:56
1687	18	Xã Đức Đồng	18304	2026-06-01 15:26:56	2026-06-01 15:26:56
1688	18	Xã Vũ Quang	18313	2026-06-01 15:26:56	2026-06-01 15:26:56
1689	18	Xã Mai Hoa	18322	2026-06-01 15:26:56	2026-06-01 15:26:56
1690	18	Xã Thượng Đức	18328	2026-06-01 15:26:56	2026-06-01 15:26:56
1691	18	Xã Nghi Xuân	18352	2026-06-01 15:26:56	2026-06-01 15:26:56
1692	18	Xã Đan Hải	18364	2026-06-01 15:26:56	2026-06-01 15:26:56
1693	18	Xã Tiên Điền	18373	2026-06-01 15:26:56	2026-06-01 15:26:56
1694	18	Xã Cổ Đạm	18394	2026-06-01 15:26:56	2026-06-01 15:26:56
1695	18	Xã Can Lộc	18406	2026-06-01 15:26:56	2026-06-01 15:26:56
1696	18	Xã Hồng Lộc	18409	2026-06-01 15:26:56	2026-06-01 15:26:56
1697	18	Xã Tùng Lộc	18418	2026-06-01 15:26:56	2026-06-01 15:26:56
1698	18	Xã Trường Lưu	18436	2026-06-01 15:26:56	2026-06-01 15:26:56
1699	18	Xã Gia Hanh	18466	2026-06-01 15:26:56	2026-06-01 15:26:56
1700	18	Xã Xuân Lộc	18481	2026-06-01 15:26:56	2026-06-01 15:26:56
1701	18	Xã Đồng Lộc	18484	2026-06-01 15:26:56	2026-06-01 15:26:56
1702	18	Xã Hương Khê	18496	2026-06-01 15:26:56	2026-06-01 15:26:56
1703	18	Xã Hà Linh	18502	2026-06-01 15:26:56	2026-06-01 15:26:56
1704	18	Xã Hương Bình	18523	2026-06-01 15:26:56	2026-06-01 15:26:56
1705	18	Xã Hương Phố	18532	2026-06-01 15:26:56	2026-06-01 15:26:56
1706	18	Xã Hương Xuân	18544	2026-06-01 15:26:56	2026-06-01 15:26:56
1707	18	Xã Phúc Trạch	18547	2026-06-01 15:26:56	2026-06-01 15:26:56
1708	18	Xã Hương Đô	18550	2026-06-01 15:26:56	2026-06-01 15:26:56
1709	18	Xã Thạch Hà	18562	2026-06-01 15:26:56	2026-06-01 15:26:56
1710	18	Xã Lộc Hà	18568	2026-06-01 15:26:56	2026-06-01 15:26:56
1711	18	Xã Mai Phụ	18583	2026-06-01 15:26:56	2026-06-01 15:26:56
1712	18	Xã Đông Kinh	18586	2026-06-01 15:26:56	2026-06-01 15:26:56
1713	18	Xã Việt Xuyên	18601	2026-06-01 15:26:56	2026-06-01 15:26:56
1714	18	Xã Thạch Khê	18604	2026-06-01 15:26:56	2026-06-01 15:26:56
1715	18	Xã Đồng Tiến	18619	2026-06-01 15:26:56	2026-06-01 15:26:56
1716	18	Xã Thạch Lạc	18628	2026-06-01 15:26:56	2026-06-01 15:26:56
1717	18	Xã Toàn Lưu	18634	2026-06-01 15:26:56	2026-06-01 15:26:56
1718	18	Xã Thạch Xuân	18667	2026-06-01 15:26:56	2026-06-01 15:26:56
1719	18	Xã Cẩm Xuyên	18673	2026-06-01 15:26:56	2026-06-01 15:26:56
1720	18	Xã Thiên Cầm	18676	2026-06-01 15:26:56	2026-06-01 15:26:56
1721	18	Xã Yên Hòa	18682	2026-06-01 15:26:56	2026-06-01 15:26:56
1722	18	Xã Cẩm Bình	18685	2026-06-01 15:26:56	2026-06-01 15:26:56
1723	18	Xã Cẩm Hưng	18736	2026-06-01 15:26:56	2026-06-01 15:26:56
1724	18	Xã Cẩm Duệ	18739	2026-06-01 15:26:56	2026-06-01 15:26:56
1725	18	Xã Cẩm Trung	18742	2026-06-01 15:26:56	2026-06-01 15:26:56
1726	18	Xã Cẩm Lạc	18748	2026-06-01 15:26:56	2026-06-01 15:26:56
1727	18	Xã Kỳ Xuân	18766	2026-06-01 15:26:56	2026-06-01 15:26:56
1728	18	Xã Kỳ Anh	18775	2026-06-01 15:26:56	2026-06-01 15:26:56
1729	18	Xã Kỳ Văn	18787	2026-06-01 15:26:56	2026-06-01 15:26:56
1730	18	Xã Kỳ Khang	18790	2026-06-01 15:26:56	2026-06-01 15:26:56
1731	18	Xã Kỳ Hoa	18814	2026-06-01 15:26:56	2026-06-01 15:26:56
1732	18	Xã Kỳ Lạc	18838	2026-06-01 15:26:56	2026-06-01 15:26:56
1733	18	Xã Kỳ Thượng	18844	2026-06-01 15:26:56	2026-06-01 15:26:56
1734	19	Phường Đồng Thuận	18859	2026-06-01 15:26:56	2026-06-01 15:26:56
1735	19	Phường Đồng Sơn	18871	2026-06-01 15:26:56	2026-06-01 15:26:56
1736	19	Phường Đồng Hới	18880	2026-06-01 15:26:56	2026-06-01 15:26:56
1737	19	Phường Ba Đồn	19009	2026-06-01 15:26:56	2026-06-01 15:26:56
1738	19	Phường Bắc Gianh	19066	2026-06-01 15:26:56	2026-06-01 15:26:56
1739	19	Phường Đông Hà	19333	2026-06-01 15:26:56	2026-06-01 15:26:56
1740	19	Phường Nam Đông Hà	19351	2026-06-01 15:26:56	2026-06-01 15:26:56
1741	19	Phường Quảng Trị	19360	2026-06-01 15:26:56	2026-06-01 15:26:56
1742	19	Xã Minh Hóa	18901	2026-06-01 15:26:56	2026-06-01 15:26:56
1743	19	Xã Dân Hóa	18904	2026-06-01 15:26:56	2026-06-01 15:26:56
1744	19	Xã Tân Thành	18919	2026-06-01 15:26:56	2026-06-01 15:26:56
1745	19	Xã Kim Điền	18922	2026-06-01 15:26:56	2026-06-01 15:26:56
1746	19	Xã Kim Phú	18943	2026-06-01 15:26:56	2026-06-01 15:26:56
1747	19	Xã Đồng Lê	18949	2026-06-01 15:26:56	2026-06-01 15:26:56
1748	19	Xã Tuyên Sơn	18952	2026-06-01 15:26:56	2026-06-01 15:26:56
1749	19	Xã Tuyên Lâm	18958	2026-06-01 15:26:56	2026-06-01 15:26:56
1750	19	Xã Tuyên Phú	18985	2026-06-01 15:26:56	2026-06-01 15:26:56
1751	19	Xã Tuyên Bình	18991	2026-06-01 15:26:56	2026-06-01 15:26:56
1752	19	Xã Tuyên Hóa	18997	2026-06-01 15:26:56	2026-06-01 15:26:56
1753	19	Xã Phú Trạch	19021	2026-06-01 15:26:56	2026-06-01 15:26:56
1754	19	Xã Trung Thuần	19030	2026-06-01 15:26:56	2026-06-01 15:26:56
1755	19	Xã Hòa Trạch	19033	2026-06-01 15:26:56	2026-06-01 15:26:56
1756	19	Xã Tân Gianh	19051	2026-06-01 15:26:56	2026-06-01 15:26:56
1757	19	Xã Quảng Trạch	19057	2026-06-01 15:26:56	2026-06-01 15:26:56
1758	19	Xã Nam Ba Đồn	19075	2026-06-01 15:26:56	2026-06-01 15:26:56
1759	19	Xã Nam Gianh	19093	2026-06-01 15:26:56	2026-06-01 15:26:56
1760	19	Xã Hoàn Lão	19111	2026-06-01 15:26:56	2026-06-01 15:26:56
1761	19	Xã Bắc Trạch	19126	2026-06-01 15:26:56	2026-06-01 15:26:56
1762	19	Xã Phong Nha	19138	2026-06-01 15:26:56	2026-06-01 15:26:56
1763	19	Xã Bố Trạch	19141	2026-06-01 15:26:56	2026-06-01 15:26:56
1764	19	Xã Thượng Trạch	19147	2026-06-01 15:26:56	2026-06-01 15:26:56
1765	19	Xã Đông Trạch	19159	2026-06-01 15:26:56	2026-06-01 15:26:56
1766	19	Xã Nam Trạch	19198	2026-06-01 15:26:56	2026-06-01 15:26:56
1767	19	Xã Trường Sơn	19204	2026-06-01 15:26:56	2026-06-01 15:26:56
1768	19	Xã Quảng Ninh	19207	2026-06-01 15:26:56	2026-06-01 15:26:56
1769	19	Xã Ninh Châu	19225	2026-06-01 15:26:56	2026-06-01 15:26:56
1770	19	Xã Trường Ninh	19237	2026-06-01 15:26:56	2026-06-01 15:26:56
1771	19	Xã Lệ Ninh	19246	2026-06-01 15:26:56	2026-06-01 15:26:56
1772	19	Xã Lệ Thủy	19249	2026-06-01 15:26:56	2026-06-01 15:26:56
1773	19	Xã Cam Hồng	19255	2026-06-01 15:26:56	2026-06-01 15:26:56
1774	19	Xã Sen Ngư	19288	2026-06-01 15:26:56	2026-06-01 15:26:56
1775	19	Xã Tân Mỹ	19291	2026-06-01 15:26:56	2026-06-01 15:26:56
1776	19	Xã Trường Phú	19309	2026-06-01 15:26:56	2026-06-01 15:26:56
1777	19	Xã Kim Ngân	19318	2026-06-01 15:26:56	2026-06-01 15:26:56
1778	19	Xã Vĩnh Linh	19363	2026-06-01 15:26:56	2026-06-01 15:26:56
1779	19	Xã Bến Quan	19366	2026-06-01 15:26:56	2026-06-01 15:26:56
1780	19	Xã Vĩnh Hoàng	19372	2026-06-01 15:26:56	2026-06-01 15:26:56
1781	19	Xã Vĩnh Thủy	19405	2026-06-01 15:26:56	2026-06-01 15:26:56
1782	19	Xã Cửa Tùng	19414	2026-06-01 15:26:56	2026-06-01 15:26:56
1783	19	Xã Khe Sanh	19429	2026-06-01 15:26:56	2026-06-01 15:26:56
1784	19	Xã Lao Bảo	19432	2026-06-01 15:26:56	2026-06-01 15:26:56
1785	19	Xã Hướng Lập	19435	2026-06-01 15:26:56	2026-06-01 15:26:56
1786	19	Xã Hướng Phùng	19441	2026-06-01 15:26:56	2026-06-01 15:26:56
1787	19	Xã Tân Lập	19462	2026-06-01 15:26:56	2026-06-01 15:26:56
1788	19	Xã A Dơi	19483	2026-06-01 15:26:56	2026-06-01 15:26:56
1789	19	Xã Lìa	19489	2026-06-01 15:26:56	2026-06-01 15:26:56
1790	19	Xã Gio Linh	19495	2026-06-01 15:26:56	2026-06-01 15:26:56
1791	19	Xã Cửa Việt	19496	2026-06-01 15:26:56	2026-06-01 15:26:56
1792	19	Xã Bến Hải	19501	2026-06-01 15:26:56	2026-06-01 15:26:56
1793	19	Xã Cồn Tiên	19537	2026-06-01 15:26:56	2026-06-01 15:26:56
1794	19	Xã Hướng Hiệp	19555	2026-06-01 15:26:56	2026-06-01 15:26:56
1795	19	Xã Đakrông	19564	2026-06-01 15:26:56	2026-06-01 15:26:56
1796	19	Xã Ba Lòng	19567	2026-06-01 15:26:56	2026-06-01 15:26:56
1797	19	Xã Tà Rụt	19588	2026-06-01 15:26:56	2026-06-01 15:26:56
1798	19	Xã La Lay	19594	2026-06-01 15:26:56	2026-06-01 15:26:56
1799	19	Xã Cam Lộ	19597	2026-06-01 15:26:56	2026-06-01 15:26:56
1800	19	Xã Hiếu Giang	19603	2026-06-01 15:26:56	2026-06-01 15:26:56
1801	19	Xã Triệu Phong	19624	2026-06-01 15:26:56	2026-06-01 15:26:56
1802	19	Xã Nam Cửa Việt	19639	2026-06-01 15:26:56	2026-06-01 15:26:56
1803	19	Xã Triệu Bình	19645	2026-06-01 15:26:56	2026-06-01 15:26:56
1804	19	Xã Triệu Cơ	19654	2026-06-01 15:26:56	2026-06-01 15:26:56
1805	19	Xã Ái Tử	19669	2026-06-01 15:26:56	2026-06-01 15:26:56
1806	19	Xã Diên Sanh	19681	2026-06-01 15:26:56	2026-06-01 15:26:56
1807	19	Xã Vĩnh Định	19699	2026-06-01 15:26:56	2026-06-01 15:26:56
1808	19	Xã Hải Lăng	19702	2026-06-01 15:26:56	2026-06-01 15:26:56
1809	19	Xã Nam Hải Lăng	19735	2026-06-01 15:26:56	2026-06-01 15:26:56
1810	19	Xã Mỹ Thủy	19741	2026-06-01 15:26:56	2026-06-01 15:26:56
1811	19	Đặc khu Cồn Cỏ	19742	2026-06-01 15:26:56	2026-06-01 15:26:56
1812	20	Phường Phú Xuân	19753	2026-06-01 15:26:56	2026-06-01 15:26:56
1813	20	Phường Kim Long	19774	2026-06-01 15:26:56	2026-06-01 15:26:56
1814	20	Phường Vỹ Dạ	19777	2026-06-01 15:26:56	2026-06-01 15:26:56
1815	20	Phường Thuận Hóa	19789	2026-06-01 15:26:56	2026-06-01 15:26:56
1816	20	Phường Hương An	19804	2026-06-01 15:26:56	2026-06-01 15:26:56
1817	20	Phường Thủy Xuân	19813	2026-06-01 15:26:56	2026-06-01 15:26:56
1818	20	Phường An Cựu	19815	2026-06-01 15:26:56	2026-06-01 15:26:56
1819	20	Phường Phong Điền	19819	2026-06-01 15:26:56	2026-06-01 15:26:56
1820	20	Phường Phong Phú	19828	2026-06-01 15:26:56	2026-06-01 15:26:56
1821	20	Phường Phong Dinh	19831	2026-06-01 15:26:56	2026-06-01 15:26:56
1822	20	Phường Phong Thái	19858	2026-06-01 15:26:56	2026-06-01 15:26:56
1823	20	Phường Phong Quảng	19873	2026-06-01 15:26:56	2026-06-01 15:26:56
1824	20	Phường Thuận An	19900	2026-06-01 15:26:56	2026-06-01 15:26:56
1825	20	Phường Dương Nỗ	19909	2026-06-01 15:26:56	2026-06-01 15:26:56
1826	20	Phường Mỹ Thượng	19930	2026-06-01 15:26:56	2026-06-01 15:26:56
1827	20	Phường Phú Bài	19960	2026-06-01 15:26:56	2026-06-01 15:26:56
1828	20	Phường Thanh Thủy	19969	2026-06-01 15:26:56	2026-06-01 15:26:56
1829	20	Phường Hương Thủy	19975	2026-06-01 15:26:56	2026-06-01 15:26:56
1830	20	Phường Hương Trà	19996	2026-06-01 15:26:56	2026-06-01 15:26:56
1831	20	Phường Hóa Châu	20014	2026-06-01 15:26:56	2026-06-01 15:26:56
1832	20	Phường Kim Trà	20017	2026-06-01 15:26:56	2026-06-01 15:26:56
1833	20	Xã Quảng Điền	19867	2026-06-01 15:26:56	2026-06-01 15:26:56
1834	20	Xã Đan Điền	19885	2026-06-01 15:26:56	2026-06-01 15:26:56
1835	20	Xã Phú Hồ	19918	2026-06-01 15:26:56	2026-06-01 15:26:56
1836	20	Xã Phú Vang	19942	2026-06-01 15:26:56	2026-06-01 15:26:56
1837	20	Xã Phú Vinh	19945	2026-06-01 15:26:56	2026-06-01 15:26:56
1838	20	Xã Bình Điền	20035	2026-06-01 15:26:56	2026-06-01 15:26:56
1839	20	Xã A Lưới 2	20044	2026-06-01 15:26:56	2026-06-01 15:26:56
1840	20	Xã A Lưới 5	20050	2026-06-01 15:26:56	2026-06-01 15:26:56
1841	20	Xã A Lưới 1	20056	2026-06-01 15:26:56	2026-06-01 15:26:56
1842	20	Xã A Lưới 3	20071	2026-06-01 15:26:56	2026-06-01 15:26:56
1843	20	Xã A Lưới 4	20101	2026-06-01 15:26:56	2026-06-01 15:26:56
1844	20	Xã Phú Lộc	20107	2026-06-01 15:26:56	2026-06-01 15:26:56
1845	20	Xã Vinh Lộc	20122	2026-06-01 15:26:56	2026-06-01 15:26:56
1846	20	Xã Hưng Lộc	20131	2026-06-01 15:26:56	2026-06-01 15:26:56
1847	20	Xã Chân Mây-Lăng Cô	20137	2026-06-01 15:26:56	2026-06-01 15:26:56
1848	20	Xã Lộc An	20140	2026-06-01 15:26:56	2026-06-01 15:26:56
1849	20	Xã Khe Tre	20161	2026-06-01 15:26:56	2026-06-01 15:26:56
1850	20	Xã Nam Đông	20179	2026-06-01 15:26:56	2026-06-01 15:26:56
1851	20	Xã Long Quảng	20182	2026-06-01 15:26:56	2026-06-01 15:26:56
1852	21	Phường Hải Vân	20194	2026-06-01 15:26:56	2026-06-01 15:26:56
1853	21	Phường Liên Chiểu	20197	2026-06-01 15:26:56	2026-06-01 15:26:56
1854	21	Phường Hòa Khánh	20200	2026-06-01 15:26:56	2026-06-01 15:26:56
1855	21	Phường Thanh Khê	20209	2026-06-01 15:26:56	2026-06-01 15:26:56
1856	21	Phường Hải Châu	20242	2026-06-01 15:26:56	2026-06-01 15:26:56
1857	21	Phường Hòa Cường	20257	2026-06-01 15:26:56	2026-06-01 15:26:56
1858	21	Phường Cẩm Lệ	20260	2026-06-01 15:26:56	2026-06-01 15:26:56
1859	21	Phường Sơn Trà	20263	2026-06-01 15:26:56	2026-06-01 15:26:56
1860	21	Phường An Hải	20275	2026-06-01 15:26:56	2026-06-01 15:26:56
1861	21	Phường Ngũ Hành Sơn	20285	2026-06-01 15:26:56	2026-06-01 15:26:56
1862	21	Phường An Khê	20305	2026-06-01 15:26:56	2026-06-01 15:26:56
1863	21	Phường Hòa Xuân	20314	2026-06-01 15:26:56	2026-06-01 15:26:56
1864	21	Phường Bàn Thạch	20335	2026-06-01 15:26:56	2026-06-01 15:26:56
1865	21	Phường Tam Kỳ	20341	2026-06-01 15:26:56	2026-06-01 15:26:56
1866	21	Phường Hương Trà	20350	2026-06-01 15:26:56	2026-06-01 15:26:56
1867	21	Phường Quảng Phú	20356	2026-06-01 15:26:56	2026-06-01 15:26:56
1868	21	Phường Hội An Tây	20401	2026-06-01 15:26:56	2026-06-01 15:26:56
1869	21	Phường Hội An	20410	2026-06-01 15:26:56	2026-06-01 15:26:56
1870	21	Phường Hội An Đông	20413	2026-06-01 15:26:56	2026-06-01 15:26:56
1871	21	Phường Điện Bàn	20551	2026-06-01 15:26:56	2026-06-01 15:26:56
1872	21	Phường Điện Bàn Bắc	20557	2026-06-01 15:26:56	2026-06-01 15:26:56
1873	21	Phường An Thắng	20575	2026-06-01 15:26:56	2026-06-01 15:26:56
1874	21	Phường Điện Bàn Đông	20579	2026-06-01 15:26:56	2026-06-01 15:26:56
1875	21	Xã Bà Nà	20308	2026-06-01 15:26:56	2026-06-01 15:26:56
1876	21	Xã Hòa Vang	20320	2026-06-01 15:26:56	2026-06-01 15:26:56
1877	21	Xã Hòa Tiến	20332	2026-06-01 15:26:56	2026-06-01 15:26:56
1878	21	Xã Chiến Đàn	20364	2026-06-01 15:26:56	2026-06-01 15:26:56
1879	21	Xã Tây Hồ	20380	2026-06-01 15:26:56	2026-06-01 15:26:56
1880	21	Xã Phú Ninh	20392	2026-06-01 15:26:56	2026-06-01 15:26:56
1881	21	Xã Tân Hiệp	20434	2026-06-01 15:26:56	2026-06-01 15:26:56
1882	21	Xã Hùng Sơn	20443	2026-06-01 15:26:56	2026-06-01 15:26:56
1883	21	Xã Tây Giang	20455	2026-06-01 15:26:56	2026-06-01 15:26:56
1884	21	Xã A Vương	20458	2026-06-01 15:26:56	2026-06-01 15:26:56
1885	21	Xã Đông Giang	20467	2026-06-01 15:26:56	2026-06-01 15:26:56
1886	21	Xã Sông Kôn	20476	2026-06-01 15:26:56	2026-06-01 15:26:56
1887	21	Xã Sông Vàng	20485	2026-06-01 15:26:56	2026-06-01 15:26:56
1888	21	Xã Bến Hiên	20494	2026-06-01 15:26:56	2026-06-01 15:26:56
1889	21	Xã Đại Lộc	20500	2026-06-01 15:26:56	2026-06-01 15:26:56
1890	21	Xã Thượng Đức	20506	2026-06-01 15:26:56	2026-06-01 15:26:56
1891	21	Xã Hà Nha	20515	2026-06-01 15:26:56	2026-06-01 15:26:56
1892	21	Xã Vu Gia	20539	2026-06-01 15:26:56	2026-06-01 15:26:56
1893	21	Xã Phú Thuận	20542	2026-06-01 15:26:56	2026-06-01 15:26:56
1894	21	Xã Điện Bàn Tây	20569	2026-06-01 15:26:56	2026-06-01 15:26:56
1895	21	Xã Gò Nổi	20587	2026-06-01 15:26:56	2026-06-01 15:26:56
1896	21	Xã Nam Phước	20599	2026-06-01 15:26:56	2026-06-01 15:26:56
1897	21	Xã Thu Bồn	20611	2026-06-01 15:26:56	2026-06-01 15:26:56
1898	21	Xã Duy Xuyên	20623	2026-06-01 15:26:56	2026-06-01 15:26:56
1899	21	Xã Duy Nghĩa	20635	2026-06-01 15:26:56	2026-06-01 15:26:56
1900	21	Xã Quế Sơn	20641	2026-06-01 15:26:56	2026-06-01 15:26:56
1901	21	Xã Xuân Phú	20650	2026-06-01 15:26:56	2026-06-01 15:26:56
1902	21	Xã Nông Sơn	20656	2026-06-01 15:26:56	2026-06-01 15:26:56
1903	21	Xã Quế Sơn Trung	20662	2026-06-01 15:26:56	2026-06-01 15:26:56
1904	21	Xã Quế Phước	20669	2026-06-01 15:26:56	2026-06-01 15:26:56
1905	21	Xã Thạnh Mỹ	20695	2026-06-01 15:26:56	2026-06-01 15:26:56
1906	21	Xã La Êê	20698	2026-06-01 15:26:56	2026-06-01 15:26:56
1907	21	Xã La Dêê	20704	2026-06-01 15:26:56	2026-06-01 15:26:56
1908	21	Xã Nam Giang	20707	2026-06-01 15:26:56	2026-06-01 15:26:56
1909	21	Xã Bến Giằng	20710	2026-06-01 15:26:56	2026-06-01 15:26:56
1910	21	Xã Đắc Pring	20716	2026-06-01 15:26:56	2026-06-01 15:26:56
1911	21	Xã Khâm Đức	20722	2026-06-01 15:26:56	2026-06-01 15:26:56
1912	21	Xã Phước Hiệp	20728	2026-06-01 15:26:56	2026-06-01 15:26:56
1913	21	Xã Phước Năng	20734	2026-06-01 15:26:56	2026-06-01 15:26:56
1914	21	Xã Phước Chánh	20740	2026-06-01 15:26:56	2026-06-01 15:26:56
1915	21	Xã Phước Thành	20752	2026-06-01 15:26:56	2026-06-01 15:26:56
1916	21	Xã Việt An	20767	2026-06-01 15:26:56	2026-06-01 15:26:56
1917	21	Xã Phước Trà	20770	2026-06-01 15:26:56	2026-06-01 15:26:56
1918	21	Xã Hiệp Đức	20779	2026-06-01 15:26:56	2026-06-01 15:26:56
1919	21	Xã Thăng Bình	20791	2026-06-01 15:26:56	2026-06-01 15:26:56
1920	21	Xã Thăng An	20794	2026-06-01 15:26:56	2026-06-01 15:26:56
1921	21	Xã Đồng Dương	20818	2026-06-01 15:26:56	2026-06-01 15:26:56
1922	21	Xã Thăng Phú	20827	2026-06-01 15:26:56	2026-06-01 15:26:56
1923	21	Xã Thăng Trường	20836	2026-06-01 15:26:56	2026-06-01 15:26:56
1924	21	Xã Thăng Điền	20848	2026-06-01 15:26:56	2026-06-01 15:26:56
1925	21	Xã Tiên Phước	20854	2026-06-01 15:26:56	2026-06-01 15:26:56
1926	21	Xã Sơn Cẩm Hà	20857	2026-06-01 15:26:56	2026-06-01 15:26:56
1927	21	Xã Lãnh Ngọc	20875	2026-06-01 15:26:56	2026-06-01 15:26:56
1928	21	Xã Thạnh Bình	20878	2026-06-01 15:26:56	2026-06-01 15:26:56
1929	21	Xã Trà My	20900	2026-06-01 15:26:56	2026-06-01 15:26:56
1930	21	Xã Trà Liên	20908	2026-06-01 15:26:56	2026-06-01 15:26:56
1931	21	Xã Trà Đốc	20920	2026-06-01 15:26:56	2026-06-01 15:26:56
1932	21	Xã Trà Tân	20923	2026-06-01 15:26:56	2026-06-01 15:26:56
1933	21	Xã Trà Giáp	20929	2026-06-01 15:26:56	2026-06-01 15:26:56
1934	21	Xã Trà Leng	20938	2026-06-01 15:26:56	2026-06-01 15:26:56
1935	21	Xã Trà Tập	20941	2026-06-01 15:26:56	2026-06-01 15:26:56
1936	21	Xã Nam Trà My	20944	2026-06-01 15:26:56	2026-06-01 15:26:56
1937	21	Xã Trà Linh	20950	2026-06-01 15:26:56	2026-06-01 15:26:56
1938	21	Xã Trà Vân	20959	2026-06-01 15:26:56	2026-06-01 15:26:56
1939	21	Xã Núi Thành	20965	2026-06-01 15:26:56	2026-06-01 15:26:56
1940	21	Xã Tam Xuân	20971	2026-06-01 15:26:56	2026-06-01 15:26:56
1941	21	Xã Đức Phú	20977	2026-06-01 15:26:56	2026-06-01 15:26:56
1942	21	Xã Tam Anh	20984	2026-06-01 15:26:56	2026-06-01 15:26:56
1943	21	Xã Tam Hải	20992	2026-06-01 15:26:56	2026-06-01 15:26:56
1944	21	Xã Tam Mỹ	21004	2026-06-01 15:26:56	2026-06-01 15:26:56
1945	21	Đặc khu Hoàng Sa	20333	2026-06-01 15:26:56	2026-06-01 15:26:56
1946	22	Phường Cẩm Thành	21025	2026-06-01 15:26:56	2026-06-01 15:26:56
1947	22	Phường Nghĩa Lộ	21028	2026-06-01 15:26:56	2026-06-01 15:26:56
1948	22	Phường Trương Quang Trọng	21172	2026-06-01 15:26:56	2026-06-01 15:26:56
1949	22	Phường Đức Phổ	21439	2026-06-01 15:26:56	2026-06-01 15:26:56
1950	22	Phường Trà Câu	21451	2026-06-01 15:26:56	2026-06-01 15:26:56
1951	22	Phường Sa Huỳnh	21478	2026-06-01 15:26:56	2026-06-01 15:26:56
1952	22	Phường Đăk Cấm	23284	2026-06-01 15:26:56	2026-06-01 15:26:56
1953	22	Phường Kon Tum	23293	2026-06-01 15:26:56	2026-06-01 15:26:56
1954	22	Phường Đăk Bla	23302	2026-06-01 15:26:56	2026-06-01 15:26:56
1955	22	Xã An Phú	21034	2026-06-01 15:26:56	2026-06-01 15:26:56
1956	22	Xã Bình Sơn	21040	2026-06-01 15:26:56	2026-06-01 15:26:56
1957	22	Xã Vạn Tường	21061	2026-06-01 15:26:56	2026-06-01 15:26:56
1958	22	Xã Bình Minh	21085	2026-06-01 15:26:56	2026-06-01 15:26:56
1959	22	Xã Bình Chương	21100	2026-06-01 15:26:56	2026-06-01 15:26:56
1960	22	Xã Đông Sơn	21109	2026-06-01 15:26:56	2026-06-01 15:26:56
1961	22	Xã Trà Bồng	21115	2026-06-01 15:26:56	2026-06-01 15:26:56
1962	22	Xã Thanh Bồng	21124	2026-06-01 15:26:56	2026-06-01 15:26:56
1963	22	Xã Đông Trà Bồng	21127	2026-06-01 15:26:56	2026-06-01 15:26:56
1964	22	Xã Cà Đam	21136	2026-06-01 15:26:56	2026-06-01 15:26:56
1965	22	Xã Tây Trà	21154	2026-06-01 15:26:56	2026-06-01 15:26:56
1966	22	Xã Tây Trà Bồng	21157	2026-06-01 15:26:56	2026-06-01 15:26:56
1967	22	Xã Thọ Phong	21181	2026-06-01 15:26:56	2026-06-01 15:26:56
1968	22	Xã Trường Giang	21196	2026-06-01 15:26:56	2026-06-01 15:26:56
1969	22	Xã Ba Gia	21205	2026-06-01 15:26:56	2026-06-01 15:26:56
1970	22	Xã Tịnh Khê	21211	2026-06-01 15:26:56	2026-06-01 15:26:56
1971	22	Xã Sơn Tịnh	21220	2026-06-01 15:26:56	2026-06-01 15:26:56
1972	22	Xã Tư Nghĩa	21235	2026-06-01 15:26:56	2026-06-01 15:26:56
1973	22	Xã Vệ Giang	21238	2026-06-01 15:26:56	2026-06-01 15:26:56
1974	22	Xã Trà Giang	21244	2026-06-01 15:26:56	2026-06-01 15:26:56
1975	22	Xã Nghĩa Giang	21250	2026-06-01 15:26:56	2026-06-01 15:26:56
1976	22	Xã Sơn Hà	21289	2026-06-01 15:26:57	2026-06-01 15:26:57
1977	22	Xã Sơn Hạ	21292	2026-06-01 15:26:57	2026-06-01 15:26:57
1978	22	Xã Sơn Linh	21307	2026-06-01 15:26:57	2026-06-01 15:26:57
1979	22	Xã Sơn Thủy	21319	2026-06-01 15:26:57	2026-06-01 15:26:57
1980	22	Xã Sơn Kỳ	21325	2026-06-01 15:26:57	2026-06-01 15:26:57
1981	22	Xã Sơn Tây Thượng	21334	2026-06-01 15:26:57	2026-06-01 15:26:57
1982	22	Xã Sơn Tây	21340	2026-06-01 15:26:57	2026-06-01 15:26:57
1983	22	Xã Sơn Tây Hạ	21343	2026-06-01 15:26:57	2026-06-01 15:26:57
1984	22	Xã Sơn Mai	21349	2026-06-01 15:26:57	2026-06-01 15:26:57
1985	22	Xã Minh Long	21361	2026-06-01 15:26:57	2026-06-01 15:26:57
1986	22	Xã Nghĩa Hành	21364	2026-06-01 15:26:57	2026-06-01 15:26:57
1987	22	Xã Phước Giang	21370	2026-06-01 15:26:57	2026-06-01 15:26:57
1988	22	Xã Đình Cương	21385	2026-06-01 15:26:57	2026-06-01 15:26:57
1989	22	Xã Thiện Tín	21388	2026-06-01 15:26:57	2026-06-01 15:26:57
1990	22	Xã Mộ Đức	21400	2026-06-01 15:26:57	2026-06-01 15:26:57
1991	22	Xã Long Phụng	21409	2026-06-01 15:26:57	2026-06-01 15:26:57
1992	22	Xã Mỏ Cày	21421	2026-06-01 15:26:57	2026-06-01 15:26:57
1993	22	Xã Lân Phong	21433	2026-06-01 15:26:57	2026-06-01 15:26:57
1994	22	Xã Nguyễn Nghiêm	21457	2026-06-01 15:26:57	2026-06-01 15:26:57
1995	22	Xã Khánh Cường	21472	2026-06-01 15:26:57	2026-06-01 15:26:57
1996	22	Xã Ba Tơ	21484	2026-06-01 15:26:57	2026-06-01 15:26:57
1997	22	Xã Ba Vinh	21490	2026-06-01 15:26:57	2026-06-01 15:26:57
1998	22	Xã Ba Động	21496	2026-06-01 15:26:57	2026-06-01 15:26:57
1999	22	Xã Ba Dinh	21499	2026-06-01 15:26:57	2026-06-01 15:26:57
2000	22	Xã Đặng Thùy Trâm	21520	2026-06-01 15:26:57	2026-06-01 15:26:57
2001	22	Xã Ba Tô	21523	2026-06-01 15:26:57	2026-06-01 15:26:57
2002	22	Xã Ba Vì	21529	2026-06-01 15:26:57	2026-06-01 15:26:57
2003	22	Xã Ba Xa	21538	2026-06-01 15:26:57	2026-06-01 15:26:57
2004	22	Xã Ngọk Bay	23317	2026-06-01 15:26:57	2026-06-01 15:26:57
2005	22	Xã Ia Chim	23326	2026-06-01 15:26:57	2026-06-01 15:26:57
2006	22	Xã Đăk Rơ Wa	23332	2026-06-01 15:26:57	2026-06-01 15:26:57
2007	22	Xã Đăk Pék	23341	2026-06-01 15:26:57	2026-06-01 15:26:57
2008	22	Xã Đăk Plô	23344	2026-06-01 15:26:57	2026-06-01 15:26:57
2009	22	Xã Xốp	23356	2026-06-01 15:26:57	2026-06-01 15:26:57
2010	22	Xã Ngọc Linh	23365	2026-06-01 15:26:57	2026-06-01 15:26:57
2011	22	Xã Đăk Long	23368	2026-06-01 15:26:57	2026-06-01 15:26:57
2012	22	Xã Đăk Môn	23374	2026-06-01 15:26:57	2026-06-01 15:26:57
2013	22	Xã Bờ Y	23377	2026-06-01 15:26:57	2026-06-01 15:26:57
2014	22	Xã Dục Nông	23383	2026-06-01 15:26:57	2026-06-01 15:26:57
2015	22	Xã Sa Loong	23392	2026-06-01 15:26:57	2026-06-01 15:26:57
2016	22	Xã Đăk Tô	23401	2026-06-01 15:26:57	2026-06-01 15:26:57
2017	22	Xã Đăk Sao	23416	2026-06-01 15:26:57	2026-06-01 15:26:57
2018	22	Xã Đăk Tờ Kan	23419	2026-06-01 15:26:57	2026-06-01 15:26:57
2019	22	Xã Tu Mơ Rông	23425	2026-06-01 15:26:57	2026-06-01 15:26:57
2020	22	Xã Ngọk Tụ	23428	2026-06-01 15:26:57	2026-06-01 15:26:57
2021	22	Xã Kon Đào	23430	2026-06-01 15:26:57	2026-06-01 15:26:57
2022	22	Xã Măng Ri	23446	2026-06-01 15:26:57	2026-06-01 15:26:57
2023	22	Xã Măng Bút	23455	2026-06-01 15:26:57	2026-06-01 15:26:57
2024	22	Xã Măng Đen	23473	2026-06-01 15:26:57	2026-06-01 15:26:57
2025	22	Xã Kon Plông	23476	2026-06-01 15:26:57	2026-06-01 15:26:57
2026	22	Xã Đăk Rve	23479	2026-06-01 15:26:57	2026-06-01 15:26:57
2027	22	Xã Đăk Kôi	23485	2026-06-01 15:26:57	2026-06-01 15:26:57
2028	22	Xã Kon Braih	23497	2026-06-01 15:26:57	2026-06-01 15:26:57
2029	22	Xã Đăk Hà	23500	2026-06-01 15:26:57	2026-06-01 15:26:57
2030	22	Xã Đăk Pxi	23504	2026-06-01 15:26:57	2026-06-01 15:26:57
2031	22	Xã Đăk Ui	23510	2026-06-01 15:26:57	2026-06-01 15:26:57
2032	22	Xã Đăk Mar	23512	2026-06-01 15:26:57	2026-06-01 15:26:57
2033	22	Xã Ngọk Réo	23515	2026-06-01 15:26:57	2026-06-01 15:26:57
2034	22	Xã Sa Thầy	23527	2026-06-01 15:26:57	2026-06-01 15:26:57
2035	22	Xã Rờ Kơi	23530	2026-06-01 15:26:57	2026-06-01 15:26:57
2036	22	Xã Sa Bình	23534	2026-06-01 15:26:57	2026-06-01 15:26:57
2037	22	Xã Ia Đal	23535	2026-06-01 15:26:57	2026-06-01 15:26:57
2038	22	Xã Mô Rai	23536	2026-06-01 15:26:57	2026-06-01 15:26:57
2039	22	Xã Ia Tơi	23538	2026-06-01 15:26:57	2026-06-01 15:26:57
2040	22	Xã Ya Ly	23548	2026-06-01 15:26:57	2026-06-01 15:26:57
2041	22	Đặc khu Lý Sơn	21548	2026-06-01 15:26:57	2026-06-01 15:26:57
2042	23	Phường Quy Nhơn Bắc	21553	2026-06-01 15:26:57	2026-06-01 15:26:57
2043	23	Phường Quy Nhơn	21583	2026-06-01 15:26:57	2026-06-01 15:26:57
2044	23	Phường Quy Nhơn Tây	21589	2026-06-01 15:26:57	2026-06-01 15:26:57
2045	23	Phường Quy Nhơn Nam	21592	2026-06-01 15:26:57	2026-06-01 15:26:57
2046	23	Phường Quy Nhơn Đông	21601	2026-06-01 15:26:57	2026-06-01 15:26:57
2047	23	Phường Tam Quan	21637	2026-06-01 15:26:57	2026-06-01 15:26:57
2048	23	Phường Bồng Sơn	21640	2026-06-01 15:26:57	2026-06-01 15:26:57
2049	23	Phường Hoài Nhơn Bắc	21655	2026-06-01 15:26:57	2026-06-01 15:26:57
2050	23	Phường Hoài Nhơn Tây	21661	2026-06-01 15:26:57	2026-06-01 15:26:57
2051	23	Phường Hoài Nhơn	21664	2026-06-01 15:26:57	2026-06-01 15:26:57
2052	23	Phường Hoài Nhơn Đông	21670	2026-06-01 15:26:57	2026-06-01 15:26:57
2053	23	Phường Hoài Nhơn Nam	21673	2026-06-01 15:26:57	2026-06-01 15:26:57
2054	23	Phường Bình Định	21907	2026-06-01 15:26:57	2026-06-01 15:26:57
2055	23	Phường An Nhơn	21910	2026-06-01 15:26:57	2026-06-01 15:26:57
2056	23	Phường An Nhơn Bắc	21925	2026-06-01 15:26:57	2026-06-01 15:26:57
2057	23	Phường An Nhơn Đông	21934	2026-06-01 15:26:57	2026-06-01 15:26:57
2058	23	Phường An Nhơn Nam	21943	2026-06-01 15:26:57	2026-06-01 15:26:57
2059	23	Phường Diên Hồng	23563	2026-06-01 15:26:57	2026-06-01 15:26:57
2060	23	Phường Pleiku	23575	2026-06-01 15:26:57	2026-06-01 15:26:57
2061	23	Phường Thống Nhất	23584	2026-06-01 15:26:57	2026-06-01 15:26:57
2062	23	Phường Hội Phú	23586	2026-06-01 15:26:57	2026-06-01 15:26:57
2063	23	Phường An Phú	23602	2026-06-01 15:26:57	2026-06-01 15:26:57
2064	23	Phường An Bình	23614	2026-06-01 15:26:57	2026-06-01 15:26:57
2065	23	Phường An Khê	23617	2026-06-01 15:26:57	2026-06-01 15:26:57
2066	23	Phường Ayun Pa	24044	2026-06-01 15:26:57	2026-06-01 15:26:57
2067	23	Xã Nhơn Châu	21607	2026-06-01 15:26:57	2026-06-01 15:26:57
2068	23	Xã An Lão	21609	2026-06-01 15:26:57	2026-06-01 15:26:57
2069	23	Xã An Vinh	21616	2026-06-01 15:26:57	2026-06-01 15:26:57
2070	23	Xã An Toàn	21622	2026-06-01 15:26:57	2026-06-01 15:26:57
2071	23	Xã An Hòa	21628	2026-06-01 15:26:57	2026-06-01 15:26:57
2072	23	Xã Hoài Ân	21688	2026-06-01 15:26:57	2026-06-01 15:26:57
2073	23	Xã Ân Hảo	21697	2026-06-01 15:26:57	2026-06-01 15:26:57
2074	23	Xã Vạn Đức	21703	2026-06-01 15:26:57	2026-06-01 15:26:57
2075	23	Xã Ân Tường	21715	2026-06-01 15:26:57	2026-06-01 15:26:57
2076	23	Xã Kim Sơn	21727	2026-06-01 15:26:57	2026-06-01 15:26:57
2077	23	Xã Phù Mỹ	21730	2026-06-01 15:26:57	2026-06-01 15:26:57
2078	23	Xã Bình Dương	21733	2026-06-01 15:26:57	2026-06-01 15:26:57
2079	23	Xã Phù Mỹ Bắc	21739	2026-06-01 15:26:57	2026-06-01 15:26:57
2080	23	Xã Phù Mỹ Đông	21751	2026-06-01 15:26:57	2026-06-01 15:26:57
2081	23	Xã Phù Mỹ Tây	21757	2026-06-01 15:26:57	2026-06-01 15:26:57
2082	23	Xã An Lương	21769	2026-06-01 15:26:57	2026-06-01 15:26:57
2083	23	Xã Phù Mỹ Nam	21775	2026-06-01 15:26:57	2026-06-01 15:26:57
2084	23	Xã Vĩnh Thạnh	21786	2026-06-01 15:26:57	2026-06-01 15:26:57
2085	23	Xã Vĩnh Sơn	21787	2026-06-01 15:26:57	2026-06-01 15:26:57
2086	23	Xã Vĩnh Thịnh	21796	2026-06-01 15:26:57	2026-06-01 15:26:57
2087	23	Xã Vĩnh Quang	21805	2026-06-01 15:26:57	2026-06-01 15:26:57
2088	23	Xã Tây Sơn	21808	2026-06-01 15:26:57	2026-06-01 15:26:57
2089	23	Xã Bình Hiệp	21817	2026-06-01 15:26:57	2026-06-01 15:26:57
2090	23	Xã Bình Khê	21820	2026-06-01 15:26:57	2026-06-01 15:26:57
2091	23	Xã Bình An	21829	2026-06-01 15:26:57	2026-06-01 15:26:57
2092	23	Xã Bình Phú	21835	2026-06-01 15:26:57	2026-06-01 15:26:57
2093	23	Xã Phù Cát	21853	2026-06-01 15:26:57	2026-06-01 15:26:57
2094	23	Xã Đề Gi	21859	2026-06-01 15:26:57	2026-06-01 15:26:57
2095	23	Xã Hội Sơn	21868	2026-06-01 15:26:57	2026-06-01 15:26:57
2096	23	Xã Hòa Hội	21871	2026-06-01 15:26:57	2026-06-01 15:26:57
2097	23	Xã Cát Tiến	21880	2026-06-01 15:26:57	2026-06-01 15:26:57
2098	23	Xã Xuân An	21892	2026-06-01 15:26:57	2026-06-01 15:26:57
2099	23	Xã Ngô Mây	21901	2026-06-01 15:26:57	2026-06-01 15:26:57
2100	23	Xã An Nhơn Tây	21940	2026-06-01 15:26:57	2026-06-01 15:26:57
2101	23	Xã Tuy Phước	21952	2026-06-01 15:26:57	2026-06-01 15:26:57
2102	23	Xã Tuy Phước Bắc	21964	2026-06-01 15:26:57	2026-06-01 15:26:57
2103	23	Xã Tuy Phước Đông	21970	2026-06-01 15:26:57	2026-06-01 15:26:57
2104	23	Xã Tuy Phước Tây	21985	2026-06-01 15:26:57	2026-06-01 15:26:57
2105	23	Xã Vân Canh	21994	2026-06-01 15:26:57	2026-06-01 15:26:57
2106	23	Xã Canh Liên	21997	2026-06-01 15:26:57	2026-06-01 15:26:57
2107	23	Xã Canh Vinh	22006	2026-06-01 15:26:57	2026-06-01 15:26:57
2108	23	Xã Biển Hồ	23590	2026-06-01 15:26:57	2026-06-01 15:26:57
2109	23	Xã Gào	23611	2026-06-01 15:26:57	2026-06-01 15:26:57
2110	23	Xã Cửu An	23629	2026-06-01 15:26:57	2026-06-01 15:26:57
2111	23	Xã Kbang	23638	2026-06-01 15:26:57	2026-06-01 15:26:57
2112	23	Xã Đak Rong	23644	2026-06-01 15:26:57	2026-06-01 15:26:57
2113	23	Xã Sơn Lang	23647	2026-06-01 15:26:57	2026-06-01 15:26:57
2114	23	Xã Krong	23650	2026-06-01 15:26:57	2026-06-01 15:26:57
2115	23	Xã Tơ Tung	23668	2026-06-01 15:26:57	2026-06-01 15:26:57
2116	23	Xã Kông Bơ La	23674	2026-06-01 15:26:57	2026-06-01 15:26:57
2117	23	Xã Đak Đoa	23677	2026-06-01 15:26:57	2026-06-01 15:26:57
2118	23	Xã Đak Sơmei	23683	2026-06-01 15:26:57	2026-06-01 15:26:57
2119	23	Xã Kon Gang	23701	2026-06-01 15:26:57	2026-06-01 15:26:57
2120	23	Xã Ia Băng	23710	2026-06-01 15:26:57	2026-06-01 15:26:57
2121	23	Xã Kdang	23714	2026-06-01 15:26:57	2026-06-01 15:26:57
2122	23	Xã Chư Păh	23722	2026-06-01 15:26:57	2026-06-01 15:26:57
2123	23	Xã Ia Khươl	23728	2026-06-01 15:26:57	2026-06-01 15:26:57
2124	23	Xã Ia Ly	23734	2026-06-01 15:26:57	2026-06-01 15:26:57
2125	23	Xã Ia Mơ	23938	2026-06-01 15:26:57	2026-06-01 15:26:57
2126	23	Xã Ia Phí	23749	2026-06-01 15:26:57	2026-06-01 15:26:57
2127	23	Xã Ia Grai	23764	2026-06-01 15:26:57	2026-06-01 15:26:57
2128	23	Xã Ia Hrung	23767	2026-06-01 15:26:57	2026-06-01 15:26:57
2129	23	Xã Ia Krái	23776	2026-06-01 15:26:57	2026-06-01 15:26:57
2130	23	Xã Ia O	23782	2026-06-01 15:26:57	2026-06-01 15:26:57
2131	23	Xã Ia Chia	23788	2026-06-01 15:26:57	2026-06-01 15:26:57
2132	23	Xã Mang Yang	23794	2026-06-01 15:26:57	2026-06-01 15:26:57
2133	23	Xã Ayun	23798	2026-06-01 15:26:57	2026-06-01 15:26:57
2134	23	Xã Hra	23799	2026-06-01 15:26:57	2026-06-01 15:26:57
2135	23	Xã Lơ Pang	23812	2026-06-01 15:26:57	2026-06-01 15:26:57
2136	23	Xã Kon Chiêng	23818	2026-06-01 15:26:57	2026-06-01 15:26:57
2137	23	Xã Kông Chro	23824	2026-06-01 15:26:57	2026-06-01 15:26:57
2138	23	Xã Chư Krey	23830	2026-06-01 15:26:57	2026-06-01 15:26:57
2139	23	Xã Ya Ma	23833	2026-06-01 15:26:57	2026-06-01 15:26:57
2140	23	Xã Sró	23839	2026-06-01 15:26:57	2026-06-01 15:26:57
2141	23	Xã Đăk Song	23842	2026-06-01 15:26:57	2026-06-01 15:26:57
2142	23	Xã Chơ Long	23851	2026-06-01 15:26:57	2026-06-01 15:26:57
2143	23	Xã Đức Cơ	23857	2026-06-01 15:26:57	2026-06-01 15:26:57
2144	23	Xã Ia Krêl	23866	2026-06-01 15:26:57	2026-06-01 15:26:57
2145	23	Xã Ia Dơk	23869	2026-06-01 15:26:57	2026-06-01 15:26:57
2146	23	Xã Ia Dom	23872	2026-06-01 15:26:57	2026-06-01 15:26:57
2147	23	Xã Ia Pnôn	23881	2026-06-01 15:26:57	2026-06-01 15:26:57
2148	23	Xã Ia Nan	23884	2026-06-01 15:26:57	2026-06-01 15:26:57
2149	23	Xã Chư Prông	23887	2026-06-01 15:26:57	2026-06-01 15:26:57
2150	23	Xã Bàu Cạn	23896	2026-06-01 15:26:57	2026-06-01 15:26:57
2151	23	Xã Ia Tôr	23908	2026-06-01 15:26:57	2026-06-01 15:26:57
2152	23	Xã Ia Boòng	23911	2026-06-01 15:26:57	2026-06-01 15:26:57
2153	23	Xã Ia Púch	23917	2026-06-01 15:26:57	2026-06-01 15:26:57
2154	23	Xã Ia Pia	23926	2026-06-01 15:26:57	2026-06-01 15:26:57
2155	23	Xã Ia Lâu	23935	2026-06-01 15:26:57	2026-06-01 15:26:57
2156	23	Xã Chư Sê	23941	2026-06-01 15:26:57	2026-06-01 15:26:57
2157	23	Xã Chư Pưh	23942	2026-06-01 15:26:57	2026-06-01 15:26:57
2158	23	Xã Bờ Ngoong	23947	2026-06-01 15:26:57	2026-06-01 15:26:57
2159	23	Xã Ia Bá	23954	2026-06-01 15:26:57	2026-06-01 15:26:57
2160	23	Xã Ia Hrú	23971	2026-06-01 15:26:57	2026-06-01 15:26:57
2161	23	Xã Ia Ko	23977	2026-06-01 15:26:57	2026-06-01 15:26:57
2162	23	Xã Ia Le	23986	2026-06-01 15:26:57	2026-06-01 15:26:57
2163	23	Xã Đak Pơ	23995	2026-06-01 15:26:57	2026-06-01 15:26:57
2164	23	Xã Ya Hội	24007	2026-06-01 15:26:57	2026-06-01 15:26:57
2165	23	Xã Pờ Tó	24013	2026-06-01 15:26:57	2026-06-01 15:26:57
2166	23	Xã Ia Pa	24022	2026-06-01 15:26:57	2026-06-01 15:26:57
2167	23	Xã Ia Tul	24028	2026-06-01 15:26:57	2026-06-01 15:26:57
2168	23	Xã Phú Thiện	24043	2026-06-01 15:26:57	2026-06-01 15:26:57
2169	23	Xã Chư A Thai	24049	2026-06-01 15:26:57	2026-06-01 15:26:57
2170	23	Xã Ia Hiao	24061	2026-06-01 15:26:57	2026-06-01 15:26:57
2171	23	Xã Ia Rbol	24065	2026-06-01 15:26:57	2026-06-01 15:26:57
2172	23	Xã Ia Sao	24073	2026-06-01 15:26:57	2026-06-01 15:26:57
2173	23	Xã Phú Túc	24076	2026-06-01 15:26:57	2026-06-01 15:26:57
2174	23	Xã Ia Dreh	24100	2026-06-01 15:26:57	2026-06-01 15:26:57
2175	23	Xã Uar	24109	2026-06-01 15:26:57	2026-06-01 15:26:57
2176	23	Xã Ia Rsai	24112	2026-06-01 15:26:57	2026-06-01 15:26:57
2177	24	Phường Bắc Nha Trang	22333	2026-06-01 15:26:57	2026-06-01 15:26:57
2178	24	Phường Nha Trang	22366	2026-06-01 15:26:57	2026-06-01 15:26:57
2179	24	Phường Tây Nha Trang	22390	2026-06-01 15:26:57	2026-06-01 15:26:57
2180	24	Phường Nam Nha Trang	22402	2026-06-01 15:26:57	2026-06-01 15:26:57
2181	24	Phường Bắc Cam Ranh	22411	2026-06-01 15:26:57	2026-06-01 15:26:57
2182	24	Phường Cam Ranh	22420	2026-06-01 15:26:57	2026-06-01 15:26:57
2183	24	Phường Ba Ngòi	22423	2026-06-01 15:26:57	2026-06-01 15:26:57
2184	24	Phường Cam Linh	22432	2026-06-01 15:26:57	2026-06-01 15:26:57
2185	24	Phường Ninh Hòa	22528	2026-06-01 15:26:57	2026-06-01 15:26:57
2186	24	Phường Đông Ninh Hòa	22561	2026-06-01 15:26:57	2026-06-01 15:26:57
2187	24	Phường Hòa Thắng	22591	2026-06-01 15:26:57	2026-06-01 15:26:57
2188	24	Phường Đô Vinh	22738	2026-06-01 15:26:57	2026-06-01 15:26:57
2189	24	Phường Bảo An	22741	2026-06-01 15:26:57	2026-06-01 15:26:57
2190	24	Phường Phan Rang	22759	2026-06-01 15:26:57	2026-06-01 15:26:57
2191	24	Phường Đông Hải	22780	2026-06-01 15:26:57	2026-06-01 15:26:57
2192	24	Phường Ninh Chử	22834	2026-06-01 15:26:57	2026-06-01 15:26:57
2193	24	Xã Cam Hiệp	22435	2026-06-01 15:26:57	2026-06-01 15:26:57
2194	24	Xã Cam Lâm	22453	2026-06-01 15:26:57	2026-06-01 15:26:57
2195	24	Xã Cam An	22465	2026-06-01 15:26:57	2026-06-01 15:26:57
2196	24	Xã Nam Cam Ranh	22480	2026-06-01 15:26:57	2026-06-01 15:26:57
2197	24	Xã Vạn Ninh	22489	2026-06-01 15:26:57	2026-06-01 15:26:57
2198	24	Xã Tu Bông	22498	2026-06-01 15:26:57	2026-06-01 15:26:57
2199	24	Xã Đại Lãnh	22504	2026-06-01 15:26:57	2026-06-01 15:26:57
2200	24	Xã Vạn Thắng	22516	2026-06-01 15:26:57	2026-06-01 15:26:57
2201	24	Xã Vạn Hưng	22525	2026-06-01 15:26:57	2026-06-01 15:26:57
2202	24	Xã Bắc Ninh Hòa	22546	2026-06-01 15:26:57	2026-06-01 15:26:57
2203	24	Xã Tây Ninh Hòa	22552	2026-06-01 15:26:57	2026-06-01 15:26:57
2204	24	Xã Hòa Trí	22558	2026-06-01 15:26:57	2026-06-01 15:26:57
2205	24	Xã Tân Định	22576	2026-06-01 15:26:57	2026-06-01 15:26:57
2206	24	Xã Nam Ninh Hòa	22597	2026-06-01 15:26:57	2026-06-01 15:26:57
2207	24	Xã Khánh Vĩnh	22609	2026-06-01 15:26:57	2026-06-01 15:26:57
2208	24	Xã Trung Khánh Vĩnh	22612	2026-06-01 15:26:57	2026-06-01 15:26:57
2209	24	Xã Bắc Khánh Vĩnh	22615	2026-06-01 15:26:57	2026-06-01 15:26:57
2210	24	Xã Tây Khánh Vĩnh	22624	2026-06-01 15:26:57	2026-06-01 15:26:57
2211	24	Xã Nam Khánh Vĩnh	22648	2026-06-01 15:26:57	2026-06-01 15:26:57
2212	24	Xã Diên Khánh	22651	2026-06-01 15:26:57	2026-06-01 15:26:57
2213	24	Xã Diên Điền	22657	2026-06-01 15:26:57	2026-06-01 15:26:57
2214	24	Xã Diên Lâm	22660	2026-06-01 15:26:57	2026-06-01 15:26:57
2215	24	Xã Diên Thọ	22672	2026-06-01 15:26:57	2026-06-01 15:26:57
2216	24	Xã Diên Lạc	22678	2026-06-01 15:26:57	2026-06-01 15:26:57
2217	24	Xã Suối Hiệp	22702	2026-06-01 15:26:57	2026-06-01 15:26:57
2218	24	Xã Suối Dầu	22708	2026-06-01 15:26:57	2026-06-01 15:26:57
2219	24	Xã Khánh Sơn	22714	2026-06-01 15:26:57	2026-06-01 15:26:57
2220	24	Xã Tây Khánh Sơn	22720	2026-06-01 15:26:57	2026-06-01 15:26:57
2221	24	Xã Đông Khánh Sơn	22732	2026-06-01 15:26:57	2026-06-01 15:26:57
2222	24	Xã Bác Ái Tây	22786	2026-06-01 15:26:57	2026-06-01 15:26:57
2223	24	Xã Bác Ái	22795	2026-06-01 15:26:57	2026-06-01 15:26:57
2224	24	Xã Bác Ái Đông	22801	2026-06-01 15:26:57	2026-06-01 15:26:57
2225	24	Xã Ninh Sơn	22810	2026-06-01 15:26:57	2026-06-01 15:26:57
2226	24	Xã Lâm Sơn	22813	2026-06-01 15:26:57	2026-06-01 15:26:57
2227	24	Xã Mỹ Sơn	22822	2026-06-01 15:26:57	2026-06-01 15:26:57
2228	24	Xã Anh Dũng	22828	2026-06-01 15:26:57	2026-06-01 15:26:57
2229	24	Xã Công Hải	22840	2026-06-01 15:26:57	2026-06-01 15:26:57
2230	24	Xã Vĩnh Hải	22846	2026-06-01 15:26:57	2026-06-01 15:26:57
2231	24	Xã Thuận Bắc	22849	2026-06-01 15:26:57	2026-06-01 15:26:57
2232	24	Xã Ninh Hải	22852	2026-06-01 15:26:57	2026-06-01 15:26:57
2233	24	Xã Xuân Hải	22861	2026-06-01 15:26:57	2026-06-01 15:26:57
2234	24	Xã Ninh Phước	22870	2026-06-01 15:26:57	2026-06-01 15:26:57
2235	24	Xã Phước Hậu	22873	2026-06-01 15:26:57	2026-06-01 15:26:57
2236	24	Xã Phước Dinh	22888	2026-06-01 15:26:57	2026-06-01 15:26:57
2237	24	Xã Phước Hữu	22891	2026-06-01 15:26:57	2026-06-01 15:26:57
2238	24	Xã Thuận Nam	22897	2026-06-01 15:26:57	2026-06-01 15:26:57
2239	24	Xã Phước Hà	22900	2026-06-01 15:26:57	2026-06-01 15:26:57
2240	24	Xã Cà Ná	22909	2026-06-01 15:26:57	2026-06-01 15:26:57
2241	24	Đặc khu Trường Sa	22736	2026-06-01 15:26:57	2026-06-01 15:26:57
2242	25	Phường Tuy Hòa	22015	2026-06-01 15:26:57	2026-06-01 15:26:57
2243	25	Phường Bình Kiến	22045	2026-06-01 15:26:57	2026-06-01 15:26:57
2244	25	Phường Sông Cầu	22051	2026-06-01 15:26:57	2026-06-01 15:26:57
2245	25	Phường Xuân Đài	22076	2026-06-01 15:26:57	2026-06-01 15:26:57
2246	25	Phường Phú Yên	22240	2026-06-01 15:26:57	2026-06-01 15:26:57
2247	25	Phường Đông Hòa	22258	2026-06-01 15:26:57	2026-06-01 15:26:57
2248	25	Phường Hòa Hiệp	22261	2026-06-01 15:26:57	2026-06-01 15:26:57
2249	25	Phường Tân Lập	24121	2026-06-01 15:26:57	2026-06-01 15:26:57
2250	25	Phường Buôn Ma Thuột	24133	2026-06-01 15:26:57	2026-06-01 15:26:57
2251	25	Phường Thành Nhất	24154	2026-06-01 15:26:57	2026-06-01 15:26:57
2252	25	Phường Tân An	24163	2026-06-01 15:26:57	2026-06-01 15:26:57
2253	25	Phường Ea Kao	24169	2026-06-01 15:26:57	2026-06-01 15:26:57
2254	25	Phường Buôn Hồ	24305	2026-06-01 15:26:57	2026-06-01 15:26:57
2255	25	Phường Cư Bao	24340	2026-06-01 15:26:57	2026-06-01 15:26:57
2256	25	Xã Xuân Lộc	22057	2026-06-01 15:26:57	2026-06-01 15:26:57
2257	25	Xã Xuân Cảnh	22060	2026-06-01 15:26:57	2026-06-01 15:26:57
2258	25	Xã Xuân Thọ	22075	2026-06-01 15:26:57	2026-06-01 15:26:57
2259	25	Xã Đồng Xuân	22081	2026-06-01 15:26:57	2026-06-01 15:26:57
2260	25	Xã Xuân Lãnh	22090	2026-06-01 15:26:57	2026-06-01 15:26:57
2261	25	Xã Phú Mỡ	22096	2026-06-01 15:26:57	2026-06-01 15:26:57
2262	25	Xã Xuân Phước	22111	2026-06-01 15:26:57	2026-06-01 15:26:57
2263	25	Xã Tuy An Bắc	22114	2026-06-01 15:26:57	2026-06-01 15:26:57
2264	25	Xã Tuy An Đông	22120	2026-06-01 15:26:57	2026-06-01 15:26:57
2265	25	Xã Tuy An Tây	22132	2026-06-01 15:26:57	2026-06-01 15:26:57
2266	25	Xã Ô Loan	22147	2026-06-01 15:26:57	2026-06-01 15:26:57
2267	25	Xã Tuy An Nam	22153	2026-06-01 15:26:57	2026-06-01 15:26:57
2268	25	Xã Sơn Hòa	22165	2026-06-01 15:26:57	2026-06-01 15:26:57
2269	25	Xã Tây Sơn	22171	2026-06-01 15:26:57	2026-06-01 15:26:57
2270	25	Xã Vân Hòa	22177	2026-06-01 15:26:57	2026-06-01 15:26:57
2271	25	Xã Suối Trai	22192	2026-06-01 15:26:57	2026-06-01 15:26:57
2272	25	Xã Sông Hinh	22207	2026-06-01 15:26:57	2026-06-01 15:26:57
2273	25	Xã Đức Bình	22222	2026-06-01 15:26:57	2026-06-01 15:26:57
2274	25	Xã Ea Bá	22225	2026-06-01 15:26:57	2026-06-01 15:26:57
2275	25	Xã Ea Ly	22237	2026-06-01 15:26:57	2026-06-01 15:26:57
2276	25	Xã Sơn Thành	22250	2026-06-01 15:26:57	2026-06-01 15:26:57
2277	25	Xã Tây Hòa	22255	2026-06-01 15:26:57	2026-06-01 15:26:57
2278	25	Xã Hòa Thịnh	22276	2026-06-01 15:26:57	2026-06-01 15:26:57
2279	25	Xã Hòa Mỹ	22285	2026-06-01 15:26:57	2026-06-01 15:26:57
2280	25	Xã Hòa Xuân	22291	2026-06-01 15:26:57	2026-06-01 15:26:57
2281	25	Xã Phú Hòa 2	22303	2026-06-01 15:26:57	2026-06-01 15:26:57
2282	25	Xã Phú Hòa 1	22319	2026-06-01 15:26:57	2026-06-01 15:26:57
2283	25	Xã Hòa Phú	24175	2026-06-01 15:26:57	2026-06-01 15:26:57
2284	25	Xã Ea Drăng	24181	2026-06-01 15:26:57	2026-06-01 15:26:57
2285	25	Xã Ea H'Leo	24184	2026-06-01 15:26:57	2026-06-01 15:26:57
2286	25	Xã Ea Hiao	24187	2026-06-01 15:26:57	2026-06-01 15:26:57
2287	25	Xã Ea Wy	24193	2026-06-01 15:26:57	2026-06-01 15:26:57
2288	25	Xã Ea Khăl	24208	2026-06-01 15:26:57	2026-06-01 15:26:57
2289	25	Xã Ea Súp	24211	2026-06-01 15:26:57	2026-06-01 15:26:57
2290	25	Xã Ia Lốp	24214	2026-06-01 15:26:57	2026-06-01 15:26:57
2291	25	Xã Ea Rốk	24217	2026-06-01 15:26:57	2026-06-01 15:26:57
2292	25	Xã Ia Rvê	24221	2026-06-01 15:26:57	2026-06-01 15:26:57
2293	25	Xã Ea Bung	24229	2026-06-01 15:26:57	2026-06-01 15:26:57
2294	25	Xã Buôn Đôn	24235	2026-06-01 15:26:57	2026-06-01 15:26:57
2295	25	Xã Ea Wer	24241	2026-06-01 15:26:57	2026-06-01 15:26:57
2296	25	Xã Ea Nuôl	24250	2026-06-01 15:26:57	2026-06-01 15:26:57
2297	25	Xã Quảng Phú	24259	2026-06-01 15:26:57	2026-06-01 15:26:57
2298	25	Xã Ea Kiết	24265	2026-06-01 15:26:57	2026-06-01 15:26:57
2299	25	Xã Ea Tul	24277	2026-06-01 15:26:57	2026-06-01 15:26:57
2300	25	Xã Cư M’gar	24280	2026-06-01 15:26:57	2026-06-01 15:26:57
2301	25	Xã Ea M’Droh	24286	2026-06-01 15:26:57	2026-06-01 15:26:57
2302	25	Xã Cuôr Đăng	24301	2026-06-01 15:26:57	2026-06-01 15:26:57
2303	25	Xã Krông Búk	24310	2026-06-01 15:26:57	2026-06-01 15:26:57
2304	25	Xã Cư Pơng	24313	2026-06-01 15:26:57	2026-06-01 15:26:57
2305	25	Xã Pơng Drang	24316	2026-06-01 15:26:57	2026-06-01 15:26:57
2306	25	Xã Ea Drông	24328	2026-06-01 15:26:57	2026-06-01 15:26:57
2307	25	Xã Krông Năng	24343	2026-06-01 15:26:57	2026-06-01 15:26:57
2308	25	Xã Dliê Ya	24346	2026-06-01 15:26:57	2026-06-01 15:26:57
2309	25	Xã Tam Giang	24352	2026-06-01 15:26:57	2026-06-01 15:26:57
2310	25	Xã Phú Xuân	24364	2026-06-01 15:26:57	2026-06-01 15:26:57
2311	25	Xã Ea Kar	24373	2026-06-01 15:26:57	2026-06-01 15:26:57
2312	25	Xã Ea Knốp	24376	2026-06-01 15:26:57	2026-06-01 15:26:57
2313	25	Xã Ea Păl	24400	2026-06-01 15:26:57	2026-06-01 15:26:57
2314	25	Xã Ea Ô	24403	2026-06-01 15:26:57	2026-06-01 15:26:57
2315	25	Xã Cư Yang	24406	2026-06-01 15:26:57	2026-06-01 15:26:57
2316	25	Xã M’Drắk	24412	2026-06-01 15:26:57	2026-06-01 15:26:57
2317	25	Xã Cư Prao	24415	2026-06-01 15:26:57	2026-06-01 15:26:57
2318	25	Xã Ea Riêng	24433	2026-06-01 15:26:57	2026-06-01 15:26:57
2319	25	Xã Cư M’ta	24436	2026-06-01 15:26:57	2026-06-01 15:26:57
2320	25	Xã Krông Á	24444	2026-06-01 15:26:57	2026-06-01 15:26:57
2321	25	Xã Ea Trang	24445	2026-06-01 15:26:57	2026-06-01 15:26:57
2322	25	Xã Krông Bông	24448	2026-06-01 15:26:57	2026-06-01 15:26:57
2323	25	Xã Dang Kang	24454	2026-06-01 15:26:57	2026-06-01 15:26:57
2324	25	Xã Hòa Sơn	24472	2026-06-01 15:26:57	2026-06-01 15:26:57
2325	25	Xã Cư Pui	24478	2026-06-01 15:26:57	2026-06-01 15:26:57
2326	25	Xã Yang Mao	24484	2026-06-01 15:26:57	2026-06-01 15:26:57
2327	25	Xã Krông Pắc	24490	2026-06-01 15:26:57	2026-06-01 15:26:57
2328	25	Xã Ea Kly	24496	2026-06-01 15:26:57	2026-06-01 15:26:57
2329	25	Xã Ea Phê	24502	2026-06-01 15:26:57	2026-06-01 15:26:57
2330	25	Xã Ea Knuếc	24505	2026-06-01 15:26:57	2026-06-01 15:26:57
2331	25	Xã Tân Tiến	24526	2026-06-01 15:26:57	2026-06-01 15:26:57
2332	25	Xã Vụ Bổn	24529	2026-06-01 15:26:57	2026-06-01 15:26:57
2333	25	Xã Krông Ana	24538	2026-06-01 15:26:57	2026-06-01 15:26:57
2334	25	Xã Ea Ning	24540	2026-06-01 15:26:57	2026-06-01 15:26:57
2335	25	Xã Ea Ktur	24544	2026-06-01 15:26:57	2026-06-01 15:26:57
2336	25	Xã Ea Na	24559	2026-06-01 15:26:57	2026-06-01 15:26:57
2337	25	Xã Dray Bhăng	24561	2026-06-01 15:26:57	2026-06-01 15:26:57
2338	25	Xã Dur Kmăl	24568	2026-06-01 15:26:57	2026-06-01 15:26:57
2339	25	Xã Liên Sơn Lắk	24580	2026-06-01 15:26:57	2026-06-01 15:26:57
2340	25	Xã Đắk Liêng	24595	2026-06-01 15:26:57	2026-06-01 15:26:57
2341	25	Xã Đắk Phơi	24598	2026-06-01 15:26:57	2026-06-01 15:26:57
2342	25	Xã Krông Nô	24604	2026-06-01 15:26:57	2026-06-01 15:26:57
2343	25	Xã Nam Ka	24607	2026-06-01 15:26:57	2026-06-01 15:26:57
2344	26	Phường Mũi Né	22918	2026-06-01 15:26:57	2026-06-01 15:26:57
2345	26	Phường Phú Thủy	22924	2026-06-01 15:26:57	2026-06-01 15:26:57
2346	26	Phường Hàm Thắng	22933	2026-06-01 15:26:57	2026-06-01 15:26:57
2347	26	Phường Phan Thiết	22945	2026-06-01 15:26:57	2026-06-01 15:26:57
2348	26	Phường Tiến Thành	22954	2026-06-01 15:26:57	2026-06-01 15:26:57
2349	26	Phường Bình Thuận	22960	2026-06-01 15:26:57	2026-06-01 15:26:57
2350	26	Phường Phước Hội	23231	2026-06-01 15:26:57	2026-06-01 15:26:57
2351	26	Phường La Gi	23235	2026-06-01 15:26:57	2026-06-01 15:26:57
2352	26	Phường Bắc Gia Nghĩa	24611	2026-06-01 15:26:57	2026-06-01 15:26:57
2353	26	Phường Nam Gia Nghĩa	24615	2026-06-01 15:26:57	2026-06-01 15:26:57
2354	26	Phường Đông Gia Nghĩa	24617	2026-06-01 15:26:57	2026-06-01 15:26:57
2355	26	Phường Lâm Viên - Đà Lạt	24778	2026-06-01 15:26:57	2026-06-01 15:26:57
2356	26	Phường Xuân Hương - Đà Lạt	24781	2026-06-01 15:26:57	2026-06-01 15:26:57
2357	26	Phường Cam Ly - Đà Lạt	24787	2026-06-01 15:26:58	2026-06-01 15:26:58
2358	26	Phường Xuân Trường - Đà Lạt	24805	2026-06-01 15:26:58	2026-06-01 15:26:58
2359	26	Phường 2 Bảo Lộc	24820	2026-06-01 15:26:58	2026-06-01 15:26:58
2360	26	Phường 1 Bảo Lộc	24823	2026-06-01 15:26:58	2026-06-01 15:26:58
2361	26	Phường B'Lao	24829	2026-06-01 15:26:58	2026-06-01 15:26:58
2362	26	Phường 3 Bảo Lộc	24841	2026-06-01 15:26:58	2026-06-01 15:26:58
2363	26	Phường Lang Biang - Đà Lạt	24846	2026-06-01 15:26:58	2026-06-01 15:26:58
2364	26	Xã Tuyên Quang	22963	2026-06-01 15:26:58	2026-06-01 15:26:58
2365	26	Xã Liên Hương	22969	2026-06-01 15:26:58	2026-06-01 15:26:58
2366	26	Xã Phan Rí Cửa	22972	2026-06-01 15:26:58	2026-06-01 15:26:58
2367	26	Xã Tuy Phong	22978	2026-06-01 15:26:58	2026-06-01 15:26:58
2368	26	Xã Vĩnh Hảo	22981	2026-06-01 15:26:58	2026-06-01 15:26:58
2369	26	Xã Bắc Bình	23005	2026-06-01 15:26:58	2026-06-01 15:26:58
2370	26	Xã Phan Sơn	23008	2026-06-01 15:26:58	2026-06-01 15:26:58
2371	26	Xã Hải Ninh	23020	2026-06-01 15:26:58	2026-06-01 15:26:58
2372	26	Xã Sông Lũy	23023	2026-06-01 15:26:58	2026-06-01 15:26:58
2373	26	Xã Lương Sơn	23032	2026-06-01 15:26:58	2026-06-01 15:26:58
2374	26	Xã Hồng Thái	23041	2026-06-01 15:26:58	2026-06-01 15:26:58
2375	26	Xã Hòa Thắng	23053	2026-06-01 15:26:58	2026-06-01 15:26:58
2376	26	Xã Hàm Thuận	23059	2026-06-01 15:26:58	2026-06-01 15:26:58
2377	26	Xã La Dạ	23065	2026-06-01 15:26:58	2026-06-01 15:26:58
2378	26	Xã Đông Giang	23074	2026-06-01 15:26:58	2026-06-01 15:26:58
2379	26	Xã Hồng Sơn	23086	2026-06-01 15:26:58	2026-06-01 15:26:58
2380	26	Xã Hàm Thuận Bắc	23089	2026-06-01 15:26:58	2026-06-01 15:26:58
2381	26	Xã Hàm Liêm	23095	2026-06-01 15:26:58	2026-06-01 15:26:58
2382	26	Xã Hàm Thuận Nam	23110	2026-06-01 15:26:58	2026-06-01 15:26:58
2383	26	Xã Hàm Thạnh	23122	2026-06-01 15:26:58	2026-06-01 15:26:58
2384	26	Xã Hàm Kiệm	23128	2026-06-01 15:26:58	2026-06-01 15:26:58
2385	26	Xã Tân Lập	23134	2026-06-01 15:26:58	2026-06-01 15:26:58
2386	26	Xã Tân Thành	23143	2026-06-01 15:26:58	2026-06-01 15:26:58
2387	26	Xã Tánh Linh	23149	2026-06-01 15:26:58	2026-06-01 15:26:58
2388	26	Xã Bắc Ruộng	23152	2026-06-01 15:26:58	2026-06-01 15:26:58
2389	26	Xã Nghị Đức	23158	2026-06-01 15:26:58	2026-06-01 15:26:58
2390	26	Xã Đồng Kho	23173	2026-06-01 15:26:58	2026-06-01 15:26:58
2391	26	Xã Suối Kiết	23188	2026-06-01 15:26:58	2026-06-01 15:26:58
2392	26	Xã Đức Linh	23191	2026-06-01 15:26:58	2026-06-01 15:26:58
2393	26	Xã Hoài Đức	23194	2026-06-01 15:26:58	2026-06-01 15:26:58
2394	26	Xã Nam Thành	23200	2026-06-01 15:26:58	2026-06-01 15:26:58
2395	26	Xã Trà Tân	23227	2026-06-01 15:26:58	2026-06-01 15:26:58
2396	26	Xã Tân Minh	23230	2026-06-01 15:26:58	2026-06-01 15:26:58
2397	26	Xã Hàm Tân	23236	2026-06-01 15:26:58	2026-06-01 15:26:58
2398	26	Xã Tân Hải	23246	2026-06-01 15:26:58	2026-06-01 15:26:58
2399	26	Xã Sơn Mỹ	23266	2026-06-01 15:26:58	2026-06-01 15:26:58
2400	26	Xã Quảng Sơn	24616	2026-06-01 15:26:58	2026-06-01 15:26:58
2401	26	Xã Quảng Hòa	24620	2026-06-01 15:26:58	2026-06-01 15:26:58
2402	26	Xã Quảng Khê	24631	2026-06-01 15:26:58	2026-06-01 15:26:58
2403	26	Xã Tà Đùng	24637	2026-06-01 15:26:58	2026-06-01 15:26:58
2404	26	Xã Cư Jút	24640	2026-06-01 15:26:58	2026-06-01 15:26:58
2405	26	Xã Đắk Wil	24646	2026-06-01 15:26:58	2026-06-01 15:26:58
2406	26	Xã Nam Dong	24649	2026-06-01 15:26:58	2026-06-01 15:26:58
2407	26	Xã Đức Lập	24664	2026-06-01 15:26:58	2026-06-01 15:26:58
2408	26	Xã Đắk Mil	24670	2026-06-01 15:26:58	2026-06-01 15:26:58
2409	26	Xã Đắk Sắk	24678	2026-06-01 15:26:58	2026-06-01 15:26:58
2410	26	Xã Thuận An	24682	2026-06-01 15:26:58	2026-06-01 15:26:58
2411	26	Xã Krông Nô	24688	2026-06-01 15:26:58	2026-06-01 15:26:58
2412	26	Xã Nam Đà	24697	2026-06-01 15:26:58	2026-06-01 15:26:58
2413	26	Xã Nâm Nung	24703	2026-06-01 15:26:58	2026-06-01 15:26:58
2414	26	Xã Quảng Phú	24712	2026-06-01 15:26:58	2026-06-01 15:26:58
2415	26	Xã Đức An	24717	2026-06-01 15:26:58	2026-06-01 15:26:58
2416	26	Xã Đắk Song	24718	2026-06-01 15:26:58	2026-06-01 15:26:58
2417	26	Xã Thuận Hạnh	24722	2026-06-01 15:26:58	2026-06-01 15:26:58
2418	26	Xã Trường Xuân	24730	2026-06-01 15:26:58	2026-06-01 15:26:58
2419	26	Xã Kiến Đức	24733	2026-06-01 15:26:58	2026-06-01 15:26:58
2420	26	Xã Quảng Trực	24736	2026-06-01 15:26:58	2026-06-01 15:26:58
2421	26	Xã Tuy Đức	24739	2026-06-01 15:26:58	2026-06-01 15:26:58
2422	26	Xã Quảng Tân	24748	2026-06-01 15:26:58	2026-06-01 15:26:58
2423	26	Xã Nhân Cơ	24751	2026-06-01 15:26:58	2026-06-01 15:26:58
2424	26	Xã Quảng Tín	24760	2026-06-01 15:26:58	2026-06-01 15:26:58
2425	26	Xã Lạc Dương	24848	2026-06-01 15:26:58	2026-06-01 15:26:58
2426	26	Xã Đam Rông 4	24853	2026-06-01 15:26:58	2026-06-01 15:26:58
2427	26	Xã Nam Ban Lâm Hà	24868	2026-06-01 15:26:58	2026-06-01 15:26:58
2428	26	Xã Đinh Văn Lâm Hà	24871	2026-06-01 15:26:58	2026-06-01 15:26:58
2429	26	Xã Đam Rông 3	24875	2026-06-01 15:26:58	2026-06-01 15:26:58
2430	26	Xã Đam Rông 2	24877	2026-06-01 15:26:58	2026-06-01 15:26:58
2431	26	Xã Nam Hà Lâm Hà	24883	2026-06-01 15:26:58	2026-06-01 15:26:58
2432	26	Xã Đam Rông 1	24886	2026-06-01 15:26:58	2026-06-01 15:26:58
2433	26	Xã Phú Sơn Lâm Hà	24895	2026-06-01 15:26:58	2026-06-01 15:26:58
2434	26	Xã Phúc Thọ Lâm Hà	24907	2026-06-01 15:26:58	2026-06-01 15:26:58
2435	26	Xã Tân Hà Lâm Hà	24916	2026-06-01 15:26:58	2026-06-01 15:26:58
2436	26	Xã Đơn Dương	24931	2026-06-01 15:26:58	2026-06-01 15:26:58
2437	26	Xã D'Ran	24934	2026-06-01 15:26:58	2026-06-01 15:26:58
2438	26	Xã Ka Đô	24943	2026-06-01 15:26:58	2026-06-01 15:26:58
2439	26	Xã Quảng Lập	24955	2026-06-01 15:26:58	2026-06-01 15:26:58
2440	26	Xã Đức Trọng	24958	2026-06-01 15:26:58	2026-06-01 15:26:58
2441	26	Xã Hiệp Thạnh	24967	2026-06-01 15:26:58	2026-06-01 15:26:58
2442	26	Xã Tân Hội	24976	2026-06-01 15:26:58	2026-06-01 15:26:58
2443	26	Xã Ninh Gia	24985	2026-06-01 15:26:58	2026-06-01 15:26:58
2444	26	Xã Tà Năng	24988	2026-06-01 15:26:58	2026-06-01 15:26:58
2445	26	Xã Tà Hine	24991	2026-06-01 15:26:58	2026-06-01 15:26:58
2446	26	Xã Di Linh	25000	2026-06-01 15:26:58	2026-06-01 15:26:58
2447	26	Xã Đinh Trang Thượng	25007	2026-06-01 15:26:58	2026-06-01 15:26:58
2448	26	Xã Gia Hiệp	25015	2026-06-01 15:26:58	2026-06-01 15:26:58
2449	26	Xã Bảo Thuận	25018	2026-06-01 15:26:58	2026-06-01 15:26:58
2450	26	Xã Hòa Ninh	25036	2026-06-01 15:26:58	2026-06-01 15:26:58
2451	26	Xã Hòa Bắc	25042	2026-06-01 15:26:58	2026-06-01 15:26:58
2452	26	Xã Sơn Điền	25051	2026-06-01 15:26:58	2026-06-01 15:26:58
2453	26	Xã Bảo Lâm 1	25054	2026-06-01 15:26:58	2026-06-01 15:26:58
2454	26	Xã Bảo Lâm 5	25057	2026-06-01 15:26:58	2026-06-01 15:26:58
2455	26	Xã Bảo Lâm 4	25063	2026-06-01 15:26:58	2026-06-01 15:26:58
2456	26	Xã Bảo Lâm 2	25084	2026-06-01 15:26:58	2026-06-01 15:26:58
2457	26	Xã Bảo Lâm 3	25093	2026-06-01 15:26:58	2026-06-01 15:26:58
2458	26	Xã Đạ Huoai	25099	2026-06-01 15:26:58	2026-06-01 15:26:58
2459	26	Xã Đạ Huoai 2	25105	2026-06-01 15:26:58	2026-06-01 15:26:58
2460	26	Xã Đạ Huoai 3	25114	2026-06-01 15:26:58	2026-06-01 15:26:58
2461	26	Xã Đạ Tẻh	25126	2026-06-01 15:26:58	2026-06-01 15:26:58
2462	26	Xã Đạ Tẻh 3	25135	2026-06-01 15:26:58	2026-06-01 15:26:58
2463	26	Xã Đạ Tẻh 2	25138	2026-06-01 15:26:58	2026-06-01 15:26:58
2464	26	Xã Cát Tiên	25159	2026-06-01 15:26:58	2026-06-01 15:26:58
2465	26	Xã Cát Tiên 3	25162	2026-06-01 15:26:58	2026-06-01 15:26:58
2466	26	Xã Cát Tiên 2	25180	2026-06-01 15:26:58	2026-06-01 15:26:58
2467	26	Đặc khu Phú Quý	23272	2026-06-01 15:26:58	2026-06-01 15:26:58
2468	27	Phường Bình Phước	25195	2026-06-01 15:26:58	2026-06-01 15:26:58
2469	27	Phường Đồng Xoài	25210	2026-06-01 15:26:58	2026-06-01 15:26:58
2470	27	Phường Phước Long	25217	2026-06-01 15:26:58	2026-06-01 15:26:58
2471	27	Phường Phước Bình	25220	2026-06-01 15:26:58	2026-06-01 15:26:58
2472	27	Phường Bình Long	25326	2026-06-01 15:26:58	2026-06-01 15:26:58
2473	27	Phường An Lộc	25333	2026-06-01 15:26:58	2026-06-01 15:26:58
2474	27	Phường Chơn Thành	25432	2026-06-01 15:26:58	2026-06-01 15:26:58
2475	27	Phường Minh Hưng	25441	2026-06-01 15:26:58	2026-06-01 15:26:58
2476	27	Phường Trảng Dài	25993	2026-06-01 15:26:58	2026-06-01 15:26:58
2477	27	Phường Hố Nai	26005	2026-06-01 15:26:58	2026-06-01 15:26:58
2478	27	Phường Tam Hiệp	26017	2026-06-01 15:26:58	2026-06-01 15:26:58
2479	27	Phường Long Bình	26020	2026-06-01 15:26:58	2026-06-01 15:26:58
2480	27	Phường Trấn Biên	26041	2026-06-01 15:26:58	2026-06-01 15:26:58
2481	27	Phường Biên Hòa	26068	2026-06-01 15:26:58	2026-06-01 15:26:58
2482	27	Phường Long Khánh	26080	2026-06-01 15:26:58	2026-06-01 15:26:58
2483	27	Phường Bình Lộc	26089	2026-06-01 15:26:58	2026-06-01 15:26:58
2484	27	Phường Bảo Vinh	26098	2026-06-01 15:26:58	2026-06-01 15:26:58
2485	27	Phường Xuân Lập	26104	2026-06-01 15:26:58	2026-06-01 15:26:58
2486	27	Phường Hàng Gòn	26113	2026-06-01 15:26:58	2026-06-01 15:26:58
2487	27	Phường Tân Triều	26188	2026-06-01 15:26:58	2026-06-01 15:26:58
2488	27	Phường Tam Phước	26374	2026-06-01 15:26:58	2026-06-01 15:26:58
2489	27	Phường Phước Tân	26377	2026-06-01 15:26:58	2026-06-01 15:26:58
2490	27	Phường Long Hưng	26380	2026-06-01 15:26:58	2026-06-01 15:26:58
2491	27	Xã Bù Gia Mập	25222	2026-06-01 15:26:58	2026-06-01 15:26:58
2492	27	Xã Đăk Ơ	25225	2026-06-01 15:26:58	2026-06-01 15:26:58
2493	27	Xã Đa Kia 1	25231	2026-06-01 15:26:58	2026-06-01 15:26:58
2494	27	Xã Bình Tân	25246	2026-06-01 15:26:58	2026-06-01 15:26:58
2495	27	Xã Phú Riềng	25252	2026-06-01 15:26:58	2026-06-01 15:26:58
2496	27	Xã Long Hà	25255	2026-06-01 15:26:58	2026-06-01 15:26:58
2497	27	Xã Phú Trung	25261	2026-06-01 15:26:58	2026-06-01 15:26:58
2498	27	Xã Phú Nghĩa	25267	2026-06-01 15:26:58	2026-06-01 15:26:58
2499	27	Xã Lộc Ninh	25270	2026-06-01 15:26:58	2026-06-01 15:26:58
2500	27	Xã Lộc Tấn	25279	2026-06-01 15:26:58	2026-06-01 15:26:58
2501	27	Xã Lộc Thạnh	25280	2026-06-01 15:26:58	2026-06-01 15:26:58
2502	27	Xã Lộc Quang	25292	2026-06-01 15:26:58	2026-06-01 15:26:58
2503	27	Xã Lộc Thành	25294	2026-06-01 15:26:58	2026-06-01 15:26:58
2504	27	Xã Lộc Hưng	25303	2026-06-01 15:26:58	2026-06-01 15:26:58
2505	27	Xã Thiện Hưng	25308	2026-06-01 15:26:58	2026-06-01 15:26:58
2506	27	Xã Hưng Phước	25309	2026-06-01 15:26:58	2026-06-01 15:26:58
2507	27	Xã Tân Tiến	25318	2026-06-01 15:26:58	2026-06-01 15:26:58
2508	27	Xã Tân Hưng	25345	2026-06-01 15:26:58	2026-06-01 15:26:58
2509	27	Xã Minh Đức	25349	2026-06-01 15:26:58	2026-06-01 15:26:58
2510	27	Xã Tân Quan	25351	2026-06-01 15:26:58	2026-06-01 15:26:58
2511	27	Xã Tân Khai	25357	2026-06-01 15:26:58	2026-06-01 15:26:58
2512	27	Xã Đồng Phú	25363	2026-06-01 15:26:58	2026-06-01 15:26:58
2513	27	Xã Tân Lợi	25378	2026-06-01 15:26:58	2026-06-01 15:26:58
2514	27	Xã Thuận Lợi	25387	2026-06-01 15:26:58	2026-06-01 15:26:58
2515	27	Xã Đồng Tâm	25390	2026-06-01 15:26:58	2026-06-01 15:26:58
2516	27	Xã Bù Đăng	25396	2026-06-01 15:26:58	2026-06-01 15:26:58
2517	27	Xã Đak Nhau	25399	2026-06-01 15:26:58	2026-06-01 15:26:58
2518	27	Xã Thọ Sơn	25402	2026-06-01 15:26:58	2026-06-01 15:26:58
2519	27	Xã Bom Bo	25405	2026-06-01 15:26:58	2026-06-01 15:26:58
2520	27	Xã Nghĩa Trung	25417	2026-06-01 15:26:58	2026-06-01 15:26:58
2521	27	Xã Phước Sơn	25420	2026-06-01 15:26:58	2026-06-01 15:26:58
2522	27	Xã Nha Bích	25450	2026-06-01 15:26:58	2026-06-01 15:26:58
2523	27	Xã Tân Phú	26116	2026-06-01 15:26:58	2026-06-01 15:26:58
2524	27	Xã Đak Lua	26119	2026-06-01 15:26:58	2026-06-01 15:26:58
2525	27	Xã Nam Cát Tiên	26122	2026-06-01 15:26:58	2026-06-01 15:26:58
2526	27	Xã Tà Lài	26134	2026-06-01 15:26:58	2026-06-01 15:26:58
2527	27	Xã Phú Lâm	26158	2026-06-01 15:26:58	2026-06-01 15:26:58
2528	27	Xã Trị An	26170	2026-06-01 15:26:58	2026-06-01 15:26:58
2529	27	Xã Phú Lý	26173	2026-06-01 15:26:58	2026-06-01 15:26:58
2530	27	Xã Tân An	26179	2026-06-01 15:26:58	2026-06-01 15:26:58
2531	27	Xã Định Quán	26206	2026-06-01 15:26:58	2026-06-01 15:26:58
2532	27	Xã Thanh Sơn	26209	2026-06-01 15:26:58	2026-06-01 15:26:58
2533	27	Xã Phú Vinh	26215	2026-06-01 15:26:58	2026-06-01 15:26:58
2534	27	Xã Phú Hòa	26221	2026-06-01 15:26:58	2026-06-01 15:26:58
2535	27	Xã La Ngà	26227	2026-06-01 15:26:58	2026-06-01 15:26:58
2536	27	Xã Trảng Bom	26248	2026-06-01 15:26:58	2026-06-01 15:26:58
2537	27	Xã Bàu Hàm	26254	2026-06-01 15:26:58	2026-06-01 15:26:58
2538	27	Xã Bình Minh	26278	2026-06-01 15:26:58	2026-06-01 15:26:58
2539	27	Xã Hưng Thịnh	26281	2026-06-01 15:26:58	2026-06-01 15:26:58
2540	27	Xã An Viễn	26296	2026-06-01 15:26:58	2026-06-01 15:26:58
2541	27	Xã Thống Nhất	26299	2026-06-01 15:26:58	2026-06-01 15:26:58
2542	27	Xã Gia Kiệm	26311	2026-06-01 15:26:58	2026-06-01 15:26:58
2543	27	Xã Dầu Giây	26326	2026-06-01 15:26:58	2026-06-01 15:26:58
2544	27	Xã Xuân Quế	26332	2026-06-01 15:26:58	2026-06-01 15:26:58
2545	27	Xã Cẩm Mỹ	26341	2026-06-01 15:26:58	2026-06-01 15:26:58
2546	27	Xã Xuân Đường	26347	2026-06-01 15:26:58	2026-06-01 15:26:58
2547	27	Xã Xuân Đông	26359	2026-06-01 15:26:58	2026-06-01 15:26:58
2548	27	Xã Sông Ray	26362	2026-06-01 15:26:58	2026-06-01 15:26:58
2549	27	Xã Long Thành	26368	2026-06-01 15:26:58	2026-06-01 15:26:58
2550	27	Xã An Phước	26383	2026-06-01 15:26:58	2026-06-01 15:26:58
2551	27	Xã Bình An	26389	2026-06-01 15:26:58	2026-06-01 15:26:58
2552	27	Xã Long Phước	26413	2026-06-01 15:26:58	2026-06-01 15:26:58
2553	27	Xã Phước Thái	26422	2026-06-01 15:26:58	2026-06-01 15:26:58
2554	27	Xã Xuân Lộc	26425	2026-06-01 15:26:58	2026-06-01 15:26:58
2555	27	Xã Xuân Bắc	26428	2026-06-01 15:26:58	2026-06-01 15:26:58
2556	27	Xã Xuân Thành	26434	2026-06-01 15:26:58	2026-06-01 15:26:58
2557	27	Xã Xuân Hòa	26446	2026-06-01 15:26:58	2026-06-01 15:26:58
2558	27	Xã Xuân Phú	26458	2026-06-01 15:26:58	2026-06-01 15:26:58
2559	27	Xã Xuân Định	26461	2026-06-01 15:26:58	2026-06-01 15:26:58
2560	27	Xã Nhơn Trạch	26485	2026-06-01 15:26:58	2026-06-01 15:26:58
2561	27	Xã Đại Phước	26491	2026-06-01 15:26:58	2026-06-01 15:26:58
2562	27	Xã Phước An	26503	2026-06-01 15:26:58	2026-06-01 15:26:58
2563	28	Phường Thủ Dầu Một	25747	2026-06-01 15:26:58	2026-06-01 15:26:58
2564	28	Phường Phú Lợi	25750	2026-06-01 15:26:58	2026-06-01 15:26:58
2565	28	Phường Bình Dương	25760	2026-06-01 15:26:58	2026-06-01 15:26:58
2566	28	Phường Phú An	25768	2026-06-01 15:26:58	2026-06-01 15:26:58
2567	28	Phường Chánh Hiệp	25771	2026-06-01 15:26:58	2026-06-01 15:26:58
2568	28	Phường Bến Cát	25813	2026-06-01 15:26:58	2026-06-01 15:26:58
2569	28	Phường Chánh Phú Hòa	25837	2026-06-01 15:26:58	2026-06-01 15:26:58
2570	28	Phường Long Nguyên	25840	2026-06-01 15:26:58	2026-06-01 15:26:58
2571	28	Phường Tây Nam	25843	2026-06-01 15:26:58	2026-06-01 15:26:58
2572	28	Phường Thới Hòa	25846	2026-06-01 15:26:58	2026-06-01 15:26:58
2573	28	Phường Hòa Lợi	25849	2026-06-01 15:26:58	2026-06-01 15:26:58
2574	28	Phường Tân Uyên	25888	2026-06-01 15:26:58	2026-06-01 15:26:58
2575	28	Phường Tân Khánh	25891	2026-06-01 15:26:58	2026-06-01 15:26:58
2576	28	Phường Vĩnh Tân	25912	2026-06-01 15:26:58	2026-06-01 15:26:58
2577	28	Phường Bình Cơ	25915	2026-06-01 15:26:58	2026-06-01 15:26:58
2578	28	Phường Tân Hiệp	25920	2026-06-01 15:26:58	2026-06-01 15:26:58
2579	28	Phường Dĩ An	25942	2026-06-01 15:26:58	2026-06-01 15:26:58
2580	28	Phường Tân Đông Hiệp	25945	2026-06-01 15:26:58	2026-06-01 15:26:58
2581	28	Phường Đông Hòa	25951	2026-06-01 15:26:58	2026-06-01 15:26:58
2582	28	Phường Lái Thiêu	25966	2026-06-01 15:26:58	2026-06-01 15:26:58
2583	28	Phường Thuận Giao	25969	2026-06-01 15:26:58	2026-06-01 15:26:58
2584	28	Phường An Phú	25975	2026-06-01 15:26:58	2026-06-01 15:26:58
2585	28	Phường Thuận An	25978	2026-06-01 15:26:58	2026-06-01 15:26:58
2586	28	Phường Bình Hòa	25987	2026-06-01 15:26:58	2026-06-01 15:26:58
2587	28	Phường Vũng Tàu	26506	2026-06-01 15:26:58	2026-06-01 15:26:58
2588	28	Phường Tam Thắng	26526	2026-06-01 15:26:58	2026-06-01 15:26:58
2589	28	Phường Rạch Dừa	26536	2026-06-01 15:26:58	2026-06-01 15:26:58
2590	28	Phường Phước Thắng	26542	2026-06-01 15:26:58	2026-06-01 15:26:58
2591	28	Phường Bà Rịa	26560	2026-06-01 15:26:58	2026-06-01 15:26:58
2592	28	Phường Long Hương	26566	2026-06-01 15:26:58	2026-06-01 15:26:58
2593	28	Phường Tam Long	26572	2026-06-01 15:26:58	2026-06-01 15:26:58
2594	28	Phường Phú Mỹ	26704	2026-06-01 15:26:58	2026-06-01 15:26:58
2595	28	Phường Tân Hải	26710	2026-06-01 15:26:58	2026-06-01 15:26:58
2596	28	Phường Tân Phước	26713	2026-06-01 15:26:58	2026-06-01 15:26:58
2597	28	Phường Tân Thành	26725	2026-06-01 15:26:58	2026-06-01 15:26:58
2598	28	Phường Tân Định	26737	2026-06-01 15:26:58	2026-06-01 15:26:58
2599	28	Phường Sài Gòn	26740	2026-06-01 15:26:58	2026-06-01 15:26:58
2600	28	Phường Bến Thành	26743	2026-06-01 15:26:58	2026-06-01 15:26:58
2601	28	Phường Cầu Ông Lãnh	26758	2026-06-01 15:26:58	2026-06-01 15:26:58
2602	28	Phường An Phú Đông	26767	2026-06-01 15:26:58	2026-06-01 15:26:58
2603	28	Phường Thới An	26773	2026-06-01 15:26:58	2026-06-01 15:26:58
2604	28	Phường Tân Thới Hiệp	26782	2026-06-01 15:26:58	2026-06-01 15:26:58
2605	28	Phường Trung Mỹ Tây	26785	2026-06-01 15:26:58	2026-06-01 15:26:58
2606	28	Phường Đông Hưng Thuận	26791	2026-06-01 15:26:58	2026-06-01 15:26:58
2607	28	Phường Linh Xuân	26800	2026-06-01 15:26:58	2026-06-01 15:26:58
2608	28	Phường Tam Bình	26803	2026-06-01 15:26:58	2026-06-01 15:26:58
2609	28	Phường Hiệp Bình	26809	2026-06-01 15:26:58	2026-06-01 15:26:58
2610	28	Phường Thủ Đức	26824	2026-06-01 15:26:58	2026-06-01 15:26:58
2611	28	Phường Long Bình	26833	2026-06-01 15:26:58	2026-06-01 15:26:58
2612	28	Phường Tăng Nhơn Phú	26842	2026-06-01 15:26:58	2026-06-01 15:26:58
2613	28	Phường Phước Long	26848	2026-06-01 15:26:58	2026-06-01 15:26:58
2614	28	Phường Long Phước	26857	2026-06-01 15:26:58	2026-06-01 15:26:58
2615	28	Phường Long Trường	26860	2026-06-01 15:26:58	2026-06-01 15:26:58
2616	28	Phường An Nhơn	26876	2026-06-01 15:26:58	2026-06-01 15:26:58
2617	28	Phường An Hội Đông	26878	2026-06-01 15:26:58	2026-06-01 15:26:58
2618	28	Phường An Hội Tây	26882	2026-06-01 15:26:58	2026-06-01 15:26:58
2619	28	Phường Gò Vấp	26884	2026-06-01 15:26:58	2026-06-01 15:26:58
2620	28	Phường Hạnh Thông	26890	2026-06-01 15:26:58	2026-06-01 15:26:58
2621	28	Phường Thông Tây Hội	26898	2026-06-01 15:26:58	2026-06-01 15:26:58
2622	28	Phường Bình Lợi Trung	26905	2026-06-01 15:26:58	2026-06-01 15:26:58
2623	28	Phường Bình Quới	26911	2026-06-01 15:26:58	2026-06-01 15:26:58
2624	28	Phường Bình Thạnh	26929	2026-06-01 15:26:58	2026-06-01 15:26:58
2625	28	Phường Gia Định	26944	2026-06-01 15:26:58	2026-06-01 15:26:58
2626	28	Phường Thạnh Mỹ Tây	26956	2026-06-01 15:26:58	2026-06-01 15:26:58
2627	28	Phường Tân Sơn Nhất	26968	2026-06-01 15:26:58	2026-06-01 15:26:58
2628	28	Phường Tân Sơn Hòa	26977	2026-06-01 15:26:58	2026-06-01 15:26:58
2629	28	Phường Bảy Hiền	26983	2026-06-01 15:26:58	2026-06-01 15:26:58
2630	28	Phường Tân Hòa	26995	2026-06-01 15:26:58	2026-06-01 15:26:58
2631	28	Phường Tân Bình	27004	2026-06-01 15:26:58	2026-06-01 15:26:58
2632	28	Phường Tân Sơn	27007	2026-06-01 15:26:58	2026-06-01 15:26:58
2633	28	Phường Tây Thạnh	27013	2026-06-01 15:26:58	2026-06-01 15:26:58
2634	28	Phường Tân Sơn Nhì	27019	2026-06-01 15:26:58	2026-06-01 15:26:58
2635	28	Phường Phú Thọ Hòa	27022	2026-06-01 15:26:58	2026-06-01 15:26:58
2636	28	Phường Phú Thạnh	27028	2026-06-01 15:26:58	2026-06-01 15:26:58
2637	28	Phường Tân Phú	27031	2026-06-01 15:26:58	2026-06-01 15:26:58
2638	28	Phường Đức Nhuận	27043	2026-06-01 15:26:58	2026-06-01 15:26:58
2639	28	Phường Cầu Kiệu	27058	2026-06-01 15:26:58	2026-06-01 15:26:58
2640	28	Phường Phú Nhuận	27073	2026-06-01 15:26:58	2026-06-01 15:26:58
2641	28	Phường An Khánh	27094	2026-06-01 15:26:58	2026-06-01 15:26:58
2642	28	Phường Bình Trưng	27097	2026-06-01 15:26:58	2026-06-01 15:26:58
2643	28	Phường Cát Lái	27112	2026-06-01 15:26:58	2026-06-01 15:26:58
2644	28	Phường Xuân Hòa	27139	2026-06-01 15:26:58	2026-06-01 15:26:58
2645	28	Phường Nhiêu Lộc	27142	2026-06-01 15:26:58	2026-06-01 15:26:58
2646	28	Phường Bàn Cờ	27154	2026-06-01 15:26:58	2026-06-01 15:26:58
2647	28	Phường Hòa Hưng	27163	2026-06-01 15:26:58	2026-06-01 15:26:58
2648	28	Phường Diên Hồng	27169	2026-06-01 15:26:58	2026-06-01 15:26:58
2649	28	Phường Vườn Lài	27190	2026-06-01 15:26:58	2026-06-01 15:26:58
2650	28	Phường Hòa Bình	27211	2026-06-01 15:26:58	2026-06-01 15:26:58
2651	28	Phường Phú Thọ	27226	2026-06-01 15:26:58	2026-06-01 15:26:58
2652	28	Phường Bình Thới	27232	2026-06-01 15:26:58	2026-06-01 15:26:58
2653	28	Phường Minh Phụng	27238	2026-06-01 15:26:58	2026-06-01 15:26:58
2654	28	Phường Xóm Chiếu	27259	2026-06-01 15:26:58	2026-06-01 15:26:58
2655	28	Phường Khánh Hội	27265	2026-06-01 15:26:58	2026-06-01 15:26:58
2656	28	Phường Vĩnh Hội	27286	2026-06-01 15:26:58	2026-06-01 15:26:58
2657	28	Phường Chợ Quán	27301	2026-06-01 15:26:58	2026-06-01 15:26:58
2658	28	Phường An Đông	27316	2026-06-01 15:26:58	2026-06-01 15:26:58
2659	28	Phường Chợ Lớn	27343	2026-06-01 15:26:58	2026-06-01 15:26:58
2660	28	Phường Phú Lâm	27349	2026-06-01 15:26:58	2026-06-01 15:26:58
2661	28	Phường Bình Phú	27364	2026-06-01 15:26:58	2026-06-01 15:26:58
2662	28	Phường Bình Tây	27367	2026-06-01 15:26:58	2026-06-01 15:26:58
2663	28	Phường Bình Tiên	27373	2026-06-01 15:26:58	2026-06-01 15:26:58
2664	28	Phường Chánh Hưng	27418	2026-06-01 15:26:58	2026-06-01 15:26:58
2665	28	Phường Bình Đông	27424	2026-06-01 15:26:58	2026-06-01 15:26:58
2666	28	Phường Phú Định	27427	2026-06-01 15:26:58	2026-06-01 15:26:58
2667	28	Phường Bình Hưng Hòa	27439	2026-06-01 15:26:58	2026-06-01 15:26:58
2668	28	Phường Bình Tân	27442	2026-06-01 15:26:58	2026-06-01 15:26:58
2669	28	Phường Bình Trị Đông	27448	2026-06-01 15:26:58	2026-06-01 15:26:58
2670	28	Phường Tân Tạo	27457	2026-06-01 15:26:58	2026-06-01 15:26:58
2671	28	Phường An Lạc	27460	2026-06-01 15:26:58	2026-06-01 15:26:58
2672	28	Phường Tân Hưng	27475	2026-06-01 15:26:58	2026-06-01 15:26:58
2673	28	Phường Tân Thuận	27478	2026-06-01 15:26:58	2026-06-01 15:26:58
2674	28	Phường Phú Thuận	27484	2026-06-01 15:26:58	2026-06-01 15:26:58
2675	28	Phường Tân Mỹ	27487	2026-06-01 15:26:58	2026-06-01 15:26:58
2676	28	Xã Dầu Tiếng	25777	2026-06-01 15:26:58	2026-06-01 15:26:58
2677	28	Xã Minh Thạnh	25780	2026-06-01 15:26:58	2026-06-01 15:26:58
2678	28	Xã Long Hòa	25792	2026-06-01 15:26:58	2026-06-01 15:26:58
2679	28	Xã Thanh An	25807	2026-06-01 15:26:58	2026-06-01 15:26:58
2680	28	Xã Trừ Văn Thố	25819	2026-06-01 15:26:58	2026-06-01 15:26:58
2681	28	Xã Bàu Bàng	25822	2026-06-01 15:26:58	2026-06-01 15:26:58
2682	28	Xã Phú Giáo	25858	2026-06-01 15:26:58	2026-06-01 15:26:58
2683	28	Xã Phước Thành	25864	2026-06-01 15:26:58	2026-06-01 15:26:58
2684	28	Xã An Long	25867	2026-06-01 15:26:58	2026-06-01 15:26:58
2685	28	Xã Phước Hòa	25882	2026-06-01 15:26:58	2026-06-01 15:26:58
2686	28	Xã Bắc Tân Uyên	25906	2026-06-01 15:26:58	2026-06-01 15:26:58
2687	28	Xã Thường Tân	25909	2026-06-01 15:26:58	2026-06-01 15:26:58
2688	28	Xã Long Sơn	26545	2026-06-01 15:26:58	2026-06-01 15:26:58
2689	28	Xã Ngãi Giao	26575	2026-06-01 15:26:59	2026-06-01 15:26:59
2690	28	Xã Xuân Sơn	26584	2026-06-01 15:26:59	2026-06-01 15:26:59
2691	28	Xã Bình Giã	26590	2026-06-01 15:26:59	2026-06-01 15:26:59
2692	28	Xã Châu Đức	26596	2026-06-01 15:26:59	2026-06-01 15:26:59
2693	28	Xã Kim Long	26608	2026-06-01 15:26:59	2026-06-01 15:26:59
2694	28	Xã Nghĩa Thành	26617	2026-06-01 15:26:59	2026-06-01 15:26:59
2695	28	Xã Hồ Tràm	26620	2026-06-01 15:26:59	2026-06-01 15:26:59
2696	28	Xã Xuyên Mộc	26632	2026-06-01 15:26:59	2026-06-01 15:26:59
2697	28	Xã Bàu Lâm	26638	2026-06-01 15:26:59	2026-06-01 15:26:59
2698	28	Xã Hòa Hội	26641	2026-06-01 15:26:59	2026-06-01 15:26:59
2699	28	Xã Hòa Hiệp	26647	2026-06-01 15:26:59	2026-06-01 15:26:59
2700	28	Xã Bình Châu	26656	2026-06-01 15:26:59	2026-06-01 15:26:59
2701	28	Xã Long Điền	26659	2026-06-01 15:26:59	2026-06-01 15:26:59
2702	28	Xã Long Hải	26662	2026-06-01 15:26:59	2026-06-01 15:26:59
2703	28	Xã Đất Đỏ	26680	2026-06-01 15:26:59	2026-06-01 15:26:59
2704	28	Xã Phước Hải	26686	2026-06-01 15:26:59	2026-06-01 15:26:59
2705	28	Xã Châu Pha	26728	2026-06-01 15:26:59	2026-06-01 15:26:59
2706	28	Xã Tân An Hội	27496	2026-06-01 15:26:59	2026-06-01 15:26:59
2707	28	Xã An Nhơn Tây	27508	2026-06-01 15:26:59	2026-06-01 15:26:59
2708	28	Xã Nhuận Đức	27511	2026-06-01 15:26:59	2026-06-01 15:26:59
2709	28	Xã Thái Mỹ	27526	2026-06-01 15:26:59	2026-06-01 15:26:59
2710	28	Xã Phú Hòa Đông	27541	2026-06-01 15:26:59	2026-06-01 15:26:59
2711	28	Xã Bình Mỹ	27544	2026-06-01 15:26:59	2026-06-01 15:26:59
2712	28	Xã Củ Chi	27553	2026-06-01 15:26:59	2026-06-01 15:26:59
2713	28	Xã Hóc Môn	27559	2026-06-01 15:26:59	2026-06-01 15:26:59
2714	28	Xã Đông Thạnh	27568	2026-06-01 15:26:59	2026-06-01 15:26:59
2715	28	Xã Xuân Thới Sơn	27577	2026-06-01 15:26:59	2026-06-01 15:26:59
2716	28	Xã Bà Điểm	27592	2026-06-01 15:26:59	2026-06-01 15:26:59
2717	28	Xã Tân Nhựt	27595	2026-06-01 15:26:59	2026-06-01 15:26:59
2718	28	Xã Vĩnh Lộc	27601	2026-06-01 15:26:59	2026-06-01 15:26:59
2719	28	Xã Tân Vĩnh Lộc	27604	2026-06-01 15:26:59	2026-06-01 15:26:59
2720	28	Xã Bình Lợi	27610	2026-06-01 15:26:59	2026-06-01 15:26:59
2721	28	Xã Bình Hưng	27619	2026-06-01 15:26:59	2026-06-01 15:26:59
2722	28	Xã Hưng Long	27628	2026-06-01 15:26:59	2026-06-01 15:26:59
2723	28	Xã Bình Chánh	27637	2026-06-01 15:26:59	2026-06-01 15:26:59
2724	28	Xã Nhà Bè	27655	2026-06-01 15:26:59	2026-06-01 15:26:59
2725	28	Xã Hiệp Phước	27658	2026-06-01 15:26:59	2026-06-01 15:26:59
2726	28	Xã Cần Giờ	27664	2026-06-01 15:26:59	2026-06-01 15:26:59
2727	28	Xã Bình Khánh	27667	2026-06-01 15:26:59	2026-06-01 15:26:59
2728	28	Xã An Thới Đông	27673	2026-06-01 15:26:59	2026-06-01 15:26:59
2729	28	Xã Thạnh An	27676	2026-06-01 15:26:59	2026-06-01 15:26:59
2730	28	Đặc khu Côn Đảo	26732	2026-06-01 15:26:59	2026-06-01 15:26:59
2731	29	Phường Tân Ninh	25459	2026-06-01 15:26:59	2026-06-01 15:26:59
2732	29	Phường Bình Minh	25480	2026-06-01 15:26:59	2026-06-01 15:26:59
2733	29	Phường Ninh Thạnh	25567	2026-06-01 15:26:59	2026-06-01 15:26:59
2734	29	Phường Long Hoa	25630	2026-06-01 15:26:59	2026-06-01 15:26:59
2735	29	Phường Thanh Điền	25633	2026-06-01 15:26:59	2026-06-01 15:26:59
2736	29	Phường Hòa Thành	25645	2026-06-01 15:26:59	2026-06-01 15:26:59
2737	29	Phường Gò Dầu	25654	2026-06-01 15:26:59	2026-06-01 15:26:59
2738	29	Phường Gia Lộc	25672	2026-06-01 15:26:59	2026-06-01 15:26:59
2739	29	Phường Trảng Bàng	25708	2026-06-01 15:26:59	2026-06-01 15:26:59
2740	29	Phường An Tịnh	25732	2026-06-01 15:26:59	2026-06-01 15:26:59
2741	29	Phường Long An	27694	2026-06-01 15:26:59	2026-06-01 15:26:59
2742	29	Phường Tân An	27712	2026-06-01 15:26:59	2026-06-01 15:26:59
2743	29	Phường Khánh Hậu	27715	2026-06-01 15:26:59	2026-06-01 15:26:59
2744	29	Phường Kiến Tường	27787	2026-06-01 15:26:59	2026-06-01 15:26:59
2745	29	Xã Tân Biên	25486	2026-06-01 15:26:59	2026-06-01 15:26:59
2746	29	Xã Tân Lập	25489	2026-06-01 15:26:59	2026-06-01 15:26:59
2747	29	Xã Thạnh Bình	25498	2026-06-01 15:26:59	2026-06-01 15:26:59
2748	29	Xã Trà Vong	25510	2026-06-01 15:26:59	2026-06-01 15:26:59
2749	29	Xã Tân Châu	25516	2026-06-01 15:26:59	2026-06-01 15:26:59
2750	29	Xã Tân Đông	25522	2026-06-01 15:26:59	2026-06-01 15:26:59
2751	29	Xã Tân Hội	25525	2026-06-01 15:26:59	2026-06-01 15:26:59
2752	29	Xã Tân Hòa	25531	2026-06-01 15:26:59	2026-06-01 15:26:59
2753	29	Xã Tân Thành	25534	2026-06-01 15:26:59	2026-06-01 15:26:59
2754	29	Xã Tân Phú	25549	2026-06-01 15:26:59	2026-06-01 15:26:59
2755	29	Xã Dương Minh Châu	25552	2026-06-01 15:26:59	2026-06-01 15:26:59
2756	29	Xã Cầu Khởi	25573	2026-06-01 15:26:59	2026-06-01 15:26:59
2757	29	Xã Lộc Ninh	25579	2026-06-01 15:26:59	2026-06-01 15:26:59
2758	29	Xã Châu Thành	25585	2026-06-01 15:26:59	2026-06-01 15:26:59
2759	29	Xã Hảo Đước	25588	2026-06-01 15:26:59	2026-06-01 15:26:59
2760	29	Xã Phước Vinh	25591	2026-06-01 15:26:59	2026-06-01 15:26:59
2761	29	Xã Hòa Hội	25606	2026-06-01 15:26:59	2026-06-01 15:26:59
2762	29	Xã Ninh Điền	25621	2026-06-01 15:26:59	2026-06-01 15:26:59
2763	29	Xã Thạnh Đức	25657	2026-06-01 15:26:59	2026-06-01 15:26:59
2764	29	Xã Phước Thạnh	25663	2026-06-01 15:26:59	2026-06-01 15:26:59
2765	29	Xã Truông Mít	25666	2026-06-01 15:26:59	2026-06-01 15:26:59
2766	29	Xã Bến Cầu	25681	2026-06-01 15:26:59	2026-06-01 15:26:59
2767	29	Xã Long Chữ	25684	2026-06-01 15:26:59	2026-06-01 15:26:59
2768	29	Xã Long Thuận	25702	2026-06-01 15:26:59	2026-06-01 15:26:59
2769	29	Xã Hưng Thuận	25711	2026-06-01 15:26:59	2026-06-01 15:26:59
2770	29	Xã Phước Chỉ	25729	2026-06-01 15:26:59	2026-06-01 15:26:59
2771	29	Xã Tân Hưng	27721	2026-06-01 15:26:59	2026-06-01 15:26:59
2772	29	Xã Hưng Điền	27727	2026-06-01 15:26:59	2026-06-01 15:26:59
2773	29	Xã Vĩnh Thạnh	27736	2026-06-01 15:26:59	2026-06-01 15:26:59
2774	29	Xã Vĩnh Châu	27748	2026-06-01 15:26:59	2026-06-01 15:26:59
2775	29	Xã Vĩnh Hưng	27757	2026-06-01 15:26:59	2026-06-01 15:26:59
2776	29	Xã Khánh Hưng	27763	2026-06-01 15:26:59	2026-06-01 15:26:59
2777	29	Xã Tuyên Bình	27775	2026-06-01 15:26:59	2026-06-01 15:26:59
2778	29	Xã Bình Hiệp	27793	2026-06-01 15:26:59	2026-06-01 15:26:59
2779	29	Xã Bình Hòa	27811	2026-06-01 15:26:59	2026-06-01 15:26:59
2780	29	Xã Tuyên Thạnh	27817	2026-06-01 15:26:59	2026-06-01 15:26:59
2781	29	Xã Mộc Hóa	27823	2026-06-01 15:26:59	2026-06-01 15:26:59
2782	29	Xã Tân Thạnh	27826	2026-06-01 15:26:59	2026-06-01 15:26:59
2783	29	Xã Nhơn Hòa Lập	27838	2026-06-01 15:26:59	2026-06-01 15:26:59
2784	29	Xã Hậu Thạnh	27841	2026-06-01 15:26:59	2026-06-01 15:26:59
2785	29	Xã Nhơn Ninh	27856	2026-06-01 15:26:59	2026-06-01 15:26:59
2786	29	Xã Thạnh Hóa	27865	2026-06-01 15:26:59	2026-06-01 15:26:59
2787	29	Xã Bình Thành	27868	2026-06-01 15:26:59	2026-06-01 15:26:59
2788	29	Xã Thạnh Phước	27877	2026-06-01 15:26:59	2026-06-01 15:26:59
2789	29	Xã Tân Tây	27889	2026-06-01 15:26:59	2026-06-01 15:26:59
2790	29	Xã Đông Thành	27898	2026-06-01 15:26:59	2026-06-01 15:26:59
2791	29	Xã Mỹ Quý	27907	2026-06-01 15:26:59	2026-06-01 15:26:59
2792	29	Xã Đức Huệ	27925	2026-06-01 15:26:59	2026-06-01 15:26:59
2793	29	Xã Hậu Nghĩa	27931	2026-06-01 15:26:59	2026-06-01 15:26:59
2794	29	Xã Đức Hòa	27937	2026-06-01 15:26:59	2026-06-01 15:26:59
2795	29	Xã An Ninh	27943	2026-06-01 15:26:59	2026-06-01 15:26:59
2796	29	Xã Hiệp Hòa	27952	2026-06-01 15:26:59	2026-06-01 15:26:59
2797	29	Xã Đức Lập	27964	2026-06-01 15:26:59	2026-06-01 15:26:59
2798	29	Xã Mỹ Hạnh	27976	2026-06-01 15:26:59	2026-06-01 15:26:59
2799	29	Xã Hòa Khánh	27979	2026-06-01 15:26:59	2026-06-01 15:26:59
2800	29	Xã Bến Lức	27991	2026-06-01 15:26:59	2026-06-01 15:26:59
2801	29	Xã Thạnh Lợi	27994	2026-06-01 15:26:59	2026-06-01 15:26:59
2802	29	Xã Lương Hòa	28003	2026-06-01 15:26:59	2026-06-01 15:26:59
2803	29	Xã Bình Đức	28015	2026-06-01 15:26:59	2026-06-01 15:26:59
2804	29	Xã Mỹ Yên	28018	2026-06-01 15:26:59	2026-06-01 15:26:59
2805	29	Xã Thủ Thừa	28036	2026-06-01 15:26:59	2026-06-01 15:26:59
2806	29	Xã Mỹ Thạnh	28051	2026-06-01 15:26:59	2026-06-01 15:26:59
2807	29	Xã Mỹ An	28066	2026-06-01 15:26:59	2026-06-01 15:26:59
2808	29	Xã Tân Long	28072	2026-06-01 15:26:59	2026-06-01 15:26:59
2809	29	Xã Tân Trụ	28075	2026-06-01 15:26:59	2026-06-01 15:26:59
2810	29	Xã Nhựt Tảo	28087	2026-06-01 15:26:59	2026-06-01 15:26:59
2811	29	Xã Vàm Cỏ	28093	2026-06-01 15:26:59	2026-06-01 15:26:59
2812	29	Xã Cần Đước	28108	2026-06-01 15:26:59	2026-06-01 15:26:59
2813	29	Xã Rạch Kiến	28114	2026-06-01 15:26:59	2026-06-01 15:26:59
2814	29	Xã Long Cang	28126	2026-06-01 15:26:59	2026-06-01 15:26:59
2815	29	Xã Mỹ Lệ	28132	2026-06-01 15:26:59	2026-06-01 15:26:59
2816	29	Xã Tân Lân	28138	2026-06-01 15:26:59	2026-06-01 15:26:59
2817	29	Xã Long Hưu	28144	2026-06-01 15:26:59	2026-06-01 15:26:59
2818	29	Xã Cần Giuộc	28159	2026-06-01 15:26:59	2026-06-01 15:26:59
2819	29	Xã Phước Lý	28165	2026-06-01 15:26:59	2026-06-01 15:26:59
2820	29	Xã Mỹ Lộc	28177	2026-06-01 15:26:59	2026-06-01 15:26:59
2821	29	Xã Phước Vĩnh Tây	28201	2026-06-01 15:26:59	2026-06-01 15:26:59
2822	29	Xã Tân Tập	28207	2026-06-01 15:26:59	2026-06-01 15:26:59
2823	29	Xã Tầm Vu	28210	2026-06-01 15:26:59	2026-06-01 15:26:59
2824	29	Xã Vĩnh Công	28222	2026-06-01 15:26:59	2026-06-01 15:26:59
2825	29	Xã Thuận Mỹ	28225	2026-06-01 15:26:59	2026-06-01 15:26:59
2826	29	Xã An Lục Long	28243	2026-06-01 15:26:59	2026-06-01 15:26:59
2827	30	Phường Mỹ Tho	28261	2026-06-01 15:26:59	2026-06-01 15:26:59
2828	30	Phường Đạo Thạnh	28249	2026-06-01 15:26:59	2026-06-01 15:26:59
2829	30	Phường Mỹ Phong	28273	2026-06-01 15:26:59	2026-06-01 15:26:59
2830	30	Phường Thới Sơn	28270	2026-06-01 15:26:59	2026-06-01 15:26:59
2831	30	Phường Trung An	28285	2026-06-01 15:26:59	2026-06-01 15:26:59
2832	30	Phường Gò Công	28306	2026-06-01 15:26:59	2026-06-01 15:26:59
2833	30	Phường Long Thuận	28297	2026-06-01 15:26:59	2026-06-01 15:26:59
2834	30	Phường Sơn Qui	28729	2026-06-01 15:26:59	2026-06-01 15:26:59
2835	30	Phường Bình Xuân	28315	2026-06-01 15:26:59	2026-06-01 15:26:59
2836	30	Phường Mỹ Phước Tây	28435	2026-06-01 15:26:59	2026-06-01 15:26:59
2837	30	Phường Thanh Hòa	28436	2026-06-01 15:26:59	2026-06-01 15:26:59
2838	30	Phường Cai Lậy	28439	2026-06-01 15:26:59	2026-06-01 15:26:59
2839	30	Phường Nhị Quý	28477	2026-06-01 15:26:59	2026-06-01 15:26:59
2840	30	Xã Tân Phú	28468	2026-06-01 15:26:59	2026-06-01 15:26:59
2841	30	Xã Thanh Hưng	28426	2026-06-01 15:26:59	2026-06-01 15:26:59
2842	30	Xã An Hữu	28429	2026-06-01 15:26:59	2026-06-01 15:26:59
2843	30	Xã Mỹ Lợi	28414	2026-06-01 15:26:59	2026-06-01 15:26:59
2844	30	Xã Mỹ Đức Tây	28405	2026-06-01 15:26:59	2026-06-01 15:26:59
2845	30	Xã Mỹ Thiện	28378	2026-06-01 15:26:59	2026-06-01 15:26:59
2846	30	Xã Hậu Mỹ	28366	2026-06-01 15:26:59	2026-06-01 15:26:59
2847	30	Xã Hội Cư	28393	2026-06-01 15:26:59	2026-06-01 15:26:59
2848	30	Xã Cái Bè	28360	2026-06-01 15:26:59	2026-06-01 15:26:59
2849	30	Xã Bình Phú	28471	2026-06-01 15:26:59	2026-06-01 15:26:59
2850	30	Xã Hiệp Đức	28501	2026-06-01 15:26:59	2026-06-01 15:26:59
2851	30	Xã Ngũ Hiệp	28516	2026-06-01 15:26:59	2026-06-01 15:26:59
2852	30	Xã Long Tiên	28504	2026-06-01 15:26:59	2026-06-01 15:26:59
2853	30	Xã Mỹ Thành	28456	2026-06-01 15:26:59	2026-06-01 15:26:59
2854	30	Xã Thạnh Phú	28444	2026-06-01 15:26:59	2026-06-01 15:26:59
2855	30	Xã Tân Phước 1	28321	2026-06-01 15:26:59	2026-06-01 15:26:59
2856	30	Xã Tân Phước 2	28327	2026-06-01 15:26:59	2026-06-01 15:26:59
2857	30	Xã Tân Phước	28345	2026-06-01 15:26:59	2026-06-01 15:26:59
2858	30	Xã Hưng Thạnh	28336	2026-06-01 15:26:59	2026-06-01 15:26:59
2859	30	Xã Tân Hương	28525	2026-06-01 15:26:59	2026-06-01 15:26:59
2860	30	Xã Châu Thành	28519	2026-06-01 15:26:59	2026-06-01 15:26:59
2861	30	Xã Long Hưng	28537	2026-06-01 15:26:59	2026-06-01 15:26:59
2862	30	Xã Long Định	28543	2026-06-01 15:26:59	2026-06-01 15:26:59
2863	30	Xã Vĩnh Kim	28576	2026-06-01 15:26:59	2026-06-01 15:26:59
2864	30	Xã Kim Sơn	28582	2026-06-01 15:26:59	2026-06-01 15:26:59
2865	30	Xã Bình Trưng	28564	2026-06-01 15:26:59	2026-06-01 15:26:59
2866	30	Xã Mỹ Tịnh An	28603	2026-06-01 15:26:59	2026-06-01 15:26:59
2867	30	Xã Lương Hòa Lạc	28615	2026-06-01 15:26:59	2026-06-01 15:26:59
2868	30	Xã Tân Thuận Bình	28627	2026-06-01 15:26:59	2026-06-01 15:26:59
2869	30	Xã Chợ Gạo	28594	2026-06-01 15:26:59	2026-06-01 15:26:59
2870	30	Xã An Thạnh Thủy	28633	2026-06-01 15:26:59	2026-06-01 15:26:59
2871	30	Xã Bình Ninh	28648	2026-06-01 15:26:59	2026-06-01 15:26:59
2872	30	Xã Vĩnh Bình	28651	2026-06-01 15:26:59	2026-06-01 15:26:59
2873	30	Xã Đồng Sơn	28660	2026-06-01 15:26:59	2026-06-01 15:26:59
2874	30	Xã Phú Thành	28663	2026-06-01 15:26:59	2026-06-01 15:26:59
2875	30	Xã Long Bình	28687	2026-06-01 15:26:59	2026-06-01 15:26:59
2876	30	Xã Vĩnh Hựu	28678	2026-06-01 15:26:59	2026-06-01 15:26:59
2877	30	Xã Gò Công Đông	28747	2026-06-01 15:26:59	2026-06-01 15:26:59
2878	30	Xã Tân Điền	28738	2026-06-01 15:26:59	2026-06-01 15:26:59
2879	30	Xã Tân Hòa	28702	2026-06-01 15:26:59	2026-06-01 15:26:59
2880	30	Xã Tân Đông	28723	2026-06-01 15:26:59	2026-06-01 15:26:59
2881	30	Xã Gia Thuận	28720	2026-06-01 15:26:59	2026-06-01 15:26:59
2882	30	Xã Tân Thới	28693	2026-06-01 15:26:59	2026-06-01 15:26:59
2883	30	Xã Tân Phú Đông	28696	2026-06-01 15:26:59	2026-06-01 15:26:59
2884	30	Xã Tân Hồng	29926	2026-06-01 15:26:59	2026-06-01 15:26:59
2885	30	Xã Tân Thành	29938	2026-06-01 15:26:59	2026-06-01 15:26:59
2886	30	Xã Tân Hộ Cơ	29929	2026-06-01 15:26:59	2026-06-01 15:26:59
2887	30	Xã An Phước	29944	2026-06-01 15:26:59	2026-06-01 15:26:59
2888	30	Phường An Bình	29954	2026-06-01 15:26:59	2026-06-01 15:26:59
2889	30	Phường Hồng Ngự	29955	2026-06-01 15:26:59	2026-06-01 15:26:59
2890	30	Phường Thường Lạc	29978	2026-06-01 15:26:59	2026-06-01 15:26:59
2891	30	Xã Thường Phước	29971	2026-06-01 15:26:59	2026-06-01 15:26:59
2892	30	Xã Long Khánh	29983	2026-06-01 15:26:59	2026-06-01 15:26:59
2893	30	Xã Long Phú Thuận	29992	2026-06-01 15:26:59	2026-06-01 15:26:59
2894	30	Xã An Hòa	30019	2026-06-01 15:26:59	2026-06-01 15:26:59
2895	30	Xã Tam Nông	30010	2026-06-01 15:26:59	2026-06-01 15:26:59
2896	30	Xã Phú Thọ	30034	2026-06-01 15:26:59	2026-06-01 15:26:59
2897	30	Xã Tràm Chim	30001	2026-06-01 15:26:59	2026-06-01 15:26:59
2898	30	Xã Phú Cường	30025	2026-06-01 15:26:59	2026-06-01 15:26:59
2899	30	Xã An Long	30028	2026-06-01 15:26:59	2026-06-01 15:26:59
2900	30	Xã Thanh Bình	30130	2026-06-01 15:26:59	2026-06-01 15:26:59
2901	30	Xã Tân Thạnh	30157	2026-06-01 15:26:59	2026-06-01 15:26:59
2902	30	Xã Bình Thành	30163	2026-06-01 15:26:59	2026-06-01 15:26:59
2903	30	Xã Tân Long	30154	2026-06-01 15:26:59	2026-06-01 15:26:59
2904	30	Xã Tháp Mười	30037	2026-06-01 15:26:59	2026-06-01 15:26:59
2905	30	Xã Thanh Mỹ	30073	2026-06-01 15:26:59	2026-06-01 15:26:59
2906	30	Xã Mỹ Quí	30055	2026-06-01 15:26:59	2026-06-01 15:26:59
2907	30	Xã Đốc Binh Kiều	30061	2026-06-01 15:26:59	2026-06-01 15:26:59
2908	30	Xã Trường Xuân	30046	2026-06-01 15:26:59	2026-06-01 15:26:59
2909	30	Xã Phương Thịnh	30043	2026-06-01 15:26:59	2026-06-01 15:26:59
2910	30	Xã Phong Mỹ	30088	2026-06-01 15:26:59	2026-06-01 15:26:59
2911	30	Xã Ba Sao	30085	2026-06-01 15:26:59	2026-06-01 15:26:59
2912	30	Xã Mỹ Thọ	30076	2026-06-01 15:26:59	2026-06-01 15:26:59
2913	30	Xã Bình Hàng Trung	30118	2026-06-01 15:26:59	2026-06-01 15:26:59
2914	30	Xã Mỹ Hiệp	30112	2026-06-01 15:26:59	2026-06-01 15:26:59
2915	30	Phường Cao Lãnh	29869	2026-06-01 15:26:59	2026-06-01 15:26:59
2916	30	Phường Mỹ Ngãi	29884	2026-06-01 15:26:59	2026-06-01 15:26:59
2917	30	Phường Mỹ Trà	29888	2026-06-01 15:26:59	2026-06-01 15:26:59
2918	30	Xã Mỹ An Hưng	30178	2026-06-01 15:26:59	2026-06-01 15:26:59
2919	30	Xã Tân Khánh Trung	30184	2026-06-01 15:26:59	2026-06-01 15:26:59
2920	30	Xã Lấp Vò	30169	2026-06-01 15:26:59	2026-06-01 15:26:59
2921	30	Xã Lai Vung	30226	2026-06-01 15:26:59	2026-06-01 15:26:59
2922	30	Xã Hòa Long	30208	2026-06-01 15:26:59	2026-06-01 15:26:59
2923	30	Xã Phong Hòa	30235	2026-06-01 15:26:59	2026-06-01 15:26:59
2924	30	Phường Sa Đéc	29905	2026-06-01 15:26:59	2026-06-01 15:26:59
2925	30	Xã Tân Dương	30214	2026-06-01 15:26:59	2026-06-01 15:26:59
2926	30	Xã Phú Hựu	30244	2026-06-01 15:26:59	2026-06-01 15:26:59
2927	30	Xã Tân Nhuận Đông	30253	2026-06-01 15:26:59	2026-06-01 15:26:59
2928	30	Xã Tân Phú Trung	30259	2026-06-01 15:26:59	2026-06-01 15:26:59
2929	31	Phường Phú Khương	28756	2026-06-01 15:26:59	2026-06-01 15:26:59
2930	31	Phường An Hội	28777	2026-06-01 15:26:59	2026-06-01 15:26:59
2931	31	Phường Sơn Đông	28783	2026-06-01 15:26:59	2026-06-01 15:26:59
2932	31	Phường Bến Tre	28789	2026-06-01 15:26:59	2026-06-01 15:26:59
2933	31	Phường Phú Tân	28858	2026-06-01 15:26:59	2026-06-01 15:26:59
2934	31	Phường Trà Vinh	29242	2026-06-01 15:26:59	2026-06-01 15:26:59
2935	31	Phường Nguyệt Hóa	29254	2026-06-01 15:26:59	2026-06-01 15:26:59
2936	31	Phường Long Đức	29263	2026-06-01 15:26:59	2026-06-01 15:26:59
2937	31	Phường Hòa Thuận	29398	2026-06-01 15:26:59	2026-06-01 15:26:59
2938	31	Phường Duyên Hải	29512	2026-06-01 15:26:59	2026-06-01 15:26:59
2939	31	Phường Trường Long Hòa	29516	2026-06-01 15:26:59	2026-06-01 15:26:59
2940	31	Phường Long Châu	29551	2026-06-01 15:26:59	2026-06-01 15:26:59
2941	31	Phường Phước Hậu	29557	2026-06-01 15:26:59	2026-06-01 15:26:59
2942	31	Phường Tân Ngãi	29566	2026-06-01 15:26:59	2026-06-01 15:26:59
2943	31	Phường Thanh Đức	29590	2026-06-01 15:26:59	2026-06-01 15:26:59
2944	31	Phường Tân Hạnh	29593	2026-06-01 15:26:59	2026-06-01 15:26:59
2945	31	Phường Cái Vồn	29770	2026-06-01 15:26:59	2026-06-01 15:26:59
2946	31	Phường Bình Minh	29771	2026-06-01 15:26:59	2026-06-01 15:26:59
2947	31	Phường Đông Thành	29812	2026-06-01 15:26:59	2026-06-01 15:26:59
2948	31	Xã Giao Long	28807	2026-06-01 15:26:59	2026-06-01 15:26:59
2949	31	Xã Phú Túc	28810	2026-06-01 15:26:59	2026-06-01 15:26:59
2950	31	Xã Tân Phú	28840	2026-06-01 15:26:59	2026-06-01 15:26:59
2951	31	Xã Tiên Thủy	28861	2026-06-01 15:26:59	2026-06-01 15:26:59
2952	31	Xã Chợ Lách	28870	2026-06-01 15:26:59	2026-06-01 15:26:59
2953	31	Xã Phú Phụng	28879	2026-06-01 15:26:59	2026-06-01 15:26:59
2954	31	Xã Vĩnh Thành	28894	2026-06-01 15:26:59	2026-06-01 15:26:59
2955	31	Xã Hưng Khánh Trung	28901	2026-06-01 15:26:59	2026-06-01 15:26:59
2956	31	Xã Mỏ Cày	28903	2026-06-01 15:26:59	2026-06-01 15:26:59
2957	31	Xã Phước Mỹ Trung	28915	2026-06-01 15:26:59	2026-06-01 15:26:59
2958	31	Xã Tân Thành Bình	28921	2026-06-01 15:26:59	2026-06-01 15:26:59
2959	31	Xã Đồng Khởi	28945	2026-06-01 15:26:59	2026-06-01 15:26:59
2960	31	Xã Nhuận Phú Tân	28948	2026-06-01 15:26:59	2026-06-01 15:26:59
2961	31	Xã An Định	28957	2026-06-01 15:26:59	2026-06-01 15:26:59
2962	31	Xã Thành Thới	28969	2026-06-01 15:26:59	2026-06-01 15:26:59
2963	31	Xã Hương Mỹ	28981	2026-06-01 15:26:59	2026-06-01 15:26:59
2964	31	Xã Giồng Trôm	28984	2026-06-01 15:26:59	2026-06-01 15:26:59
2965	31	Xã Lương Hòa	28987	2026-06-01 15:26:59	2026-06-01 15:26:59
2966	31	Xã Lương Phú	28993	2026-06-01 15:26:59	2026-06-01 15:26:59
2967	31	Xã Châu Hòa	28996	2026-06-01 15:26:59	2026-06-01 15:26:59
2968	31	Xã Phước Long	29020	2026-06-01 15:26:59	2026-06-01 15:26:59
2969	31	Xã Tân Hào	29029	2026-06-01 15:26:59	2026-06-01 15:26:59
2970	31	Xã Hưng Nhượng	29044	2026-06-01 15:26:59	2026-06-01 15:26:59
2971	31	Xã Bình Đại	29050	2026-06-01 15:26:59	2026-06-01 15:26:59
2972	31	Xã Phú Thuận	29062	2026-06-01 15:26:59	2026-06-01 15:26:59
2973	31	Xã Lộc Thuận	29077	2026-06-01 15:26:59	2026-06-01 15:26:59
2974	31	Xã Châu Hưng	29083	2026-06-01 15:26:59	2026-06-01 15:26:59
2975	31	Xã Thạnh Trị	29089	2026-06-01 15:26:59	2026-06-01 15:26:59
2976	31	Xã Thạnh Phước	29104	2026-06-01 15:26:59	2026-06-01 15:26:59
2977	31	Xã Thới Thuận	29107	2026-06-01 15:26:59	2026-06-01 15:26:59
2978	31	Xã Ba Tri	29110	2026-06-01 15:26:59	2026-06-01 15:26:59
2979	31	Xã Mỹ Chánh Hòa	29122	2026-06-01 15:26:59	2026-06-01 15:26:59
2980	31	Xã Bảo Thạnh	29125	2026-06-01 15:26:59	2026-06-01 15:26:59
2981	31	Xã Tân Xuân	29137	2026-06-01 15:26:59	2026-06-01 15:26:59
2982	31	Xã An Ngãi Trung	29143	2026-06-01 15:26:59	2026-06-01 15:26:59
2983	31	Xã An Hiệp	29158	2026-06-01 15:26:59	2026-06-01 15:26:59
2984	31	Xã Tân Thủy	29167	2026-06-01 15:26:59	2026-06-01 15:26:59
2985	31	Xã Thạnh Phú	29182	2026-06-01 15:26:59	2026-06-01 15:26:59
2986	31	Xã Quới Điền	29191	2026-06-01 15:26:59	2026-06-01 15:26:59
2987	31	Xã Đại Điền	29194	2026-06-01 15:26:59	2026-06-01 15:26:59
2988	31	Xã Thạnh Hải	29221	2026-06-01 15:26:59	2026-06-01 15:26:59
2989	31	Xã An Qui	29224	2026-06-01 15:26:59	2026-06-01 15:26:59
2990	31	Xã Thạnh Phong	29227	2026-06-01 15:26:59	2026-06-01 15:26:59
2991	31	Xã Càng Long	29266	2026-06-01 15:26:59	2026-06-01 15:26:59
2992	31	Xã An Trường	29275	2026-06-01 15:26:59	2026-06-01 15:26:59
2993	31	Xã Tân An	29278	2026-06-01 15:26:59	2026-06-01 15:26:59
2994	31	Xã Bình Phú	29287	2026-06-01 15:26:59	2026-06-01 15:26:59
2995	31	Xã Nhị Long	29302	2026-06-01 15:26:59	2026-06-01 15:26:59
2996	31	Xã Cầu Kè	29308	2026-06-01 15:26:59	2026-06-01 15:26:59
2997	31	Xã An Phú Tân	29317	2026-06-01 15:26:59	2026-06-01 15:26:59
2998	31	Xã Phong Thạnh	29329	2026-06-01 15:26:59	2026-06-01 15:26:59
2999	31	Xã Tam Ngãi	29335	2026-06-01 15:26:59	2026-06-01 15:26:59
3000	31	Xã Tiểu Cần	29341	2026-06-01 15:26:59	2026-06-01 15:26:59
3001	31	Xã Hùng Hòa	29362	2026-06-01 15:26:59	2026-06-01 15:26:59
3002	31	Xã Tập Ngãi	29365	2026-06-01 15:26:59	2026-06-01 15:26:59
3003	31	Xã Tân Hòa	29371	2026-06-01 15:26:59	2026-06-01 15:26:59
3004	31	Xã Châu Thành	29374	2026-06-01 15:26:59	2026-06-01 15:26:59
3005	31	Xã Song Lộc	29386	2026-06-01 15:26:59	2026-06-01 15:26:59
3006	31	Xã Hưng Mỹ	29407	2026-06-01 15:26:59	2026-06-01 15:26:59
3007	31	Xã Hòa Minh	29410	2026-06-01 15:26:59	2026-06-01 15:26:59
3008	31	Xã Long Hòa	29413	2026-06-01 15:26:59	2026-06-01 15:26:59
3009	31	Xã Cầu Ngang	29416	2026-06-01 15:26:59	2026-06-01 15:26:59
3010	31	Xã Mỹ Long	29419	2026-06-01 15:26:59	2026-06-01 15:26:59
3011	31	Xã Vinh Kim	29431	2026-06-01 15:26:59	2026-06-01 15:26:59
3012	31	Xã Nhị Trường	29446	2026-06-01 15:26:59	2026-06-01 15:26:59
3013	31	Xã Hiệp Mỹ	29455	2026-06-01 15:26:59	2026-06-01 15:26:59
3014	31	Xã Trà Cú	29461	2026-06-01 15:26:59	2026-06-01 15:26:59
3015	31	Xã Tập Sơn	29467	2026-06-01 15:26:59	2026-06-01 15:26:59
3016	31	Xã Lưu Nghiệp Anh	29476	2026-06-01 15:26:59	2026-06-01 15:26:59
3017	31	Xã Hàm Giang	29489	2026-06-01 15:26:59	2026-06-01 15:26:59
3018	31	Xã Đại An	29491	2026-06-01 15:26:59	2026-06-01 15:26:59
3019	31	Xã Đôn Châu	29497	2026-06-01 15:26:59	2026-06-01 15:26:59
3020	31	Xã Long Hiệp	29506	2026-06-01 15:26:59	2026-06-01 15:26:59
3021	31	Xã Long Thành	29513	2026-06-01 15:26:59	2026-06-01 15:26:59
3022	31	Xã Long Hữu	29518	2026-06-01 15:26:59	2026-06-01 15:26:59
3023	31	Xã Ngũ Lạc	29530	2026-06-01 15:26:59	2026-06-01 15:26:59
3024	31	Xã Long Vĩnh	29533	2026-06-01 15:26:59	2026-06-01 15:26:59
3025	31	Xã Đông Hải	29536	2026-06-01 15:26:59	2026-06-01 15:26:59
3026	31	Xã An Bình	29584	2026-06-01 15:26:59	2026-06-01 15:26:59
3027	31	Xã Long Hồ	29602	2026-06-01 15:26:59	2026-06-01 15:26:59
3028	31	Xã Phú Quới	29611	2026-06-01 15:26:59	2026-06-01 15:26:59
3029	31	Xã Nhơn Phú	29623	2026-06-01 15:26:59	2026-06-01 15:26:59
3030	31	Xã Bình Phước	29638	2026-06-01 15:26:59	2026-06-01 15:26:59
3031	31	Xã Cái Nhum	29641	2026-06-01 15:26:59	2026-06-01 15:26:59
3032	31	Xã Tân Long Hội	29653	2026-06-01 15:26:59	2026-06-01 15:26:59
3033	31	Xã Trung Thành	29659	2026-06-01 15:26:59	2026-06-01 15:26:59
3034	31	Xã Quới An	29668	2026-06-01 15:26:59	2026-06-01 15:26:59
3035	31	Xã Quới Thiện	29677	2026-06-01 15:26:59	2026-06-01 15:26:59
3036	31	Xã Trung Hiệp	29683	2026-06-01 15:26:59	2026-06-01 15:26:59
3037	31	Xã Trung Ngãi	29698	2026-06-01 15:26:59	2026-06-01 15:26:59
3038	31	Xã Hiếu Phụng	29701	2026-06-01 15:26:59	2026-06-01 15:26:59
3039	31	Xã Hiếu Thành	29713	2026-06-01 15:26:59	2026-06-01 15:26:59
3040	31	Xã Tam Bình	29719	2026-06-01 15:26:59	2026-06-01 15:26:59
3041	31	Xã Cái Ngang	29728	2026-06-01 15:26:59	2026-06-01 15:26:59
3042	31	Xã Hòa Hiệp	29734	2026-06-01 15:26:59	2026-06-01 15:26:59
3043	31	Xã Song Phú	29740	2026-06-01 15:26:59	2026-06-01 15:26:59
3044	31	Xã Ngãi Tứ	29767	2026-06-01 15:26:59	2026-06-01 15:26:59
3045	31	Xã Tân Lược	29785	2026-06-01 15:26:59	2026-06-01 15:26:59
3046	31	Xã Mỹ Thuận	29788	2026-06-01 15:26:59	2026-06-01 15:26:59
3047	31	Xã Tân Quới	29800	2026-06-01 15:26:59	2026-06-01 15:26:59
3048	31	Xã Trà Ôn	29821	2026-06-01 15:26:59	2026-06-01 15:26:59
3049	31	Xã Hòa Bình	29830	2026-06-01 15:26:59	2026-06-01 15:26:59
3050	31	Xã Trà Côn	29836	2026-06-01 15:26:59	2026-06-01 15:26:59
3051	31	Xã Vĩnh Xuân	29845	2026-06-01 15:26:59	2026-06-01 15:26:59
3052	31	Xã Lục Sĩ Thành	29857	2026-06-01 15:26:59	2026-06-01 15:26:59
3053	32	Phường Bình Đức	30292	2026-06-01 15:26:59	2026-06-01 15:26:59
3054	32	Phường Mỹ Thới	30301	2026-06-01 15:26:59	2026-06-01 15:26:59
3055	32	Phường Long Xuyên	30307	2026-06-01 15:26:59	2026-06-01 15:26:59
3056	32	Phường Châu Đốc	30316	2026-06-01 15:26:59	2026-06-01 15:26:59
3057	32	Phường Vĩnh Tế	30325	2026-06-01 15:26:59	2026-06-01 15:26:59
3058	32	Phường Tân Châu	30376	2026-06-01 15:26:59	2026-06-01 15:26:59
3059	32	Phường Long Phú	30377	2026-06-01 15:26:59	2026-06-01 15:26:59
3060	32	Phường Thới Sơn	30502	2026-06-01 15:26:59	2026-06-01 15:26:59
3061	32	Phường Chi Lăng	30505	2026-06-01 15:26:59	2026-06-01 15:26:59
3062	32	Phường Tịnh Biên	30520	2026-06-01 15:26:59	2026-06-01 15:26:59
3063	32	Phường Rạch Giá	30742	2026-06-01 15:26:59	2026-06-01 15:26:59
3064	32	Phường Vĩnh Thông	30760	2026-06-01 15:27:00	2026-06-01 15:27:00
3065	32	Phường Tô Châu	30766	2026-06-01 15:27:00	2026-06-01 15:27:00
3066	32	Phường Hà Tiên	30769	2026-06-01 15:27:00	2026-06-01 15:27:00
3067	32	Xã Mỹ Hòa Hưng	30313	2026-06-01 15:27:00	2026-06-01 15:27:00
3068	32	Xã An Phú	30337	2026-06-01 15:27:00	2026-06-01 15:27:00
3069	32	Xã Khánh Bình	30341	2026-06-01 15:27:00	2026-06-01 15:27:00
3070	32	Xã Nhơn Hội	30346	2026-06-01 15:27:00	2026-06-01 15:27:00
3071	32	Xã Phú Hữu	30352	2026-06-01 15:27:00	2026-06-01 15:27:00
3072	32	Xã Vĩnh Hậu	30367	2026-06-01 15:27:00	2026-06-01 15:27:00
3073	32	Xã Vĩnh Xương	30385	2026-06-01 15:27:00	2026-06-01 15:27:00
3074	32	Xã Tân An	30388	2026-06-01 15:27:00	2026-06-01 15:27:00
3075	32	Xã Châu Phong	30403	2026-06-01 15:27:00	2026-06-01 15:27:00
3076	32	Xã Phú Tân	30406	2026-06-01 15:27:00	2026-06-01 15:27:00
3077	32	Xã Chợ Vàm	30409	2026-06-01 15:27:00	2026-06-01 15:27:00
3078	32	Xã Phú Lâm	30421	2026-06-01 15:27:00	2026-06-01 15:27:00
3079	32	Xã Hòa Lạc	30430	2026-06-01 15:27:00	2026-06-01 15:27:00
3080	32	Xã Phú An	30436	2026-06-01 15:27:00	2026-06-01 15:27:00
3081	32	Xã Bình Thạnh Đông	30445	2026-06-01 15:27:00	2026-06-01 15:27:00
3082	32	Xã Châu Phú	30463	2026-06-01 15:27:00	2026-06-01 15:27:00
3083	32	Xã Mỹ Đức	30469	2026-06-01 15:27:00	2026-06-01 15:27:00
3084	32	Xã Vĩnh Thạnh Trung	30478	2026-06-01 15:27:00	2026-06-01 15:27:00
3085	32	Xã Thạnh Mỹ Tây	30481	2026-06-01 15:27:00	2026-06-01 15:27:00
3086	32	Xã Bình Mỹ	30487	2026-06-01 15:27:00	2026-06-01 15:27:00
3087	32	Xã An Cư	30526	2026-06-01 15:27:00	2026-06-01 15:27:00
3088	32	Xã Núi Cấm	30538	2026-06-01 15:27:00	2026-06-01 15:27:00
3089	32	Xã Tri Tôn	30544	2026-06-01 15:27:00	2026-06-01 15:27:00
3090	32	Xã Ba Chúc	30547	2026-06-01 15:27:00	2026-06-01 15:27:00
3091	32	Xã Vĩnh Gia	30568	2026-06-01 15:27:00	2026-06-01 15:27:00
3092	32	Xã Ô Lâm	30577	2026-06-01 15:27:00	2026-06-01 15:27:00
3093	32	Xã Cô Tô	30580	2026-06-01 15:27:00	2026-06-01 15:27:00
3094	32	Xã An Châu	30589	2026-06-01 15:27:00	2026-06-01 15:27:00
3095	32	Xã Cần Đăng	30595	2026-06-01 15:27:00	2026-06-01 15:27:00
3096	32	Xã Vĩnh An	30604	2026-06-01 15:27:00	2026-06-01 15:27:00
3097	32	Xã Bình Hòa	30607	2026-06-01 15:27:00	2026-06-01 15:27:00
3098	32	Xã Vĩnh Hanh	30619	2026-06-01 15:27:00	2026-06-01 15:27:00
3099	32	Xã Chợ Mới	30628	2026-06-01 15:27:00	2026-06-01 15:27:00
3100	32	Xã Long Điền	30631	2026-06-01 15:27:00	2026-06-01 15:27:00
3101	32	Xã Cù Lao Giêng	30643	2026-06-01 15:27:00	2026-06-01 15:27:00
3102	32	Xã Nhơn Mỹ	30658	2026-06-01 15:27:00	2026-06-01 15:27:00
3103	32	Xã Long Kiến	30664	2026-06-01 15:27:00	2026-06-01 15:27:00
3104	32	Xã Hội An	30673	2026-06-01 15:27:00	2026-06-01 15:27:00
3105	32	Xã Thoại Sơn	30682	2026-06-01 15:27:00	2026-06-01 15:27:00
3106	32	Xã Phú Hòa	30685	2026-06-01 15:27:00	2026-06-01 15:27:00
3107	32	Xã Óc Eo	30688	2026-06-01 15:27:00	2026-06-01 15:27:00
3108	32	Xã Tây Phú	30691	2026-06-01 15:27:00	2026-06-01 15:27:00
3109	32	Xã Vĩnh Trạch	30697	2026-06-01 15:27:00	2026-06-01 15:27:00
3110	32	Xã Định Mỹ	30709	2026-06-01 15:27:00	2026-06-01 15:27:00
3111	32	Xã Tiên Hải	30781	2026-06-01 15:27:00	2026-06-01 15:27:00
3112	32	Xã Kiên Lương	30787	2026-06-01 15:27:00	2026-06-01 15:27:00
3113	32	Xã Hòa Điền	30790	2026-06-01 15:27:00	2026-06-01 15:27:00
3114	32	Xã Vĩnh Điều	30793	2026-06-01 15:27:00	2026-06-01 15:27:00
3115	32	Xã Giang Thành	30796	2026-06-01 15:27:00	2026-06-01 15:27:00
3116	32	Xã Sơn Hải	30811	2026-06-01 15:27:00	2026-06-01 15:27:00
3117	32	Xã Hòn Nghệ	30814	2026-06-01 15:27:00	2026-06-01 15:27:00
3118	32	Xã Hòn Đất	30817	2026-06-01 15:27:00	2026-06-01 15:27:00
3119	32	Xã Bình Sơn	30823	2026-06-01 15:27:00	2026-06-01 15:27:00
3120	32	Xã Bình Giang	30826	2026-06-01 15:27:00	2026-06-01 15:27:00
3121	32	Xã Sơn Kiên	30835	2026-06-01 15:27:00	2026-06-01 15:27:00
3122	32	Xã Mỹ Thuận	30838	2026-06-01 15:27:00	2026-06-01 15:27:00
3123	32	Xã Tân Hiệp	30850	2026-06-01 15:27:00	2026-06-01 15:27:00
3124	32	Xã Tân Hội	30856	2026-06-01 15:27:00	2026-06-01 15:27:00
3125	32	Xã Thạnh Đông	30874	2026-06-01 15:27:00	2026-06-01 15:27:00
3126	32	Xã Châu Thành	30880	2026-06-01 15:27:00	2026-06-01 15:27:00
3127	32	Xã Thạnh Lộc	30886	2026-06-01 15:27:00	2026-06-01 15:27:00
3128	32	Xã Bình An	30898	2026-06-01 15:27:00	2026-06-01 15:27:00
3129	32	Xã Giồng Riềng	30904	2026-06-01 15:27:00	2026-06-01 15:27:00
3130	32	Xã Thạnh Hưng	30910	2026-06-01 15:27:00	2026-06-01 15:27:00
3131	32	Xã Ngọc Chúc	30928	2026-06-01 15:27:00	2026-06-01 15:27:00
3132	32	Xã Hòa Hưng	30934	2026-06-01 15:27:00	2026-06-01 15:27:00
3133	32	Xã Long Thạnh	30943	2026-06-01 15:27:00	2026-06-01 15:27:00
3134	32	Xã Hòa Thuận	30949	2026-06-01 15:27:00	2026-06-01 15:27:00
3135	32	Xã Gò Quao	30952	2026-06-01 15:27:00	2026-06-01 15:27:00
3136	32	Xã Định Hòa	30958	2026-06-01 15:27:00	2026-06-01 15:27:00
3137	32	Xã Vĩnh Hòa Hưng	30970	2026-06-01 15:27:00	2026-06-01 15:27:00
3138	32	Xã Vĩnh Tuy	30982	2026-06-01 15:27:00	2026-06-01 15:27:00
3139	32	Xã An Biên	30985	2026-06-01 15:27:00	2026-06-01 15:27:00
3140	32	Xã Tây Yên	30988	2026-06-01 15:27:00	2026-06-01 15:27:00
3141	32	Xã Đông Thái	31006	2026-06-01 15:27:00	2026-06-01 15:27:00
3142	32	Xã Vĩnh Hòa	31012	2026-06-01 15:27:00	2026-06-01 15:27:00
3143	32	Xã An Minh	31018	2026-06-01 15:27:00	2026-06-01 15:27:00
3144	32	Xã Đông Hòa	31024	2026-06-01 15:27:00	2026-06-01 15:27:00
3145	32	Xã U Minh Thượng	31027	2026-06-01 15:27:00	2026-06-01 15:27:00
3146	32	Xã Tân Thạnh	31031	2026-06-01 15:27:00	2026-06-01 15:27:00
3147	32	Xã Đông Hưng	31036	2026-06-01 15:27:00	2026-06-01 15:27:00
3148	32	Xã Vân Khánh	31042	2026-06-01 15:27:00	2026-06-01 15:27:00
3149	32	Xã Vĩnh Phong	31051	2026-06-01 15:27:00	2026-06-01 15:27:00
3150	32	Xã Vĩnh Bình	31064	2026-06-01 15:27:00	2026-06-01 15:27:00
3151	32	Xã Vĩnh Thuận	31069	2026-06-01 15:27:00	2026-06-01 15:27:00
3152	32	Đặc khu Phú Quốc	31078	2026-06-01 15:27:00	2026-06-01 15:27:00
3153	32	Đặc khu Thổ Châu	31105	2026-06-01 15:27:00	2026-06-01 15:27:00
3154	32	Đặc khu Kiên Hải	31108	2026-06-01 15:27:00	2026-06-01 15:27:00
3155	33	Phường Cái Khế	31120	2026-06-01 15:27:00	2026-06-01 15:27:00
3156	33	Phường Ninh Kiều	31135	2026-06-01 15:27:00	2026-06-01 15:27:00
3157	33	Phường Tân An	31147	2026-06-01 15:27:00	2026-06-01 15:27:00
3158	33	Phường An Bình	31150	2026-06-01 15:27:00	2026-06-01 15:27:00
3159	33	Phường Ô Môn	31153	2026-06-01 15:27:00	2026-06-01 15:27:00
3160	33	Phường Thới Long	31157	2026-06-01 15:27:00	2026-06-01 15:27:00
3161	33	Phường Phước Thới	31162	2026-06-01 15:27:00	2026-06-01 15:27:00
3162	33	Phường Bình Thủy	31168	2026-06-01 15:27:00	2026-06-01 15:27:00
3163	33	Phường Thới An Đông	31174	2026-06-01 15:27:00	2026-06-01 15:27:00
3164	33	Phường Long Tuyền	31183	2026-06-01 15:27:00	2026-06-01 15:27:00
3165	33	Phường Cái Răng	31186	2026-06-01 15:27:00	2026-06-01 15:27:00
3166	33	Phường Hưng Phú	31201	2026-06-01 15:27:00	2026-06-01 15:27:00
3167	33	Phường Thốt Nốt	31207	2026-06-01 15:27:00	2026-06-01 15:27:00
3168	33	Phường Tân Lộc	31213	2026-06-01 15:27:00	2026-06-01 15:27:00
3169	33	Phường Trung Nhứt	31217	2026-06-01 15:27:00	2026-06-01 15:27:00
3170	33	Phường Thuận Hưng	31228	2026-06-01 15:27:00	2026-06-01 15:27:00
3171	33	Phường Vị Thanh	31321	2026-06-01 15:27:00	2026-06-01 15:27:00
3172	33	Phường Vị Tân	31333	2026-06-01 15:27:00	2026-06-01 15:27:00
3173	33	Phường Ngã Bảy	31340	2026-06-01 15:27:00	2026-06-01 15:27:00
3174	33	Phường Đại Thành	31411	2026-06-01 15:27:00	2026-06-01 15:27:00
3175	33	Phường Long Mỹ	31471	2026-06-01 15:27:00	2026-06-01 15:27:00
3176	33	Phường Long Bình	31473	2026-06-01 15:27:00	2026-06-01 15:27:00
3177	33	Phường Long Phú 1	31480	2026-06-01 15:27:00	2026-06-01 15:27:00
3178	33	Phường Sóc Trăng	31507	2026-06-01 15:27:00	2026-06-01 15:27:00
3179	33	Phường Phú Lợi	31510	2026-06-01 15:27:00	2026-06-01 15:27:00
3180	33	Phường Mỹ Xuyên	31684	2026-06-01 15:27:00	2026-06-01 15:27:00
3181	33	Phường Ngã Năm	31732	2026-06-01 15:27:00	2026-06-01 15:27:00
3182	33	Phường Mỹ Quới	31753	2026-06-01 15:27:00	2026-06-01 15:27:00
3183	33	Phường Vĩnh Châu	31783	2026-06-01 15:27:00	2026-06-01 15:27:00
3184	33	Phường Khánh Hòa	31789	2026-06-01 15:27:00	2026-06-01 15:27:00
3185	33	Phường Vĩnh Phước	31804	2026-06-01 15:27:00	2026-06-01 15:27:00
3186	33	Xã Thạnh An	31231	2026-06-01 15:27:00	2026-06-01 15:27:00
3187	33	Xã Vĩnh Thạnh	31232	2026-06-01 15:27:00	2026-06-01 15:27:00
3188	33	Xã Vĩnh Trinh	31237	2026-06-01 15:27:00	2026-06-01 15:27:00
3189	33	Xã Thạnh Quới	31246	2026-06-01 15:27:00	2026-06-01 15:27:00
3190	33	Xã Thạnh Phú	31249	2026-06-01 15:27:00	2026-06-01 15:27:00
3191	33	Xã Trung Hưng	31255	2026-06-01 15:27:00	2026-06-01 15:27:00
3192	33	Xã Thới Lai	31258	2026-06-01 15:27:00	2026-06-01 15:27:00
3193	33	Xã Cờ Đỏ	31261	2026-06-01 15:27:00	2026-06-01 15:27:00
3194	33	Xã Thới Hưng	31264	2026-06-01 15:27:00	2026-06-01 15:27:00
3195	33	Xã Đông Hiệp	31273	2026-06-01 15:27:00	2026-06-01 15:27:00
3196	33	Xã Đông Thuận	31282	2026-06-01 15:27:00	2026-06-01 15:27:00
3197	33	Xã Trường Thành	31288	2026-06-01 15:27:00	2026-06-01 15:27:00
3198	33	Xã Trường Xuân	31294	2026-06-01 15:27:00	2026-06-01 15:27:00
3199	33	Xã Phong Điền	31299	2026-06-01 15:27:00	2026-06-01 15:27:00
3200	33	Xã Trường Long	31309	2026-06-01 15:27:00	2026-06-01 15:27:00
3201	33	Xã Nhơn Ái	31315	2026-06-01 15:27:00	2026-06-01 15:27:00
3202	33	Xã Hỏa Lựu	31338	2026-06-01 15:27:00	2026-06-01 15:27:00
3203	33	Xã Tân Hòa	31342	2026-06-01 15:27:00	2026-06-01 15:27:00
3204	33	Xã Trường Long Tây	31348	2026-06-01 15:27:00	2026-06-01 15:27:00
3205	33	Xã Thạnh Xuân	31360	2026-06-01 15:27:00	2026-06-01 15:27:00
3206	33	Xã Châu Thành	31366	2026-06-01 15:27:00	2026-06-01 15:27:00
3207	33	Xã Đông Phước	31369	2026-06-01 15:27:00	2026-06-01 15:27:00
3208	33	Xã Phú Hữu	31378	2026-06-01 15:27:00	2026-06-01 15:27:00
3209	33	Xã Hòa An	31393	2026-06-01 15:27:00	2026-06-01 15:27:00
3210	33	Xã Hiệp Hưng	31396	2026-06-01 15:27:00	2026-06-01 15:27:00
3211	33	Xã Tân Bình	31399	2026-06-01 15:27:00	2026-06-01 15:27:00
3212	33	Xã Thạnh Hòa	31408	2026-06-01 15:27:00	2026-06-01 15:27:00
3213	33	Xã Phụng Hiệp	31420	2026-06-01 15:27:00	2026-06-01 15:27:00
3214	33	Xã Phương Bình	31426	2026-06-01 15:27:00	2026-06-01 15:27:00
3215	33	Xã Tân Phước Hưng	31432	2026-06-01 15:27:00	2026-06-01 15:27:00
3216	33	Xã Vị Thủy	31441	2026-06-01 15:27:00	2026-06-01 15:27:00
3217	33	Xã Vĩnh Thuận Đông	31453	2026-06-01 15:27:00	2026-06-01 15:27:00
3218	33	Xã Vĩnh Tường	31459	2026-06-01 15:27:00	2026-06-01 15:27:00
3219	33	Xã Vị Thanh 1	31465	2026-06-01 15:27:00	2026-06-01 15:27:00
3220	33	Xã Vĩnh Viễn	31489	2026-06-01 15:27:00	2026-06-01 15:27:00
3221	33	Xã Lương Tâm	31492	2026-06-01 15:27:00	2026-06-01 15:27:00
3222	33	Xã Xà Phiên	31495	2026-06-01 15:27:00	2026-06-01 15:27:00
3223	33	Xã Kế Sách	31528	2026-06-01 15:27:00	2026-06-01 15:27:00
3224	33	Xã An Lạc Thôn	31531	2026-06-01 15:27:00	2026-06-01 15:27:00
3225	33	Xã Phong Nẫm	31537	2026-06-01 15:27:00	2026-06-01 15:27:00
3226	33	Xã Thới An Hội	31540	2026-06-01 15:27:00	2026-06-01 15:27:00
3227	33	Xã Nhơn Mỹ	31552	2026-06-01 15:27:00	2026-06-01 15:27:00
3228	33	Xã Đại Hải	31561	2026-06-01 15:27:00	2026-06-01 15:27:00
3229	33	Xã Mỹ Tú	31567	2026-06-01 15:27:00	2026-06-01 15:27:00
3230	33	Xã Phú Tâm	31569	2026-06-01 15:27:00	2026-06-01 15:27:00
3231	33	Xã Hồ Đắc Kiện	31570	2026-06-01 15:27:00	2026-06-01 15:27:00
3232	33	Xã Long Hưng	31579	2026-06-01 15:27:00	2026-06-01 15:27:00
3233	33	Xã Thuận Hòa	31582	2026-06-01 15:27:00	2026-06-01 15:27:00
3234	33	Xã Mỹ Hương	31591	2026-06-01 15:27:00	2026-06-01 15:27:00
3235	33	Xã An Ninh	31594	2026-06-01 15:27:00	2026-06-01 15:27:00
3236	33	Xã Mỹ Phước	31603	2026-06-01 15:27:00	2026-06-01 15:27:00
3237	33	Xã An Thạnh	31615	2026-06-01 15:27:00	2026-06-01 15:27:00
3238	33	Xã Cù Lao Dung	31633	2026-06-01 15:27:00	2026-06-01 15:27:00
3239	33	Xã Long Phú	31639	2026-06-01 15:27:00	2026-06-01 15:27:00
3240	33	Xã Đại Ngãi	31645	2026-06-01 15:27:00	2026-06-01 15:27:00
3241	33	Xã Trường Khánh	31654	2026-06-01 15:27:00	2026-06-01 15:27:00
3242	33	Xã Tân Thạnh	31666	2026-06-01 15:27:00	2026-06-01 15:27:00
3243	33	Xã Trần Đề	31673	2026-06-01 15:27:00	2026-06-01 15:27:00
3244	33	Xã Liêu Tú	31675	2026-06-01 15:27:00	2026-06-01 15:27:00
3245	33	Xã Lịch Hội Thượng	31679	2026-06-01 15:27:00	2026-06-01 15:27:00
3246	33	Xã Tài Văn	31687	2026-06-01 15:27:00	2026-06-01 15:27:00
3247	33	Xã Thạnh Thới An	31699	2026-06-01 15:27:00	2026-06-01 15:27:00
3248	33	Xã Nhu Gia	31708	2026-06-01 15:27:00	2026-06-01 15:27:00
3249	33	Xã Hòa Tú	31717	2026-06-01 15:27:00	2026-06-01 15:27:00
3250	33	Xã Ngọc Tố	31723	2026-06-01 15:27:00	2026-06-01 15:27:00
3251	33	Xã Gia Hòa	31726	2026-06-01 15:27:00	2026-06-01 15:27:00
3252	33	Xã Tân Long	31741	2026-06-01 15:27:00	2026-06-01 15:27:00
3253	33	Xã Phú Lộc	31756	2026-06-01 15:27:00	2026-06-01 15:27:00
3254	33	Xã Lâm Tân	31759	2026-06-01 15:27:00	2026-06-01 15:27:00
3255	33	Xã Vĩnh Lợi	31777	2026-06-01 15:27:00	2026-06-01 15:27:00
3256	33	Xã Vĩnh Hải	31795	2026-06-01 15:27:00	2026-06-01 15:27:00
3257	33	Xã Lai Hòa	31810	2026-06-01 15:27:00	2026-06-01 15:27:00
3258	34	Phường Bạc Liêu	31825	2026-06-01 15:27:00	2026-06-01 15:27:00
3259	34	Phường Vĩnh Trạch	31834	2026-06-01 15:27:00	2026-06-01 15:27:00
3260	34	Phường Hiệp Thành	31840	2026-06-01 15:27:00	2026-06-01 15:27:00
3261	34	Phường Giá Rai	31942	2026-06-01 15:27:00	2026-06-01 15:27:00
3262	34	Phường Láng Tròn	31951	2026-06-01 15:27:00	2026-06-01 15:27:00
3263	34	Phường An Xuyên	32002	2026-06-01 15:27:00	2026-06-01 15:27:00
3264	34	Phường Lý Văn Lâm	32014	2026-06-01 15:27:00	2026-06-01 15:27:00
3265	34	Phường Tân Thành	32025	2026-06-01 15:27:00	2026-06-01 15:27:00
3266	34	Phường Hòa Thành	32041	2026-06-01 15:27:00	2026-06-01 15:27:00
3267	34	Xã Hồng Dân	31843	2026-06-01 15:27:00	2026-06-01 15:27:00
3268	34	Xã Ninh Quới	31849	2026-06-01 15:27:00	2026-06-01 15:27:00
3269	34	Xã Vĩnh Lộc	31858	2026-06-01 15:27:00	2026-06-01 15:27:00
3270	34	Xã Ninh Thạnh Lợi	31864	2026-06-01 15:27:00	2026-06-01 15:27:00
3271	34	Xã Phước Long	31867	2026-06-01 15:27:00	2026-06-01 15:27:00
3272	34	Xã Vĩnh Phước	31876	2026-06-01 15:27:00	2026-06-01 15:27:00
3273	34	Xã Vĩnh Thanh	31882	2026-06-01 15:27:00	2026-06-01 15:27:00
3274	34	Xã Phong Hiệp	31885	2026-06-01 15:27:00	2026-06-01 15:27:00
3275	34	Xã Hòa Bình	31891	2026-06-01 15:27:00	2026-06-01 15:27:00
3276	34	Xã Châu Thới	31894	2026-06-01 15:27:00	2026-06-01 15:27:00
3277	34	Xã Vĩnh Lợi	31900	2026-06-01 15:27:00	2026-06-01 15:27:00
3278	34	Xã Hưng Hội	31906	2026-06-01 15:27:00	2026-06-01 15:27:00
3279	34	Xã Vĩnh Mỹ	31918	2026-06-01 15:27:00	2026-06-01 15:27:00
3280	34	Xã Vĩnh Hậu	31927	2026-06-01 15:27:00	2026-06-01 15:27:00
3281	34	Xã Phong Thạnh	31957	2026-06-01 15:27:00	2026-06-01 15:27:00
3282	34	Xã Gành Hào	31972	2026-06-01 15:27:00	2026-06-01 15:27:00
3283	34	Xã Đông Hải	31975	2026-06-01 15:27:00	2026-06-01 15:27:00
3284	34	Xã Long Điền	31985	2026-06-01 15:27:00	2026-06-01 15:27:00
3285	34	Xã An Trạch	31988	2026-06-01 15:27:00	2026-06-01 15:27:00
3286	34	Xã Định Thành	31993	2026-06-01 15:27:00	2026-06-01 15:27:00
3287	34	Xã Nguyễn Phích	32044	2026-06-01 15:27:00	2026-06-01 15:27:00
3288	34	Xã U Minh	32047	2026-06-01 15:27:00	2026-06-01 15:27:00
3289	34	Xã Khánh An	32059	2026-06-01 15:27:00	2026-06-01 15:27:00
3290	34	Xã Khánh Lâm	32062	2026-06-01 15:27:00	2026-06-01 15:27:00
3291	34	Xã Thới Bình	32065	2026-06-01 15:27:00	2026-06-01 15:27:00
3292	34	Xã Biển Bạch	32069	2026-06-01 15:27:00	2026-06-01 15:27:00
3293	34	Xã Trí Phải	32071	2026-06-01 15:27:00	2026-06-01 15:27:00
3294	34	Xã Tân Lộc	32083	2026-06-01 15:27:00	2026-06-01 15:27:00
3295	34	Xã Hồ Thị Kỷ	32092	2026-06-01 15:27:00	2026-06-01 15:27:00
3296	34	Xã Trần Văn Thời	32095	2026-06-01 15:27:00	2026-06-01 15:27:00
3297	34	Xã Sông Đốc	32098	2026-06-01 15:27:00	2026-06-01 15:27:00
3298	34	Xã Đá Bạc	32104	2026-06-01 15:27:00	2026-06-01 15:27:00
3299	34	Xã Khánh Bình	32110	2026-06-01 15:27:00	2026-06-01 15:27:00
3300	34	Xã Khánh Hưng	32119	2026-06-01 15:27:00	2026-06-01 15:27:00
3301	34	Xã Cái Nước	32128	2026-06-01 15:27:00	2026-06-01 15:27:00
3302	34	Xã Lương Thế Trân	32134	2026-06-01 15:27:00	2026-06-01 15:27:00
3303	34	Xã Tân Hưng	32137	2026-06-01 15:27:00	2026-06-01 15:27:00
3304	34	Xã Hưng Mỹ	32140	2026-06-01 15:27:00	2026-06-01 15:27:00
3305	34	Xã Đầm Dơi	32152	2026-06-01 15:27:00	2026-06-01 15:27:00
3306	34	Xã Tạ An Khương	32155	2026-06-01 15:27:00	2026-06-01 15:27:00
3307	34	Xã Trần Phán	32161	2026-06-01 15:27:00	2026-06-01 15:27:00
3308	34	Xã Tân Thuận	32167	2026-06-01 15:27:00	2026-06-01 15:27:00
3309	34	Xã Quách Phẩm	32182	2026-06-01 15:27:00	2026-06-01 15:27:00
3310	34	Xã Thanh Tùng	32185	2026-06-01 15:27:00	2026-06-01 15:27:00
3311	34	Xã Tân Tiến	32188	2026-06-01 15:27:00	2026-06-01 15:27:00
3312	34	Xã Năm Căn	32191	2026-06-01 15:27:00	2026-06-01 15:27:00
3313	34	Xã Đất Mới	32201	2026-06-01 15:27:00	2026-06-01 15:27:00
3314	34	Xã Tam Giang	32206	2026-06-01 15:27:00	2026-06-01 15:27:00
3315	34	Xã Cái Đôi Vàm	32212	2026-06-01 15:27:00	2026-06-01 15:27:00
3316	34	Xã Phú Mỹ	32214	2026-06-01 15:27:00	2026-06-01 15:27:00
3317	34	Xã Phú Tân	32218	2026-06-01 15:27:00	2026-06-01 15:27:00
3318	34	Xã Nguyễn Việt Khái	32227	2026-06-01 15:27:00	2026-06-01 15:27:00
3319	34	Xã Tân Ân	32236	2026-06-01 15:27:00	2026-06-01 15:27:00
3320	34	Xã Phan Ngọc Hiển	32244	2026-06-01 15:27:00	2026-06-01 15:27:00
3321	34	Xã Đất Mũi	32248	2026-06-01 15:27:00	2026-06-01 15:27:00
\.


--
-- Data for Name: don_vis; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.don_vis (id, ma_don_vi, ten_don_vi, loai_don_vi, created_at, updated_at) FROM stdin;
1	KCNTT	Khoa Công nghệ thông tin	Đào tạo	2026-03-31 14:57:33	2026-03-31 15:01:53
2	KNN	Khoa Ngoại Ngữ	Đào tạo	2026-05-04 11:07:22	2026-05-04 11:07:22
3	KDL	Khoa Du lịch	Đào tạo	2026-05-04 11:07:22	2026-05-04 11:07:22
4	KKHXHNV	Khoa Khoa học Xã hội và Nhân văn	Đào tạo	2026-05-04 11:07:22	2026-05-04 11:07:22
5	TTSKHSS	Trường Thủy sản và Khoa học sự sống	Đào tạo	2026-05-04 11:07:22	2026-05-04 11:07:22
6	TKTCN	Trường Kỹ thuật và Công nghệ	Đào tạo	2026-05-04 11:07:22	2026-05-04 11:07:22
7	TKTKD	Trường Kinh tế và Kinh doanh	Đào tạo	2026-05-04 11:07:22	2026-05-04 11:07:22
8	TTDTT	Trung tâm Thể dục và Thể thao	Quản lý	2026-05-04 11:07:22	2026-05-04 11:07:22
9	TTGDQPAN	Trung tâm Giáo dục Quốc phòng và An ninh	Quản lý	2026-05-04 11:07:22	2026-05-04 11:07:22
\.


--
-- Data for Name: email_verifications; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.email_verifications (id, user_id, email_snapshot, verified_at, last_verification_sent_at, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.failed_jobs (id, uuid, connection, queue, payload, exception, failed_at) FROM stdin;
\.


--
-- Data for Name: giang_duongs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.giang_duongs (id, ma_giang_duong, ten_giang_duong, mo_ta, created_at, updated_at) FROM stdin;
1	G1	Giảng đường G1	\N	2026-05-16 16:47:19	2026-05-16 16:47:19
2	G2	Giảng đường G2	\N	2026-05-16 16:47:41	2026-05-16 16:47:41
3	G3	Giảng đường G3	\N	2026-05-16 16:48:06	2026-05-16 16:48:06
4	G6	Giảng đường G6	\N	2026-05-17 17:20:25	2026-05-17 17:20:25
5	G7	Giảng đường G7	\N	2026-05-17 17:20:39	2026-05-17 17:20:39
6	G5	Giảng đường G5	\N	2026-05-17 17:21:00	2026-05-17 17:21:00
7	G4	Giảng đường G4	\N	2026-05-17 17:21:14	2026-05-17 17:21:14
8	G8	Giảng đường G8	\N	2026-05-17 17:21:30	2026-05-17 17:21:30
9	NDN	Nhà đa năng	\N	2026-05-17 21:31:39	2026-05-17 21:31:39
10	HT3	Hội trường 3	\N	2026-05-23 17:19:11	2026-05-23 17:19:11
11	TH	Khu thí nghiệm	\N	2026-05-23 17:20:25	2026-05-23 17:20:25
12	A	Tòa nhà khác	\N	2026-05-23 17:20:35	2026-05-23 17:20:35
\.


--
-- Data for Name: grade_input_periods; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.grade_input_periods (id, hoc_ky_id, starts_at, ends_at, status, created_by, created_at, updated_at) FROM stdin;
1	7	2026-05-23 16:49:00	2026-05-23 17:49:00	open	14	2026-05-23 16:49:54	2026-05-23 16:49:54
2	7	2026-05-23 18:07:00	2026-05-24 18:07:00	open	14	2026-05-23 18:07:20	2026-05-23 18:07:20
3	7	2026-05-25 00:07:00	2026-05-26 01:07:00	open	14	2026-05-25 00:07:39	2026-05-25 00:07:39
4	7	2026-05-26 10:58:00	2026-05-27 11:00:00	open	14	2026-05-26 10:58:24	2026-05-26 10:58:24
5	8	2026-05-26 12:46:00	2026-05-26 15:47:00	open	14	2026-05-26 12:47:04	2026-05-26 12:47:04
\.


--
-- Data for Name: grade_weight_configs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.grade_weight_configs (id, lop_hoc_phan_id, giang_vien_id, attendance_weight, midterm_weight, final_weight, created_at, updated_at, grade_mode) FROM stdin;
1	7	17	20.00	30.00	50.00	2026-05-23 16:30:19	2026-05-23 17:03:19	numeric
3	30	47	10.00	30.00	60.00	2026-05-23 19:21:40	2026-05-23 19:21:40	numeric
4	34	47	10.00	30.00	60.00	2026-05-23 19:21:49	2026-05-23 19:21:49	numeric
2	23	17	30.00	30.00	40.00	2026-05-23 16:40:39	2026-05-24 16:31:57	numeric
5	59	\N	0.00	0.00	100.00	2026-05-26 10:21:23	2026-05-26 10:21:23	pass_fail
7	12	6	20.00	30.00	50.00	2026-05-26 10:40:48	2026-05-26 11:40:15	numeric
6	8	6	20.00	30.00	50.00	2026-05-26 10:39:04	2026-05-26 11:53:42	numeric
8	63	\N	0.00	0.00	100.00	2026-05-26 12:37:28	2026-05-26 12:37:28	pass_fail
9	61	6	20.00	30.00	50.00	2026-05-26 12:44:43	2026-05-26 12:45:01	numeric
10	60	6	20.00	30.00	50.00	2026-05-26 12:45:42	2026-05-26 12:45:48	numeric
\.


--
-- Data for Name: he_thong_cau_hinhs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.he_thong_cau_hinhs (key, value, updated_by, created_at, updated_at) FROM stdin;
student_profile_edit_window	{"starts_at":"2026-05-22T06:17","ends_at":"2026-05-22T17:00","enabled":true}	Admin	2026-05-21 15:23:36	2026-05-22 06:16:35
dynamic_permissions_initialized	1	system	2026-05-25 17:46:20	2026-05-25 17:46:20
training_officer_grades_edit_permission_initialized	1	system	2026-05-25 23:51:09	2026-05-25 23:51:09
current_hoc_ky_id	8	Admin	2026-05-10 16:39:59	2026-05-26 12:02:41
current_academic_term_id	8	Admin	2026-05-10 16:39:59	2026-05-26 12:02:41
current_academic_term	{"id":8,"nam_hoc_id":3,"nam_hoc":"2025-2026","hoc_ky":"2"}	Admin	2026-05-10 16:39:59	2026-05-26 12:02:41
training_officer_room_class_permission_initialized	1	system	2026-05-28 16:02:49	2026-05-28 16:02:49
\.


--
-- Data for Name: hoc_kys; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.hoc_kys (id, nam_hoc_id, hoc_ky, created_at, updated_at) FROM stdin;
1	1	1	2026-05-10 16:39:59	2026-05-10 16:39:59
2	1	2	2026-05-10 16:39:59	2026-05-10 16:39:59
3	1	Hè	2026-05-10 16:39:59	2026-05-10 16:39:59
4	2	1	2026-05-10 16:40:24	2026-05-10 16:40:24
5	2	2	2026-05-10 16:40:24	2026-05-10 16:40:24
6	2	Hè	2026-05-10 16:40:24	2026-05-10 16:40:24
7	3	1	2026-05-10 16:40:41	2026-05-10 16:40:41
8	3	2	2026-05-10 16:40:41	2026-05-10 16:40:41
9	3	Hè	2026-05-10 16:40:41	2026-05-10 16:40:41
\.


--
-- Data for Name: hoc_phan_dang_ky_dot_dang_kys; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.hoc_phan_dang_ky_dot_dang_kys (id, hoc_ky_id, starts_at, ends_at, status, created_at, updated_at) FROM stdin;
1	7	2026-05-18 16:00:00	2026-05-18 16:10:00	open	2026-05-18 15:52:30	2026-05-18 15:52:30
2	7	2026-05-18 18:27:00	2026-05-18 19:30:00	open	2026-05-18 18:27:47	2026-05-18 18:27:47
35	7	2026-05-18 20:39:00	2026-05-18 21:37:00	open	2026-05-18 20:37:48	2026-05-18 20:37:48
36	7	2026-05-18 22:02:00	2026-05-19 22:02:00	open	2026-05-18 22:02:27	2026-05-18 22:02:27
37	7	2026-05-21 13:33:00	2026-05-21 16:40:00	open	2026-05-21 13:33:19	2026-05-21 13:33:19
38	7	2026-05-21 16:41:00	2026-05-22 17:41:00	open	2026-05-21 16:41:15	2026-05-21 16:41:15
39	7	2026-05-23 17:14:00	2026-05-24 17:15:00	open	2026-05-23 17:15:07	2026-05-23 17:15:07
40	7	2026-05-26 11:59:00	2026-05-26 13:59:00	open	2026-05-26 11:59:37	2026-05-26 11:59:37
41	8	2026-05-26 12:06:00	2026-05-26 14:06:00	open	2026-05-26 12:06:25	2026-05-26 12:06:25
42	8	2026-05-29 16:02:00	2026-05-29 18:02:00	open	2026-05-29 16:02:19	2026-05-29 16:02:19
\.


--
-- Data for Name: hoc_phan_song_hanhs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.hoc_phan_song_hanhs (id, hoc_phan_id, hoc_phan_song_hanh_id, ghi_chu, created_at, updated_at) FROM stdin;
1	17	16	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
\.


--
-- Data for Name: hoc_phan_tien_quyets; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.hoc_phan_tien_quyets (id, hoc_phan_id, hoc_phan_tien_quyet_id, loai, ghi_chu, created_at, updated_at) FROM stdin;
1	2	1	bat_buoc	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
2	3	1	bat_buoc	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
3	3	2	bat_buoc	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
4	4	2	bat_buoc	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
5	4	3	bat_buoc	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
6	5	4	bat_buoc	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
7	5	3	bat_buoc	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
8	5	2	bat_buoc	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
9	13	12	bat_buoc	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
10	14	12	bat_buoc	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
11	14	13	bat_buoc	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
12	19	18	bat_buoc	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
\.


--
-- Data for Name: hoc_phans; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.hoc_phans (id, don_vi_id, ma_hoc_phan, ten_hoc_phan, so_tin_chi, loai_hoc_phan, mo_ta, trang_thai, created_at, updated_at, so_tiet_ly_thuyet, so_tiet_thuc_hanh) FROM stdin;
18	2	FLS314	Ngoại ngữ 1 (B1.1)	4	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	60	\N
9	4	SSH381	Thưởng thức mỹ thuật	2	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	\N
13	6	MAT328	Toán 2	2	co_so	\N	t	2026-06-01 15:26:45	2026-06-01 15:26:47	30	\N
31	1	SOT301	Nhập môn ngành Công nghệ thông tin	1	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	15	\N
24	8	85065	Giáo dục thể chất (Chạy)	1	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	4	22
33	1	SOT320	Kỹ thuật lập trình (2LT + 1LT)	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
26	8	85098	Giáo dục thể chất (Bóng chuyền)	1	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	4	22
40	1	SOT347	Thiết kế Web	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
28	8	85108	Giáo dục thể chất (Taekwondo)	1	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	4	22
36	1	NEC329	Mạng máy tính	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
35	1	INS330	Cơ sở dữ liệu	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
37	1	INT6203	Đồ án cơ sở ngành	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	4	86
44	1	SOT341	Xử lý ảnh	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
32	1	SOT315	Nhập môn lập trình	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
41	1	SOT375	Tiếng Anh chuyên ngành (CN thông tin)	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	45	\N
34	1	INS326	Cấu trúc dữ liệu và giải thuật	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
7	4	SSH378	Tư duy phản biện	3	khac	\N	t	2026-06-01 15:26:48	2026-06-01 15:26:48	45	\N
53	1	SOT349	Công nghệ phần mềm	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
12	6	MAT327	Toán 1	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
42	1	SOT331	Lập trình hướng đối tượng	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
15	1	SOT381	Tin học đại cương A (LT+TH)	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	30
39	1	INS325	Hệ điều hành	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	45	\N
49	1	INS360	Phân tích thiết kế hệ thống thông tin	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	45	\N
4	4	POL333	Tư tưởng Hồ Chí Minh	2	khac	\N	t	2026-06-01 15:26:48	2026-06-01 15:26:48	30	\N
51	1	SOT355	Phát triển ứng dụng Web	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
46	1	NEC331	Lập trình Java	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
55	1	SOT357	Kiểm thử phần mềm	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	30
43	1	SOT336	Kỹ thuật đồ họa	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
62	1	INT6205	Linux server và quản trị mạng	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
45	1	SOT345	Lập trình thiết bị nhúng	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
64	1	NEC327	Nguyên lý máy học	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
48	1	SOT379	Lập trình thiết bị di động	4	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	45	30
2	4	POL309	Kinh tế chính trị Mác - Lênin	2	khac	\N	t	2026-06-01 15:26:48	2026-06-01 15:26:48	30	\N
50	1	INT6900	Thực tập ngành nghề	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	\N	90
5	4	POL310	Lịch sử Đảng Cộng sản Việt Nam	2	khac	\N	t	2026-06-01 15:26:48	2026-06-01 15:26:48	30	\N
58	1	INS362	Khai phá dữ liệu	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	30
8	4	SSH379	Ngôn ngữ học thuật	2	khac	\N	t	2026-06-01 15:26:48	2026-06-01 15:26:48	30	\N
61	1	INS361	Cơ sở dữ liệu phân tán	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
57	1	SOT344	Trí tuệ nhân tạo	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
63	1	INT6206	Lý thuyết đồ thị trong Hệ thống mạng	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	45	\N
52	1	SOT332	Toán rời rạc	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
65	1	NEC350	Thiết kế và cài đặt mạng	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
54	1	SOT380	Kiến trúc và thiết kế phần mềm	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
3	4	POL308	Chủ nghĩa xã hội khoa học	2	khac	\N	t	2026-06-01 15:26:48	2026-06-01 15:26:48	30	\N
56	1	NEC326	An toàn và bảo mật thông tin	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	45	\N
6	4	SSH313	Pháp luật đại cương	2	khac	\N	t	2026-06-01 15:26:48	2026-06-01 15:26:48	30	\N
59	1	INS305	Hệ hỗ trợ quyết định	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	30
17	6	PHY311	T.Hành Vật lý đại cương 1	1	co_so	\N	t	2026-06-01 15:26:45	2026-06-01 15:26:47	\N	30
21	9	QPAD02	Giáo dục Quốc phòng - An ninh 2 (Công tác quốc phòng và an ninh)	2	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	\N
14	6	MAT322	Xác suất - Thống kê	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
23	9	QPAD044	Giáo dục Quốc phòng - An ninh 4 (Kỹ thuật chiến đấu bộ binh và chiến thuật)	2	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	\N	60
25	8	85097	Giáo dục thể chất (Bóng đá)	1	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	4	22
11	7	MKT372	Nhập môn Marketing	2	khac	\N	t	2026-06-01 15:26:45	2026-06-01 15:26:47	30	\N
27	8	85105	Giáo dục thể chất (Cầu lông)	1	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	4	22
16	6	PHY310	Vật lý đại cương 1	3	co_so	\N	t	2026-06-01 15:26:45	2026-06-01 15:26:47	45	\N
29	8	85066	Giáo dục thể chất (Bơi lội)	1	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	4	22
19	2	FLS315	Ngoại ngữ 2 (B1.2)	4	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	60	\N
30	8	851111	Giáo dục thể chất (Aerobic)	1	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	4	22
22	9	QPAD033	Giáo dục Quốc phòng - An ninh 3 (Quân sự chung)	1	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	14	16
20	9	QPAD011	Giáo dục Quốc phòng - An ninh 1 (Đường lối quốc phòng của Đảng Cộng sản Việt Nam)	3	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
94	2	FLS312	Tiếng Anh A2.1	4	khac	Học phần tiếng Anh bổ sung áp dụng cho mọi ngành.	t	2026-05-11 14:00:35	2026-05-11 14:00:35	\N	\N
95	2	FLS313	Tiếng Anh A2.2	4	khac	Học phần tiếng Anh bổ sung áp dụng cho mọi ngành.	t	2026-05-11 14:00:35	2026-05-11 14:00:35	\N	\N
78	1	INT6210	Quản lý rủi ro	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	30	30
72	1	INT6207	IoT và Ứng dụng	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:47	30	30
96	4	SSH383	Khởi nghiệp và đổi mới sáng tạo	2	khac	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	\N
74	1	INT6208	Phát triển phần mềm hướng đối tượng	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
86	1	INT6901	Đồ án tốt nghiệp (Công nghệ Thông tin)	10	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	\N	300
76	1	TRE312	Thương mại điện tử (CNTT)	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	30	30
99	1	INS324	Lập trình CSDL (Access/Excel/VBA)	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	30
91	1	CCN6201	Đánh giá hiệu năng mạng	2	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	15	30
70	1	INS365	Hệ thống thông tin địa lý (GIS)	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:47	30	30
69	1	INS335	Thống kê máy tính	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:47	30	30
113	1	SOT306	Thiết kế lập trình Web 2	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	30
80	1	NEC311	Lập trình Python	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	30	30
89	1	INT6217	Học máy	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	30	30
114	7	BUA3014	Hệ thống hoạch định nguồn lực doanh nghiệp	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
100	7	BUA329	Hệ thống thông tin quản lý	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
115	7	TRE344	Thương mại điện tử	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
101	1	INS344	Phân tích thiết kế hệ thống thông tin (HTTTQL)	4	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	60	\N
79	1	INT6211	Ứng dụng cơ sở dữ liệu	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	30	30
117	1	MIS6900	Thực tập doanh nghiệp	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	4	86
81	1	INT6212	Xử lý tín hiệu số	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	30	30
83	1	INT6214	Mạng thế hệ mới	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	30	30
90	1	INT6218	Quản lý dự án hệ thống thông tin	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	30	30
1	4	POL307	Triết học Mác - Lênin	3	khac	\N	t	2026-06-01 15:26:48	2026-06-01 15:26:48	45	\N
82	1	INT6213	Chuyên đề Truyền thông và Mạng máy tính	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	30	30
93	2	FLS310	Tiếng Anh A1	4	khac	Học phần tiếng Anh bổ sung áp dụng cho mọi ngành.	t	2026-05-11 14:00:35	2026-05-11 14:00:35	\N	\N
97	1	INS301	Nhập môn ngành Hệ thống thông tin quản lý	1	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	15	\N
73	1	SOT366	Phát triển phần mềm mã nguồn mở	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
84	1	INT6215	Kỹ thuật phát hiện và tấn công mạng	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	30	30
98	7	ECS375	Thống kê ứng dụng trong kinh tế và kinh doanh	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
92	1	NEC360	Điện toán đám mây	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	30	30
88	1	INT6216	Xử lý dữ liệu lớn	2	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	15	30
75	1	INT6209	Các chủ đề nâng cao trong công nghệ phần mềm	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:48	30	30
116	7	ECS332	Kinh tế lượng	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
102	1	NEC335	Mạng máy tính và bảo mật	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	30
103	7	ECS329	Kinh tế vi mô	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
104	7	ECS330	Kinh tế vĩ mô	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
105	7	ACC325	Nguyên lý kế toán	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
106	1	SOT305	Quản lý dự án Công nghệ thông tin	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
107	7	ECS335	Marketing căn bản	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
108	7	BUA325	Quản trị học	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
109	1	INS302	Thiết kế và lập trình Web 1	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	30
110	7	BUA336	Luật kinh doanh	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
111	7	BUA3024	Tiếng Anh kinh doanh	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
112	7	ACC352	Kế toán tài chính	3	co_so	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
47	1	INS339	Hệ quản trị cơ sở dữ liệu	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	30
66	1	NEC324	Mạng không dây và di động	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
68	1	INT6201	Học sâu ứng dụng	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
71	1	SOT352	Quản lý dự án phần mềm	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	45	\N
85	1	INT6202	Dữ liệu đa phương tiện	3	chuyen_nganh	\N	t	2026-06-01 15:26:47	2026-06-01 15:26:48	30	30
10	7	BUA319	Nhập môn Quản trị học	2	khac	\N	t	2026-06-01 15:26:45	2026-06-01 15:26:47	30	\N
38	1	NEC321	Kiến trúc máy tính	3	co_so	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	45	\N
60	1	INT6204	Hệ thống hoạch định nguồn lực doanh nghiệp	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
67	1	NEC355	An toàn mạng	3	chuyen_nganh	\N	t	2026-06-01 15:26:46	2026-06-01 15:26:47	30	30
77	1	INS304	Phân tích số liệu và Kinh doanh thông minh	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	30
118	1	INS303	Thiết kế giao diện	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	30
119	7	FIB343	Tài chính doanh nghiệp	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
120	7	TRE365	Quản trị chuỗi cung ứng	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	45	\N
121	1	MIS6201	Machine Learning/Data Science in Business/Big Data và Ứng dụng	3	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	30	30
122	1	MIS6202	Lập trình kế toán máy (Kế toán máy bằng Access)	2	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	15	30
87	1	INT6902	Chuyên đề tốt nghiệp	5	chuyen_nganh	\N	t	2026-06-01 15:26:49	2026-06-01 15:26:49	\N	150
\.


--
-- Data for Name: job_batches; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.job_batches (id, name, total_jobs, pending_jobs, failed_jobs, failed_job_ids, options, cancelled_at, created_at, finished_at) FROM stdin;
\.


--
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.jobs (id, queue, payload, attempts, reserved_at, available_at, created_at) FROM stdin;
\.


--
-- Data for Name: ke_hoach_hoc_tap_chi_tiets; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ke_hoach_hoc_tap_chi_tiets (id, ke_hoach_hoc_tap_id, hoc_phan_id, so_tin_chi, created_at, updated_at, hoc_ky_id) FROM stdin;
153	17	12	3	2026-05-23 17:57:16	2026-05-23 17:57:16	7
154	17	18	4	2026-05-23 17:57:16	2026-05-23 17:57:16	7
155	17	19	4	2026-05-23 17:57:16	2026-05-23 17:57:16	7
156	17	33	3	2026-05-23 17:57:16	2026-05-23 17:57:16	7
157	17	34	3	2026-05-23 17:57:16	2026-05-23 17:57:16	7
158	17	36	3	2026-05-23 17:57:16	2026-05-23 17:57:16	7
159	17	49	3	2026-05-23 17:57:16	2026-05-23 17:57:16	7
160	17	51	3	2026-05-23 17:57:16	2026-05-23 17:57:16	7
50	6	49	3	2026-05-21 16:43:30	2026-05-21 16:43:30	7
51	6	3	2	2026-05-21 16:43:30	2026-05-21 16:43:30	7
52	6	19	4	2026-05-21 16:43:30	2026-05-21 16:43:30	7
53	6	36	3	2026-05-21 16:43:30	2026-05-21 16:43:30	7
54	6	51	3	2026-05-21 16:43:30	2026-05-21 16:43:30	7
55	6	52	3	2026-05-21 16:43:30	2026-05-21 16:43:30	7
56	7	12	3	2026-05-23 17:29:21	2026-05-23 17:29:21	7
57	7	4	2	2026-05-23 17:29:21	2026-05-23 17:29:21	7
58	7	18	4	2026-05-23 17:29:21	2026-05-23 17:29:21	7
59	7	33	3	2026-05-23 17:29:21	2026-05-23 17:29:21	7
60	7	35	3	2026-05-23 17:29:21	2026-05-23 17:29:21	7
61	7	34	3	2026-05-23 17:29:21	2026-05-23 17:29:21	7
62	7	49	3	2026-05-23 17:29:21	2026-05-23 17:29:21	7
63	7	3	2	2026-05-23 17:29:21	2026-05-23 17:29:21	7
64	7	70	3	2026-05-23 17:29:21	2026-05-23 17:29:21	7
65	8	12	3	2026-05-23 17:38:39	2026-05-23 17:38:39	7
66	8	4	2	2026-05-23 17:38:39	2026-05-23 17:38:39	7
67	8	19	4	2026-05-23 17:38:39	2026-05-23 17:38:39	7
68	8	33	3	2026-05-23 17:38:39	2026-05-23 17:38:39	7
69	8	35	3	2026-05-23 17:38:39	2026-05-23 17:38:39	7
70	8	34	3	2026-05-23 17:38:39	2026-05-23 17:38:39	7
71	8	49	3	2026-05-23 17:38:39	2026-05-23 17:38:39	7
72	8	52	3	2026-05-23 17:38:39	2026-05-23 17:38:39	7
73	8	73	3	2026-05-23 17:38:39	2026-05-23 17:38:39	7
82	10	12	3	2026-05-23 17:40:48	2026-05-23 17:40:48	7
83	10	18	4	2026-05-23 17:40:48	2026-05-23 17:40:48	7
84	10	33	3	2026-05-23 17:40:48	2026-05-23 17:40:48	7
85	10	49	3	2026-05-23 17:40:48	2026-05-23 17:40:48	7
86	10	51	3	2026-05-23 17:40:48	2026-05-23 17:40:48	7
87	10	41	3	2026-05-23 17:40:48	2026-05-23 17:40:48	7
88	10	3	2	2026-05-23 17:40:48	2026-05-23 17:40:48	7
89	10	74	3	2026-05-23 17:40:48	2026-05-23 17:40:48	7
90	10	69	3	2026-05-23 17:40:48	2026-05-23 17:40:48	7
91	10	70	3	2026-05-23 17:40:48	2026-05-23 17:40:48	7
92	11	36	3	2026-05-23 17:41:50	2026-05-23 17:41:50	7
93	11	49	3	2026-05-23 17:41:50	2026-05-23 17:41:50	7
94	11	51	3	2026-05-23 17:41:50	2026-05-23 17:41:50	7
95	11	52	3	2026-05-23 17:41:50	2026-05-23 17:41:50	7
96	11	74	3	2026-05-23 17:41:50	2026-05-23 17:41:50	7
97	11	80	3	2026-05-23 17:41:50	2026-05-23 17:41:50	7
98	11	69	3	2026-05-23 17:41:50	2026-05-23 17:41:50	7
99	12	12	3	2026-05-23 17:43:03	2026-05-23 17:43:03	7
100	12	4	2	2026-05-23 17:43:03	2026-05-23 17:43:03	7
101	12	18	4	2026-05-23 17:43:03	2026-05-23 17:43:03	7
102	12	19	4	2026-05-23 17:43:03	2026-05-23 17:43:03	7
103	12	37	3	2026-05-23 17:43:03	2026-05-23 17:43:03	7
104	12	36	3	2026-05-23 17:43:03	2026-05-23 17:43:03	7
105	12	49	3	2026-05-23 17:43:03	2026-05-23 17:43:03	7
106	12	51	3	2026-05-23 17:43:03	2026-05-23 17:43:03	7
107	12	41	3	2026-05-23 17:43:03	2026-05-23 17:43:03	7
108	12	74	3	2026-05-23 17:43:03	2026-05-23 17:43:03	7
109	12	69	3	2026-05-23 17:43:03	2026-05-23 17:43:03	7
115	13	19	4	2026-05-23 17:44:16	2026-05-23 17:44:16	7
116	13	36	3	2026-05-23 17:44:16	2026-05-23 17:44:16	7
117	13	49	3	2026-05-23 17:44:16	2026-05-23 17:44:16	7
118	13	51	3	2026-05-23 17:44:16	2026-05-23 17:44:16	7
119	13	74	3	2026-05-23 17:44:16	2026-05-23 17:44:16	7
120	13	73	3	2026-05-23 17:44:16	2026-05-23 17:44:16	7
121	14	4	2	2026-05-23 17:44:56	2026-05-23 17:44:56	7
122	14	19	4	2026-05-23 17:44:56	2026-05-23 17:44:56	7
123	14	36	3	2026-05-23 17:44:56	2026-05-23 17:44:56	7
124	14	49	3	2026-05-23 17:44:56	2026-05-23 17:44:56	7
125	14	51	3	2026-05-23 17:44:56	2026-05-23 17:44:56	7
126	14	74	3	2026-05-23 17:44:56	2026-05-23 17:44:56	7
127	14	69	3	2026-05-23 17:44:56	2026-05-23 17:44:56	7
128	14	70	3	2026-05-23 17:44:56	2026-05-23 17:44:56	7
136	16	4	2	2026-05-23 17:46:30	2026-05-23 17:46:30	7
137	16	37	3	2026-05-23 17:46:30	2026-05-23 17:46:30	7
138	16	36	3	2026-05-23 17:46:30	2026-05-23 17:46:30	7
139	16	49	3	2026-05-23 17:46:30	2026-05-23 17:46:30	7
140	16	51	3	2026-05-23 17:46:30	2026-05-23 17:46:30	7
141	16	74	3	2026-05-23 17:46:30	2026-05-23 17:46:30	7
142	16	69	3	2026-05-23 17:46:30	2026-05-23 17:46:30	7
143	16	70	3	2026-05-23 17:46:30	2026-05-23 17:46:30	7
144	9	4	2	2026-05-23 17:56:02	2026-05-23 17:56:02	7
145	9	18	4	2026-05-23 17:56:02	2026-05-23 17:56:02	7
146	9	33	3	2026-05-23 17:56:02	2026-05-23 17:56:02	7
147	9	37	3	2026-05-23 17:56:02	2026-05-23 17:56:02	7
148	9	36	3	2026-05-23 17:56:02	2026-05-23 17:56:02	7
149	9	49	3	2026-05-23 17:56:02	2026-05-23 17:56:02	7
150	9	51	3	2026-05-23 17:56:02	2026-05-23 17:56:02	7
151	9	3	2	2026-05-23 17:56:02	2026-05-23 17:56:02	7
152	9	70	3	2026-05-23 17:56:02	2026-05-23 17:56:02	7
161	18	4	2	2026-05-23 18:01:20	2026-05-23 18:01:20	7
162	18	36	3	2026-05-23 18:01:20	2026-05-23 18:01:20	7
163	18	49	3	2026-05-23 18:01:20	2026-05-23 18:01:20	7
164	18	51	3	2026-05-23 18:01:20	2026-05-23 18:01:20	7
165	18	74	3	2026-05-23 18:01:20	2026-05-23 18:01:20	7
166	18	69	3	2026-05-23 18:01:20	2026-05-23 18:01:20	7
167	18	70	3	2026-05-23 18:01:20	2026-05-23 18:01:20	7
168	19	12	3	2026-05-23 18:02:30	2026-05-23 18:02:30	7
169	19	4	2	2026-05-23 18:02:30	2026-05-23 18:02:30	7
170	19	19	4	2026-05-23 18:02:30	2026-05-23 18:02:30	7
171	19	33	3	2026-05-23 18:02:30	2026-05-23 18:02:30	7
172	19	37	3	2026-05-23 18:02:30	2026-05-23 18:02:30	7
173	19	34	3	2026-05-23 18:02:30	2026-05-23 18:02:30	7
174	19	36	3	2026-05-23 18:02:30	2026-05-23 18:02:30	7
175	19	49	3	2026-05-23 18:02:30	2026-05-23 18:02:30	7
176	19	51	3	2026-05-23 18:02:30	2026-05-23 18:02:30	7
177	19	41	3	2026-05-23 18:02:30	2026-05-23 18:02:30	7
178	19	62	3	2026-05-23 18:02:30	2026-05-23 18:02:30	7
179	19	69	3	2026-05-23 18:02:30	2026-05-23 18:02:30	7
180	19	70	3	2026-05-23 18:02:30	2026-05-23 18:02:30	7
181	15	4	2	2026-05-24 16:26:02	2026-05-24 16:26:02	7
182	15	19	4	2026-05-24 16:26:02	2026-05-24 16:26:02	7
183	15	36	3	2026-05-24 16:26:02	2026-05-24 16:26:02	7
184	15	49	3	2026-05-24 16:26:02	2026-05-24 16:26:02	7
185	15	51	3	2026-05-24 16:26:02	2026-05-24 16:26:02	7
186	15	52	3	2026-05-24 16:26:02	2026-05-24 16:26:02	7
187	15	3	2	2026-05-24 16:26:02	2026-05-24 16:26:02	7
188	15	69	3	2026-05-24 16:26:02	2026-05-24 16:26:02	7
189	20	29	1	2026-05-25 16:46:06	2026-05-25 16:46:06	7
190	20	19	4	2026-05-25 16:46:06	2026-05-25 16:46:06	7
191	20	36	3	2026-05-25 16:46:06	2026-05-25 16:46:06	7
192	20	49	3	2026-05-25 16:46:06	2026-05-25 16:46:06	7
193	20	51	3	2026-05-25 16:46:06	2026-05-25 16:46:06	7
194	20	52	3	2026-05-25 16:46:06	2026-05-25 16:46:06	7
195	20	3	2	2026-05-25 16:46:06	2026-05-25 16:46:06	7
196	20	4	2	2026-05-25 16:46:06	2026-05-25 16:46:06	7
197	20	69	3	2026-05-25 16:46:06	2026-05-25 16:46:06	7
198	21	34	3	2026-05-26 12:42:35	2026-05-26 12:42:35	8
199	21	53	3	2026-05-26 12:42:35	2026-05-26 12:42:35	8
200	21	32	3	2026-05-26 12:42:35	2026-05-26 12:42:35	8
201	21	42	3	2026-05-26 12:42:35	2026-05-26 12:42:35	8
202	21	36	3	2026-05-26 12:42:35	2026-05-26 12:42:35	7
203	21	49	3	2026-05-26 12:42:35	2026-05-26 12:42:35	7
204	21	51	3	2026-05-26 12:42:35	2026-05-26 12:42:35	7
205	21	48	4	2026-05-26 12:42:35	2026-05-26 12:42:35	8
206	21	54	3	2026-05-26 12:42:35	2026-05-26 12:42:35	8
207	21	52	3	2026-05-26 12:42:35	2026-05-26 12:42:35	8
208	21	19	4	2026-05-26 12:42:35	2026-05-26 12:42:35	8
209	21	74	3	2026-05-26 12:42:35	2026-05-26 12:42:35	7
210	21	71	3	2026-05-26 12:42:35	2026-05-26 12:42:35	8
211	21	73	3	2026-05-26 12:42:35	2026-05-26 12:42:35	7
\.


--
-- Data for Name: ke_hoach_hoc_tap_dot_dang_kys; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ke_hoach_hoc_tap_dot_dang_kys (id, current_hoc_ky_id, target_hoc_ky_id, starts_at, ends_at, status, ghi_chu, created_by, created_at, updated_at) FROM stdin;
1	4	5	2026-05-11 15:20:00	2026-05-11 16:20:00	open	\N	Admin	2026-05-11 15:19:39	2026-05-11 15:19:39
2	4	5	2026-05-12 09:50:00	2026-05-12 10:47:00	open	\N	Admin	2026-05-12 09:47:48	2026-05-12 09:47:48
3	4	5	2026-05-12 14:40:00	2026-05-12 23:37:00	open	\N	Admin	2026-05-12 14:37:11	2026-05-12 14:37:11
4	4	7	2026-05-13 17:20:00	2026-05-13 17:30:00	open	\N	Admin	2026-05-13 17:18:57	2026-05-13 17:18:57
5	6	7	2026-05-18 15:45:00	2026-05-18 16:00:00	open	\N	Admin	2026-05-18 15:44:34	2026-05-18 15:44:34
6	6	7	2026-05-21 16:41:00	2026-05-22 16:41:00	open	\N	Admin	2026-05-21 16:42:00	2026-05-21 16:42:00
7	7	7	2026-05-23 17:13:00	2026-05-24 17:13:00	open	\N	Admin	2026-05-23 17:14:00	2026-05-23 17:14:00
8	7	7	2026-05-25 16:20:00	2026-05-26 16:20:00	open	\N	Admin	2026-05-25 16:20:55	2026-05-25 16:20:55
9	8	8	2026-05-26 12:05:00	2026-05-27 15:05:00	open	\N	Admin	2026-05-26 12:05:54	2026-05-26 12:05:54
\.


--
-- Data for Name: ke_hoach_hoc_taps; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ke_hoach_hoc_taps (id, sinh_vien_id, dot_dang_ky_id, hoc_ky_id, tong_tin_chi, status, submitted_at, created_at, updated_at) FROM stdin;
6	41	6	7	18	submitted	2026-05-21 16:43:30	2026-05-21 16:43:30	2026-05-21 16:43:30
7	46	7	7	26	submitted	2026-05-23 17:29:21	2026-05-23 17:29:21	2026-05-23 17:29:21
8	47	7	7	27	submitted	2026-05-23 17:38:39	2026-05-23 17:38:39	2026-05-23 17:38:39
10	51	7	7	30	submitted	2026-05-23 17:40:48	2026-05-23 17:40:48	2026-05-23 17:40:48
11	52	7	7	21	submitted	2026-05-23 17:41:50	2026-05-23 17:41:50	2026-05-23 17:41:50
12	53	7	7	34	submitted	2026-05-23 17:43:03	2026-05-23 17:43:03	2026-05-23 17:43:03
13	42	7	7	19	submitted	2026-05-23 17:44:16	2026-05-23 17:44:06	2026-05-23 17:44:16
14	43	7	7	24	submitted	2026-05-23 17:44:56	2026-05-23 17:44:56	2026-05-23 17:44:56
16	44	7	7	23	submitted	2026-05-23 17:46:30	2026-05-23 17:46:30	2026-05-23 17:46:30
9	48	7	7	26	submitted	2026-05-23 17:56:02	2026-05-23 17:39:37	2026-05-23 17:56:02
17	50	7	7	26	submitted	2026-05-23 17:57:16	2026-05-23 17:57:16	2026-05-23 17:57:16
18	54	7	7	20	submitted	2026-05-23 18:01:20	2026-05-23 18:01:20	2026-05-23 18:01:20
19	55	7	7	39	submitted	2026-05-23 18:02:30	2026-05-23 18:02:30	2026-05-23 18:02:30
15	41	7	7	23	submitted	2026-05-24 16:26:02	2026-05-23 17:45:25	2026-05-24 16:26:02
20	41	8	7	24	submitted	2026-05-25 16:46:06	2026-05-25 16:46:06	2026-05-25 16:46:06
21	42	9	8	44	submitted	2026-05-26 12:42:35	2026-05-26 12:42:35	2026-05-26 12:42:35
\.


--
-- Data for Name: ket_qua_hoc_taps; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ket_qua_hoc_taps (id, sinh_vien_id, hoc_phan_id, lan_hoc, diem_he_10, diem_chu, so_tin_chi_dat, trang_thai, ngay_cap_nhat_ket_qua, ghi_chu, created_at, updated_at, hoc_ky_id) FROM stdin;
\.


--
-- Data for Name: khoa_tuyen_sinhs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.khoa_tuyen_sinhs (id, ma_khoa, nam_bat_dau, nam_ket_thuc, mo_ta, created_at, updated_at) FROM stdin;
1	K65	2023	2027	Khóa tuyển sinh 65	2026-06-01 15:26:48	2026-06-01 15:26:48
\.


--
-- Data for Name: lop_hoc_phan_dang_kys; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.lop_hoc_phan_dang_kys (id, hoc_ky_id, lop_hoc_phan_id, si_so_toi_da, status, created_at, updated_at) FROM stdin;
13	7	18	80	open	2026-05-18 18:26:55	2026-05-18 18:26:55
42	7	19	80	open	2026-05-19 08:53:23	2026-05-19 08:53:23
43	7	20	80	open	2026-05-19 08:53:23	2026-05-19 08:53:23
44	7	5	70	open	2026-05-19 10:36:09	2026-05-19 10:36:09
102	8	65	70	open	2026-05-28 11:53:09	2026-05-28 11:53:09
45	7	6	70	open	2026-05-19 10:36:58	2026-05-19 10:37:15
47	7	9	50	open	2026-05-19 10:38:56	2026-05-19 10:38:56
48	7	13	70	open	2026-05-19 10:39:46	2026-05-19 10:39:46
49	7	14	70	open	2026-05-19 10:40:27	2026-05-19 10:40:27
50	7	16	70	open	2026-05-19 10:40:57	2026-05-19 10:40:57
51	7	22	50	open	2026-05-19 10:57:37	2026-05-19 10:57:37
52	7	23	40	open	2026-05-19 15:13:31	2026-05-19 15:13:31
53	7	24	60	open	2026-05-19 15:17:52	2026-05-19 15:17:52
55	7	26	40	open	2026-05-19 15:20:39	2026-05-19 15:20:39
56	7	27	40	open	2026-05-19 15:24:27	2026-05-19 15:24:27
59	7	12	40	open	2026-05-19 15:53:18	2026-05-19 15:53:18
60	7	11	60	open	2026-05-19 15:53:18	2026-05-19 15:53:18
61	7	8	40	open	2026-05-19 15:53:19	2026-05-19 15:53:19
62	7	21	80	open	2026-05-19 15:53:19	2026-05-19 15:53:19
54	7	25	40	closed	2026-05-19 15:19:10	2026-05-19 15:56:50
63	7	30	80	open	2026-05-19 17:09:18	2026-05-19 17:09:18
65	7	32	60	open	2026-05-19 18:10:55	2026-05-19 18:10:55
66	7	33	50	open	2026-05-19 18:12:52	2026-05-19 18:12:52
67	7	34	40	open	2026-05-19 18:13:46	2026-05-19 18:13:46
68	7	35	40	open	2026-05-19 18:15:16	2026-05-19 18:15:16
69	7	10	40	open	2026-05-21 13:34:33	2026-05-21 13:34:33
70	7	36	40	open	2026-05-21 13:35:33	2026-05-21 13:35:33
71	7	37	40	open	2026-05-21 13:36:39	2026-05-21 13:36:39
72	7	38	40	open	2026-05-21 13:38:35	2026-05-21 13:38:35
73	7	39	40	open	2026-05-21 13:39:37	2026-05-21 13:39:37
74	7	40	40	open	2026-05-21 13:41:34	2026-05-21 13:41:34
46	7	7	80	open	2026-05-19 10:38:07	2026-05-21 16:44:39
75	7	41	40	open	2026-05-23 17:16:25	2026-05-23 17:16:25
76	7	42	40	open	2026-05-23 17:17:19	2026-05-23 17:17:19
77	7	43	40	open	2026-05-23 17:18:29	2026-05-23 17:18:29
78	7	44	40	open	2026-05-23 17:22:01	2026-05-23 17:22:01
79	7	45	40	open	2026-05-23 17:22:28	2026-05-23 17:22:28
80	7	46	50	open	2026-05-23 17:23:48	2026-05-23 17:23:48
81	7	47	40	open	2026-05-23 17:25:06	2026-05-23 17:25:06
82	7	48	40	open	2026-05-23 17:25:31	2026-05-23 17:25:31
83	7	49	40	open	2026-05-23 17:26:12	2026-05-23 17:26:12
84	7	50	40	open	2026-05-23 17:26:47	2026-05-23 17:26:47
85	7	51	40	open	2026-05-23 17:27:14	2026-05-23 17:27:14
86	7	52	40	open	2026-05-23 17:27:42	2026-05-23 17:27:42
87	7	53	40	open	2026-05-23 17:34:30	2026-05-23 17:34:30
88	7	54	40	open	2026-05-23 17:35:13	2026-05-23 17:35:13
89	7	55	40	open	2026-05-23 17:36:26	2026-05-23 17:36:26
103	8	66	80	open	2026-05-28 11:54:16	2026-05-28 11:54:16
91	7	57	40	open	2026-05-25 00:25:44	2026-05-25 00:25:44
104	8	67	80	open	2026-05-28 11:56:49	2026-05-28 11:56:49
58	7	29	50	open	2026-05-19 15:52:22	2026-05-25 00:30:23
96	8	60	80	open	2026-05-26 12:14:41	2026-05-26 12:27:30
97	8	61	80	open	2026-05-26 12:17:33	2026-05-28 12:00:39
106	8	69	40	open	2026-05-28 15:56:08	2026-05-28 15:56:08
107	8	70	40	open	2026-05-28 15:56:41	2026-05-28 15:56:41
108	8	71	60	open	2026-05-28 15:57:22	2026-05-28 15:57:22
109	8	72	60	open	2026-05-28 15:58:19	2026-05-28 15:58:19
101	8	64	40	open	2026-05-28 11:48:23	2026-05-28 17:01:33
105	8	68	60	open	2026-05-28 12:00:02	2026-05-29 17:31:54
99	8	62	40	closed	2026-05-26 12:27:52	2026-05-29 17:32:03
\.


--
-- Data for Name: lop_hoc_phans; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.lop_hoc_phans (id, hoc_phan_id, hoc_ky_id, lop_hanh_chinh_id, ma_hoc_phan, ten_hoc_phan, lop_hoc_phan, ten_giang_vien, si_so, trang_thai, created_at, updated_at, giang_vien_id, nhom_hoc_phan) FROM stdin;
2	\N	7	2	65.CNTT-1	Chưa cập nhật	65.CNTT-1	Phạm Thị Thu Thúy	1	t	2026-05-17 21:04:14	2026-05-17 21:04:14	\N	01
3	19	7	\N	FLS315	Tiếng Anh B1.2	TAB1201	Võ Nguyễn Hồng Lam	1	t	2026-05-17 22:12:15	2026-05-17 22:12:15	\N	12
4	19	7	\N	FLS315	Tiếng Anh B1.2	TAB1202	Võ Nguyễn Hồng Lam	40	t	2026-05-17 22:40:59	2026-05-17 22:40:59	\N	12
32	3	7	\N	POL308	Chủ nghĩa xã hội khoa học	CNXHKH02	Nguyễn Văn Hạnh	60	t	2026-05-19 18:10:55	2026-05-19 18:10:55	48	02
8	51	7	2	SOT355	Phát triển ứng dụng Web	65.CNTT-1	Bùi Chí Thành	40	t	2026-05-18 08:44:02	2026-05-18 08:44:02	6	01
11	51	7	9	SOT355	Phát triển ứng dụng Web	65.CNTT-3	Nguyễn Văn Rạng	60	t	2026-05-18 11:01:14	2026-05-18 11:01:14	30	03
12	51	7	1	SOT355	Phát triển ứng dụng Web	65.CNTT-2	Bùi Chí Thành	40	t	2026-05-18 11:02:29	2026-05-18 11:02:29	6	02
18	4	7	\N	POL333	Tư tưởng Hồ Chí Minh	TTHCM01	Nguyễn Hữu Tâm	80	t	2026-05-18 17:55:55	2026-05-18 17:55:55	45	01
19	4	7	\N	POL333	Tư tưởng Hồ Chí Minh	TTHCM02	Nguyễn Hữu Tâm	80	t	2026-05-19 08:40:52	2026-05-19 08:40:52	45	02
20	4	7	\N	POL333	Tư tưởng Hồ Chí Minh	TTHCM03	Lưu Mai Hoa	80	t	2026-05-19 08:42:24	2026-05-19 08:42:24	50	03
21	4	7	\N	POL333	Tư tưởng Hồ Chí Minh	TTHCM04	Lưu Mai Hoa	80	t	2026-05-19 08:44:04	2026-05-19 08:44:04	50	04
5	49	7	2	INS360	Phân tích thiết kế hệ thống thông tin	65.CNTT-1	Nguyễn Mạnh Cương	70	t	2026-05-17 22:47:40	2026-05-19 10:36:09	19	01
33	3	7	\N	POL308	Chủ nghĩa xã hội khoa học	CNXHKH03	Trịnh Công Tráng	50	t	2026-05-19 18:12:52	2026-05-19 18:12:52	51	03
34	3	7	\N	POL308	Chủ nghĩa xã hội khoa học	CNXHKH04	Trần Thị Tân	40	t	2026-05-19 18:13:46	2026-05-19 18:13:46	47	04
6	49	7	1	INS360	Phân tích thiết kế hệ thống thông tin	65.CNTT-2	Nguyễn Đình Hoàng Sơn	70	t	2026-05-17 23:03:01	2026-05-19 10:37:15	20	02
7	49	7	9	INS360	Phân tích thiết kế hệ thống thông tin	65.CNTT-3	Nguyễn Thị Hương Lý	80	t	2026-05-18 08:42:46	2026-05-19 10:38:07	17	03
41	35	7	10	INS330	Cơ sở dữ liệu	66.CNTT-1	Phạm Thị Thu Thúy	40	t	2026-05-23 17:16:25	2026-05-23 17:16:25	5	01
13	36	7	2	NEC329	Mạng máy tính	65.CNTT-1	Mai Cường Thọ	70	t	2026-05-18 17:29:28	2026-05-19 10:39:46	18	01
14	36	7	1	NEC329	Mạng máy tính	65.CNTT-2	Mai Cường Thọ	70	t	2026-05-18 17:30:06	2026-05-19 10:40:27	18	02
16	36	7	9	NEC329	Mạng máy tính	65.CNTT-3	Nguyễn Mạnh Cương	70	t	2026-05-18 17:33:12	2026-05-19 10:40:57	19	03
23	69	7	2	INS335	Thống kê máy tính	65.CNTT-1	Nguyễn Thị Hương Lý	40	t	2026-05-19 15:13:31	2026-05-19 15:13:31	17	01
24	70	7	1	INS365	Hệ thống thông tin địa lý (GIS)	65.CNTT-2	Nguyễn Thủy Đoan Trang	60	t	2026-05-19 15:17:52	2026-05-19 15:17:52	16	01
25	18	7	\N	FLS314	Tiếng Anh B1.1	TAB1101	Võ Nguyễn Hồng Lam	40	t	2026-05-19 15:19:10	2026-05-19 15:19:10	33	01
26	18	7	\N	FLS314	Tiếng Anh B1.1	TAB1102	Võ Nguyễn Hồng Lam	40	t	2026-05-19 15:20:39	2026-05-19 15:20:39	33	02
27	18	7	\N	FLS314	Tiếng Anh B1.1	TAB1103	Lê Hoàng Duy Thuần	40	t	2026-05-19 15:24:27	2026-05-19 15:24:27	34	03
28	18	7	\N	FLS314	Tiếng Anh B1.1	TAB1104	Lê Hoàng Duy Thuần	40	t	2026-05-19 15:42:51	2026-05-19 15:42:51	34	01
29	18	7	\N	FLS314	Tiếng Anh B1.1	TAB1104	Bùi Thị Ngọc Oanh	40	t	2026-05-19 15:52:22	2026-05-19 15:52:22	36	04
30	3	7	\N	POL308	Chủ nghĩa xã hội khoa học	CNXHKH01	Trần Thị Tân	80	t	2026-05-19 17:09:18	2026-05-19 17:09:18	47	01
31	3	7	\N	POL308	Chủ nghĩa xã hội khoa học	CNXHKH01	Trần Thị Tân	80	t	2026-05-19 17:14:27	2026-05-19 17:14:27	47	02
35	5	7	\N	POL310	Lịch sử Đảng Cộng sản Việt Nam	LSD01	Trương Thị Xuân	40	t	2026-05-19 18:15:16	2026-05-19 18:15:16	49	01
10	19	7	\N	FLS315	Tiếng Anh B1.2	TAB1201	Trần Thị Minh Khánh	40	t	2026-05-18 11:00:01	2026-05-21 13:34:33	35	01
36	19	7	\N	FLS315	Tiếng Anh B1.2	TAB1202	Trần Thị Minh Khánh	40	t	2026-05-21 13:35:33	2026-05-21 13:35:33	35	02
37	19	7	\N	FLS315	Tiếng Anh B1.2	TAB1203	Trần Thị Minh Khánh	40	t	2026-05-21 13:36:39	2026-05-21 13:36:39	35	03
38	19	7	\N	FLS315	Tiếng Anh B1.2	TAB1204	Võ Hoàng Như Nhu	40	t	2026-05-21 13:38:35	2026-05-21 13:38:35	39	04
39	19	7	\N	FLS315	Tiếng Anh B1.2	TAB1205	Võ Hoàng Như Nhu	40	t	2026-05-21 13:39:37	2026-05-21 13:39:37	39	05
40	93	7	\N	FLS310	Tiếng Anh A1	TA101	Đặng Hoàng Thi	40	t	2026-05-21 13:41:34	2026-05-21 13:41:34	40	01
15	36	7	\N	NEC329	Mạng máy tính	65.TTMMT (Truyền thông và mạng máy tính)	Nguyễn Mạnh Cương	50	t	2026-05-18 17:32:46	2026-05-18 17:32:46	19	03
17	36	7	\N	NEC329	Mạng máy tính	65.TTMMT (Truyền thông và mạng máy tính)	Phạm Văn Nam	50	t	2026-05-18 17:34:10	2026-05-18 17:34:10	9	04
9	49	7	\N	INS360	Phân tích thiết kế hệ thống thông tin	65.TTMMT (Truyền thông và mạng máy tính)	Nguyễn Thủy Đoan Trang	50	t	2026-05-18 10:41:24	2026-05-19 10:38:56	16	04
22	36	7	\N	NEC329	Mạng máy tính	65.TTMMT (Truyền thông và mạng máy tính)	Phạm Văn Nam	50	t	2026-05-19 10:57:37	2026-05-19 10:57:37	9	07
42	35	7	11	INS330	Cơ sở dữ liệu	66.CNTT-2	Phạm Thị Thu Thúy	40	t	2026-05-23 17:17:19	2026-05-23 17:17:19	5	02
43	73	7	5	SOT366	Phát triển phần mềm mã nguồn mở	64.CNTT-1	Lê Thị Bích Hằng	40	t	2026-05-23 17:18:29	2026-05-23 17:18:29	12	01
44	73	7	6	SOT366	Phát triển phần mềm mã nguồn mở	64.CNTT-2	Nguyễn Hải Triều	40	t	2026-05-23 17:22:01	2026-05-23 17:22:01	24	02
45	73	7	7	SOT366	Phát triển phần mềm mã nguồn mở	64.CNTT-3	Nguyễn Hải Triều	40	t	2026-05-23 17:22:28	2026-05-23 17:22:28	24	03
46	52	7	\N	SOT332	Toán rời rạc	TOANRR	Nguyễn Hải Triều	50	t	2026-05-23 17:23:48	2026-05-23 17:23:48	24	01
47	33	7	10	SOT320	Kỹ thuật lập trình (2LT + 1LT)	66.CNTT-1	Phạm Thị Kim Ngoan	40	t	2026-05-23 17:25:06	2026-05-23 17:25:06	13	01
48	33	7	11	SOT320	Kỹ thuật lập trình (2LT + 1LT)	66.CNTT-2	Nguyễn Đình Hưng	40	t	2026-05-23 17:25:31	2026-05-23 17:25:31	7	02
49	33	7	12	SOT320	Kỹ thuật lập trình (2LT + 1LT)	66.CNTT-3	Phạm Thị Kim Ngoan	40	t	2026-05-23 17:26:12	2026-05-23 17:26:12	13	03
50	34	7	10	INS326	Cấu trúc dữ liệu và giải thuật	66.CNTT-1	Nguyễn Đình Hoàng Sơn	40	t	2026-05-23 17:26:47	2026-05-23 17:26:47	20	01
51	34	7	11	INS326	Cấu trúc dữ liệu và giải thuật	66.CNTT-2	Trần Minh Văn	40	t	2026-05-23 17:27:14	2026-05-23 17:27:14	22	02
52	34	7	12	INS326	Cấu trúc dữ liệu và giải thuật	66.CNTT-3	Nguyễn Đình Hoàng Sơn	40	t	2026-05-23 17:27:42	2026-05-23 17:27:42	20	03
53	12	7	24	MAT327	Toán 1	66.KHHH-1	Nguyễn Quang Tuấn	40	t	2026-05-23 17:34:30	2026-05-23 17:34:30	74	01
54	12	7	27	MAT327	Toán 1	65.DDT-2	Nguyễn Thị Hà	40	t	2026-05-23 17:35:13	2026-05-23 17:35:13	73	02
55	12	7	25	MAT327	Toán 1	66.KHHH-2	Nguyễn Quang Tuấn	40	t	2026-05-23 17:36:26	2026-05-23 17:36:26	74	03
56	37	7	2	INT6203	Đồ án cơ sở ngành	65.CNTT-1	\N	40	t	2026-05-25 00:02:52	2026-05-25 00:05:28	\N	01
57	74	7	2	INT6208	Phát triển phần mềm hướng đối tượng	65.CNTT-1	Lê Thị Bích Hằng	40	t	2026-05-25 00:25:44	2026-05-25 00:25:44	12	01
58	37	7	1	INT6203	Đồ án cơ sở ngành	65.CNTT-2	\N	40	t	2026-05-25 15:56:00	2026-05-25 15:56:00	\N	02
59	24	7	\N	85065	Giáo dục thể chất (Chạy)	MIEN_HOAN_THANH	Miễn	0	t	2026-05-26 10:21:23	2026-05-26 10:21:23	\N	MH
60	53	8	2	SOT349	Công nghệ phần mềm	65.CNTT-1	Bùi Chí Thành	70	t	2026-05-26 12:14:41	2026-05-26 12:14:41	6	01
62	4	8	\N	POL333	Tư tưởng Hồ Chí Minh	TTHCM	Nguyễn Hữu Tâm	40	t	2026-05-26 12:21:19	2026-05-26 12:21:19	45	01
63	93	8	\N	FLS310	Tiếng Anh A1	MIEN_HOAN_THANH	Miễn	0	t	2026-05-26 12:37:28	2026-05-26 12:37:28	\N	MH
65	54	8	1	SOT380	Kiến trúc và thiết kế phần mềm	65.CNTT-2	Huỳnh Tuấn Anh	70	t	2026-05-28 11:53:09	2026-05-28 11:53:09	10	02
66	48	8	2	SOT379	Lập trình thiết bị di động	65.CNTT-1	Huỳnh Tuấn Anh	80	t	2026-05-28 11:54:16	2026-05-28 11:54:16	10	01
67	48	8	1	SOT379	Lập trình thiết bị di động	65.CNTT-2	Mai Cường Thọ	80	t	2026-05-28 11:56:49	2026-05-28 11:56:49	18	02
68	71	8	1	SOT352	Quản lý dự án phần mềm	65.CNTT-2	Bùi Chí Thành	60	t	2026-05-28 12:00:02	2026-05-28 12:00:02	6	01
61	53	8	1	SOT349	Công nghệ phần mềm	65.CNTT-2	Bùi Chí Thành	80	t	2026-05-26 12:17:33	2026-05-28 12:00:39	6	02
69	52	8	2	SOT332	Toán rời rạc	65.CNTT-1	Nguyễn Hải Triều	40	t	2026-05-28 15:56:08	2026-05-28 15:56:08	24	01
70	52	8	1	SOT332	Toán rời rạc	65.CNTT-2	Nguyễn Hải Triều	40	t	2026-05-28 15:56:41	2026-05-28 15:56:41	24	02
71	42	8	10	SOT331	Lập trình hướng đối tượng	66.CNTT-1	Phạm Thị Kim Ngoan	60	t	2026-05-28 15:57:22	2026-05-28 15:57:22	13	01
72	42	8	1	SOT331	Lập trình hướng đối tượng	65.CNTT-2	Nguyễn Đình Hưng	60	t	2026-05-28 15:58:19	2026-05-28 15:58:19	7	02
64	54	8	2	SOT380	Kiến trúc và thiết kế phần mềm	65.CNTT-1	Huỳnh Tuấn Anh	40	t	2026-05-28 11:48:23	2026-05-28 17:01:33	10	01
\.


--
-- Data for Name: lops; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.lops (id, don_vi_id, lop_hoc_phan, si_so, mo_hinh_dao_tao, ma_khoi, ten_khoi, ma_don_vi, ten_don_vi, trang_thai, created_at, updated_at, ten_hoc_phan, ten_giang_vien) FROM stdin;
9	1	65.CNTT-3	60	Tín chỉ	65.CNTT	65.CNTT	KCNTT	Khoa Công nghệ thông tin	t	2026-05-18 08:41:44	2026-05-22 18:46:58	\N	Lê Thị Bích Hằng
8	1	65.CNTT-CLC	40	Tín chỉ	65.CNTT	65.CNTT	KCNTT	Khoa Công nghệ thông tin	t	2026-05-17 21:46:33	2026-05-22 18:46:59	\N	Phạm Thị Kim Ngoan
14	1	65.TTQL-1	60	Tín chỉ	65.TTQL	65.TTQL	KCNTT	Khoa Công nghệ thông tin	t	2026-05-18 12:47:22	2026-05-22 18:47:01	\N	Nguyễn Thị Hương Lý
23	1	66.KHMT	0	Tín chỉ	66.KHMT	66.KHMT	KCNTT	Khoa Công nghệ thông tin	t	2026-05-23 17:31:25	2026-05-23 17:31:25	\N	Phạm Văn Nam
5	1	64.CNTT-1	0	Tín chỉ	64.CNTT	64.CNTT	KCNTT	Khoa Công nghệ thông tin	t	2026-05-17 21:45:04	2026-05-17 21:45:04	\N	Nguyễn Đình Hưng
7	1	64.CNTT-3	0	Tín chỉ	64.CNTT	64.CNTT	KCNTT	Khoa Công nghệ thông tin	t	2026-05-17 21:45:59	2026-05-17 21:45:59	\N	Bùi Chí Thành
24	6	66.KHHH-1	0	Tín chỉ	66.KHHH	66.KHHH	TKTCN	Trường Kỹ thuật và Công nghệ	t	2026-05-23 17:31:48	2026-05-23 17:31:48	\N	Trần Công Minh
10	1	66.CNTT-1	0	Tín chỉ	66.CNTT	66.CNTT	KCNTT	Khoa Công nghệ thông tin	t	2026-05-18 12:45:20	2026-05-18 12:45:20	\N	Phạm Thị Kim Ngoan
11	1	66.CNTT-2	0	Tín chỉ	66.CNTT	66.CNTT	KCNTT	Khoa Công nghệ thông tin	t	2026-05-18 12:45:50	2026-05-18 12:45:50	\N	Nguyễn Hải Triều
12	1	66.CNTT-3	0	Tín chỉ	66.CNTT	66.CNTT	KCNTT	Khoa Công nghệ thông tin	t	2026-05-18 12:46:03	2026-05-18 12:46:03	\N	Huỳnh Tuấn Anh
13	1	66.CNTT-CLC	0	Tín chỉ	66.CNTT	66.CNTT	KCNTT	Khoa Công nghệ thông tin	t	2026-05-18 12:46:39	2026-05-18 12:46:39	\N	Phạm Thị Thu Thúy
25	6	66.KHHH-2	0	Tín chỉ	66.KHHH	66.KHHH	TKTCN	Trường Kỹ thuật và Công nghệ	t	2026-05-23 17:32:00	2026-05-23 17:32:15	\N	Hồ Đức Tuấn
26	6	65.DDT-1	0	Tín chỉ	65.DDT	65.DDT	TKTCN	Trường Kỹ thuật và Công nghệ	t	2026-05-23 17:32:52	2026-05-23 17:32:52	\N	\N
27	6	65.DDT-2	0	Tín chỉ	65.DDT	65.DDT	TKTCN	Trường Kỹ thuật và Công nghệ	t	2026-05-23 17:33:05	2026-05-23 17:33:05	\N	\N
6	1	64.CNTT-2	0	Tín chỉ	64.CNTT	64.CNTT	KCNTT	Khoa Công nghệ thông tin	t	2026-05-17 21:45:41	2026-05-26 12:01:54	\N	Nguyễn Thủy Đoan Trang
15	4	65.LUAT-1	0	Tín chỉ	65.LUAT	65.LUAT	KKHXHNV	Khoa Khoa học Xã hội và Nhân văn	t	2026-05-22 18:05:45	2026-05-22 18:05:45	\N	Nguyễn Thị Lan Anh
17	2	65.NNA-2	0	Tín chỉ	65.NNA	65.NNA	KNN	Khoa Ngoại Ngữ	t	2026-05-22 18:06:23	2026-05-22 18:06:23	\N	Lê Hoàng Duy Thuần
18	2	66.NNA-1	0	Tín chỉ	66.NNA	66.NNA	KNN	Khoa Ngoại Ngữ	t	2026-05-22 18:07:01	2026-05-22 18:07:01	\N	Đặng Kiều Diệp
16	2	65.NNA-1	1	Tín chỉ	65.NNA	65.NNA	KNN	Khoa Ngoại Ngữ	t	2026-05-22 18:06:07	2026-05-22 18:09:55	\N	Bùi Vân Anh
19	7	65.TCNH-1	0	Tín chỉ	65.TCNH	65.TCNH	TKTKD	Trường Kinh tế và Kinh doanh	t	2026-05-22 18:33:16	2026-05-22 18:33:16	\N	Đào Hoàng Lan Anh
20	7	65.TCNH-2	0	Tín chỉ	65.TCNH	65.TCNH	TKTKD	Trường Kinh tế và Kinh doanh	t	2026-05-22 18:33:49	2026-05-22 18:33:49	\N	Nguyễn Thị Trâm Anh
21	7	65.MARKT-1	0	Tín chỉ	65.MARKT	65.MARKT	TKTKD	Trường Kinh tế và Kinh doanh	t	2026-05-22 18:35:10	2026-05-22 18:35:10	\N	Nguyễn Thị Mỹ Thanh
22	7	65.MARKT-2	0	Tín chỉ	65.MARKT	65.MARKT	TKTKD	Trường Kinh tế và Kinh doanh	t	2026-05-22 18:35:25	2026-05-22 18:35:25	\N	Nguyễn Thị Mỹ Thanh
2	1	65.CNTT-1	60	Tín chỉ	65.CNTT	65.CNTT	KCNTT	Khoa Công nghệ thông tin	t	2026-05-13 17:34:03	2026-05-22 18:46:55	\N	Phạm Thị Thu Thúy
1	1	65.CNTT-2	60	Tín chỉ	65.CNTT	65.CNTT	KCNTT	Khoa Công nghệ thông tin	t	2026-05-04 11:07:15	2026-05-22 18:46:57	\N	Nguyễn Đình Hưng
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	0001_01_01_000000_create_users_table	1
2	0001_01_01_000001_create_cache_table	1
3	0001_01_01_000002_create_jobs_table	1
4	2025_01_01_000001_create_roles_table	1
5	2025_01_01_000002_create_permissions_table	1
6	2025_01_01_000003_create_users_table	1
7	2025_01_01_000004_create_role_permissions_table	1
8	2025_01_01_000005_create_students_table	1
9	2026_03_29_094221_create_personal_access_tokens_table	1
10	2026_03_31_120000_restructure_academic_entities	2
11	2026_03_31_130000_align_user_id_as_business_code	3
12	2026_03_31_140000_add_gioi_tinh_to_sinh_viens_table	4
13	2026_03_31_150000_rename_ten_lop_to_ma_lop_in_sinh_viens	5
14	2026_03_31_160000_localize_type_values_to_vietnamese	5
15	2026_03_31_170000_add_profile_polymorphic_to_users_table	6
16	2026_03_31_170100_create_email_verifications_table	6
17	2026_03_31_180000_create_password_reset_tokens_table	7
18	2026_04_01_000001_add_indexes_to_password_reset_tokens_table	8
19	2026_04_25_000001_seed_default_admin_user	9
20	2026_04_26_000001_create_curriculum_management_tables	9
21	2026_04_26_000002_create_sinh_vien_chuong_trinhs_table	9
22	2026_04_26_000003_create_ket_qua_hoc_taps_table	9
23	2026_04_26_000004_create_hoc_phan_prerequisite_and_concurrent_tables	9
24	2026_04_26_000005_create_nam_hoc_hoc_kys_table	9
25	2026_04_26_000006_add_nam_hoc_hoc_ky_id_to_ket_qua_hoc_taps_table	9
26	2026_04_26_000007_add_operation_windows_to_nam_hoc_hoc_kys_table	9
27	2026_04_26_000008_trim_nam_hoc_hoc_kys_to_year_and_semester_only	9
28	2026_04_26_000009_create_he_thong_cau_hinhs_table	9
29	2026_04_26_000010_change_hoc_ky_to_string_in_nam_hoc_hoc_kys_table	9
30	2026_04_26_000011_create_nam_hocs_and_hoc_kys_tables	9
31	2026_04_26_000012_migrate_ket_qua_hoc_taps_to_hoc_ky_id	9
32	2026_04_26_000013_drop_legacy_nam_hoc_hoc_kys_table	9
33	2026_04_26_000014_drop_legacy_nam_hoc_hoc_ky_columns_from_ket_qua_hoc_taps	9
34	2026_04_26_000015_add_admin_managed_profile_fields_to_sinh_viens_table	9
35	2026_04_27_000001_create_lops_table	9
36	2026_04_27_000002_update_lops_to_class_group_columns	9
37	2026_04_27_000003_drop_unique_ma_khoi_from_lops_table	9
38	2026_04_27_000004_drop_legacy_ma_lop_unique_from_lops_table	9
39	2026_04_28_000001_allow_dai_hoc_chinh_quy_he_dao_tao	9
40	2026_04_28_000002_create_lops_table	9
41	2026_04_28_000003_add_lop_id_to_sinh_viens_and_normalize_lops	9
42	2026_04_28_000004_create_provinces_and_districts_tables	9
43	2026_04_28_000004_relax_legacy_lops_columns	9
44	2026_04_29_000001_create_dan_tocs_table	9
45	2026_04_29_000002_create_ton_giaos_table	9
46	2026_04_30_000001_add_admission_year_and_cohort_to_sinh_viens_table	9
47	2026_04_30_000002_add_training_duration_to_nganh_dao_taos_table	9
48	2026_05_02_000001_add_time_allocation_to_hoc_phans_table	9
49	2026_05_10_000001_create_study_plan_registration_tables	10
50	2026_05_11_000001_add_hoc_ky_id_to_ke_hoach_hoc_tap_chi_tiets	11
51	2026_05_12_000001_add_performance_indexes_for_study_plan_queries	12
52	2026_05_15_000002_create_timetable_management_tables	13
53	2026_05_16_000001_add_course_and_lecturer_to_lops_table	14
54	2026_05_17_000001_create_lop_hoc_phans_for_timetable	15
55	2026_05_17_000002_add_break_weeks_to_cau_hinh_tuan_hocs	16
56	2026_05_17_000003_refine_lop_hoc_phan_identity_and_lecturer	17
57	2026_05_17_000004_preserve_timetable_history_when_sections_are_deleted	18
58	2026_05_17_000005_add_course_section_group_to_timetable	19
59	2026_05_18_000001_ensure_timetable_snapshot_columns	20
60	2026_05_18_000002_create_course_registration_tables	21
61	2026_05_23_000001_create_grade_input_periods_table	22
62	2026_05_23_000002_create_student_grades_table	22
63	2026_05_23_000003_create_grade_weight_configs_table	22
64	2026_05_24_000001_add_note_to_student_grades_table	23
65	2026_05_24_000002_add_grade_mode_to_grade_weight_configs	24
66	2026_05_28_160550_drop_suc_chua_from_phong_hocs_table	25
\.


--
-- Data for Name: nam_hocs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.nam_hocs (id, nam_hoc, created_at, updated_at) FROM stdin;
1	2023-2024	2026-05-10 16:39:59	2026-05-10 16:39:59
2	2024-2025	2026-05-10 16:40:24	2026-05-10 16:40:24
3	2025-2026	2026-05-10 16:40:41	2026-05-10 16:40:41
\.


--
-- Data for Name: nganh_dao_taos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.nganh_dao_taos (id, ma_nganh, ten_nganh, don_vi_id, he_dao_tao, created_at, updated_at, thoi_gian_dao_tao) FROM stdin;
44	7340405	Hệ thống thông tin quản lý	1	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
45	7480101	Khoa học máy tính	1	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
46	7220201	Ngôn ngữ Anh	2	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
7	7620301MP	Nuôi trồng thủy sản (Chương trình Minh Phú-NTU)	5	Đại học Chính quy	2026-05-04 11:07:22	2026-05-04 11:07:22	4.5
9	7420201MP	Công nghệ sinh học (Chương trình Minh Phú-NTU)	5	Đại học Chính quy	2026-05-04 11:07:22	2026-05-04 11:07:22	4.5
11	7540105HV	Công nghệ chế biến thủy sản (Chương trình Hải Vương - NTU)	5	Đại học Chính quy	2026-05-04 11:07:22	2026-05-04 11:07:22	4.5
12	7540105MP	Công nghệ chế biến thủy sản (Chương trình Minh Phú-NTU)	5	Đại học Chính quy	2026-05-04 11:07:22	2026-05-04 11:07:22	4.5
20	7520103MP	Cơ khí thuỷ sản thông minh (Chương trình Minh Phú-NTU)	6	Đại học Chính quy	2026-05-04 11:07:22	2026-05-04 11:07:22	4.5
33	7340121	Kinh doanh thương mại	7	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
47	7380101	Luật	4	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
48	7810103	Quản trị dịch vụ du lịch và lữ hành	3	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
49	7810103PV	Quản trị dịch vụ du lịch và lữ hành (Chương trình song ngữ Pháp - Việt)	3	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
50	7810103A	Quản trị dịch vụ du lịch và lữ hành (Chương trình đào tạo đặc biệt)	3	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
51	7810201	Quản trị Khách sạn	3	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
52	7810201A	Quản trị Khách sạn (Chương trình đào tạo đặc biệt)	3	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
2	7620304	Khai thác thủy sản	5	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
3	7620303	Khoa học thủy sản	5	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
4	7620305	Quản lý thủy sản	5	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
5	7620302	Bệnh học thủy sản	5	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
6	7620301	Nuôi trồng thủy sản	5	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
8	7420201	Công nghệ sinh học	5	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
10	7540105	Công nghệ chế biến thủy sản	5	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
13	7540101	Công nghệ thực phẩm	5	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
14	7540106	Đảm bảo chất lượng và an toàn thực phẩm	5	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
15	7520301	Kỹ thuật hoá học	5	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
16	7520320	Kỹ thuật môi trường	5	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
17	7510202	Công nghệ chế tạo máy	6	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
18	7520114	Kỹ thuật cơ điện tử	6	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
19	7520103	Kỹ thuật cơ khí	6	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
21	7520115	Kỹ thuật nhiệt	6	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
22	7840106	Khoa học hàng hải	6	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
23	7520206	Kỹ thuật biển	6	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
24	7520122	Kỹ thuật tàu thủy	6	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
25	7520116	Kỹ thuật cơ khí động lực	6	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
26	7520130	Kỹ thuật ô tô	6	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
27	7580201	Kỹ thuật xây dựng	6	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
28	7580205	Kỹ thuật xây dựng công trình giao thông	6	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
29	7520201	Kỹ thuật điện	6	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
30	7520216	Kỹ thuật điều khiển và tự động hóa	6	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
31	7310101	Kinh tế	7	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
32	7310105	Kinh tế phát triển	7	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
34	7340115	Marketing	7	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
35	7340101	Quản trị kinh doanh	7	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
36	7340101A	Quản trị kinh doanh (Chương trình đào tạo đặc biệt)	7	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
37	7340301	Kế toán	7	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
38	7340301A	Kế toán (Chương trình đào tạo đặc biệt)	7	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
39	7340302	Kiểm toán	7	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
40	7340201	Tài chính - Ngân hàng	7	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
41	7340201A	Tài chính - Ngân hàng (Chương trình đào tạo đặc biệt)	7	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
1	7480201	Công nghệ thông tin	1	Đại học Chính quy	2026-03-31 14:57:33	2026-06-01 15:26:43	4.0
42	7480201VN	Công nghệ thông tin Việt - Nhật	1	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
43	7480201A	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	1	Đại học Chính quy	2026-05-04 11:07:22	2026-06-01 15:26:43	4.0
\.


--
-- Data for Name: nhom_hoc_phans; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.nhom_hoc_phans (id, phien_ban_ctdt_id, ma_nhom, ten_nhom, min_tin_chi, min_so_mon, bat_buoc_toan_bo, thu_tu, mo_ta, created_at, updated_at) FROM stdin;
20	1	GDTC_NGOAINGU_BS	Ngoại ngữ - học phần bổ sung	0	0	f	4	Các học phần tiếng Anh bổ sung để sinh viên học thêm theo chuẩn ngoại ngữ.	2026-05-11 14:00:35	2026-05-11 14:00:35
5	1	GDTC_TCQPAN_BB	Thể chất và Quốc phòng - An ninh - học phần bắt buộc	9	5	t	5	Các học phần bắt buộc thuộc khối Thể chất và Quốc phòng - An ninh.	2026-06-01 15:26:45	2026-06-01 15:26:45
6	1	GDTC_THECHAT_TC	Thể chất - học phần tự chọn	2	2	f	6	Sinh viên chọn các học phần thể chất theo học kỳ khuyến nghị.	2026-06-01 15:26:45	2026-06-01 15:26:45
7	1	GDCN_COSONGANH_BB	Cơ sở ngành - học phần bắt buộc	34	12	t	7	Các học phần bắt buộc thuộc khối cơ sở ngành.	2026-06-01 15:26:45	2026-06-01 15:26:45
8	1	GDCN_COSONGANH_TC	Cơ sở ngành - học phần tự chọn	3	1	f	8	Sinh viên chọn học phần tự chọn thuộc khối cơ sở ngành.	2026-06-01 15:26:45	2026-06-01 15:26:45
9	1	GDCN_NGANH_CHUNG_BB	Ngành - học phần bắt buộc chung	13	4	t	9	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
10	1	GDCN_CNPM_BB	Nhóm Chuyên ngành Công nghệ phần mềm - học phần bắt buộc	21	7	t	10	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
11	1	GDCN_HTTT_BB	Nhóm Chuyên ngành Hệ thống thông tin - học phần bắt buộc	21	7	t	11	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
14	1	GDCN_HTTT_TC	Nhóm Chuyên ngành Hệ thống thông tin - học phần tự chọn	9	3	f	14	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
15	1	GDCN_TTMMT_TC	Nhóm Chuyên ngành Truyền thông và Mạng máy tính - học phần tự chọn	9	3	f	15	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
16	1	GDCN_TOTNGHIEP_CHUNG	Tốt nghiệp - đồ án/khóa luận hoặc học phần thay thế chung	10	1	f	16	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
17	1	GDCN_TOTNGHIEP_CNPM	Tốt nghiệp - học phần thay thế chuyên ngành Công nghệ phần mềm	5	2	f	17	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
18	1	GDCN_TOTNGHIEP_HTTT	Tốt nghiệp - học phần thay thế chuyên ngành Hệ thống thông tin	5	2	f	18	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
19	1	GDCN_TOTNGHIEP_TTMMT	Tốt nghiệp - học phần thay thế chuyên ngành Truyền thông và Mạng máy tính	5	2	f	19	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
21	2	GDTC_XHNVNT_BB	Xã hội, Nhân văn và Nghệ thuật - học phần bắt buộc	18	8	t	1	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
25	2	GDTC_TCQPAN_BB	Thể chất và Quốc phòng - An ninh - học phần bắt buộc	9	5	t	5	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
1	1	GDTC_XHNVNT_BB	Xã hội, Nhân văn và Nghệ thuật - học phần bắt buộc	18	8	t	1	Các học phần bắt buộc thuộc khối giáo dục tổng quát.	2026-06-01 15:26:45	2026-06-01 15:26:45
26	2	GDTC_THECHAT_TC	Thể chất và Quốc phòng - An ninh - học phần tự chọn	2	2	f	6	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
27	2	GDCN_COSONGANH_BB	Cơ sở ngành - học phần bắt buộc	41	14	t	7	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
28	2	GDCN_COSONGANH_TC	Cơ sở ngành - học phần tự chọn	6	2	f	8	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
2	1	GDTC_XHNVNT_TC	Xã hội, Nhân văn và Nghệ thuật - học phần tự chọn	2	1	f	2	Các học phần tự chọn thuộc khối giáo dục tổng quát.	2026-06-01 15:26:45	2026-06-01 15:26:45
12	1	GDCN_TTMMT_BB	Nhóm Chuyên ngành Truyền thông và Mạng máy tính - học phần bắt buộc	21	7	t	12	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
22	2	GDTC_XHNVNT_TC	Xã hội, Nhân văn và Nghệ thuật - học phần tự chọn	2	1	f	2	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
23	2	GDTC_TOANTINTN_CNMT_BB	Toán, Tin học, Tự nhiên, CN&MT - học phần bắt buộc	9	3	t	3	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
29	2	GDCN_NGANH_BB	Ngành - học phần bắt buộc	27	9	t	9	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
30	2	GDCN_NGANH_TC	Ngành - học phần tự chọn	6	2	f	10	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
31	2	GDCN_TOTNGHIEP_CHUNG	Tốt nghiệp - đồ án/khóa luận tốt nghiệp hoặc học phần thay thế	10	3	f	11	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
3	1	GDTC_TOANTINTN_CNMT_BB	Toán, Tin học, Tự nhiên, CN&MT - học phần bắt buộc	15	6	t	3	Các học phần bắt buộc thuộc khối Toán, Tin học, Tự nhiên, Công nghệ và Môi trường.	2026-06-01 15:26:45	2026-06-01 15:26:45
4	1	GDTC_NGOAINGU_BB	Ngoại ngữ - học phần bắt buộc	8	2	t	4	Các học phần ngoại ngữ bắt buộc, tạm lưu theo mức B1.1 và B1.2.	2026-06-01 15:26:45	2026-06-01 15:26:45
13	1	GDCN_CNPM_TC	Nhóm Chuyên ngành Công nghệ phần mềm - học phần tự chọn	9	3	f	13	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
24	2	GDTC_NGOAINGU_BB	Ngoại ngữ - học phần bắt buộc	8	2	t	4	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
\.


--
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.password_reset_tokens (id, user_id, email, token, created_at, expires_at) FROM stdin;
\.


--
-- Data for Name: permissions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.permissions (id, code, name, module, description, created_at, updated_at) FROM stdin;
1	student.dashboard.view	Xem trang sinh viên	student	\N	2026-03-29 09:43:15	2026-05-25 17:45:29
2	student.profile.view	Xem thông tin cá nhân	student	\N	2026-03-29 09:43:15	2026-05-25 17:45:29
3	student.profile.edit	Sửa thông tin cá nhân	student	\N	2026-03-29 09:43:15	2026-05-25 17:45:29
12	student.curriculum.view	Xem chương trình đào tạo	student	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
13	student.study-plan.view	Xem kế hoạch học tập	student	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
14	student.study-plan.edit	Đăng ký kế hoạch học tập	student	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
15	student.timetable.view	Xem thời khóa biểu	student	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
16	student.course-registration.view	Xem đăng ký học phần	student	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
17	student.course-registration.edit	Đăng ký học phần	student	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
18	student.grades.view	Xem điểm	student	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
19	lecturer.dashboard.view	Xem trang giảng viên	lecturer	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
20	lecturer.curriculum.view	Xem chương trình đào tạo	lecturer	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
21	lecturer.grade-entry.manage	Nhập điểm học phần	lecturer	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
22	lecturer.timetable.view	Xem thời khóa biểu giảng viên	lecturer	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
23	manager.dashboard.view	Xem trang quản lý	manager	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
24	manager.curriculum.view	Xem chương trình đào tạo	manager	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
25	manager.student-info.view	Xem thông tin sinh viên	manager	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
26	manager.grades.view	Xem và in điểm	manager	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
27	training_officer.dashboard.view	Xem trang chuyên viên	training_officer	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
28	training_officer.curriculum.view	Xem chương trình đào tạo	training_officer	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
29	training_officer.study-plan-statistics.view	Thống kê kế hoạch học tập	training_officer	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
30	training_officer.timetable.manage	Sắp xếp thời khóa biểu	training_officer	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
31	training_officer.course-registration.manage	Quản lý đăng ký học phần	training_officer	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
32	training_officer.grades.view	Xem và in điểm	training_officer	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
33	training_officer.student-info.manage	Quản lý thông tin sinh viên	training_officer	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
34	admin.dashboard.view	Xem trang quản trị	admin	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
35	admin.permission.manage	Phân quyền hệ thống	admin	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
8	admin.account.manage	Quản lý tài khoản người dùng	admin	\N	2026-05-04 11:07:21	2026-05-25 17:45:29
36	admin.class.manage	Quản lý lớp học	admin	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
37	admin.config.manage	Cấu hình hệ thống	admin	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
38	admin.room.manage	Quản lý phòng học	admin	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
39	admin.curriculum.manage	Quản lý chương trình đào tạo	admin	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
40	admin.study-plan.manage	Quản lý kế hoạch học tập	admin	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
41	admin.course-registration.manage	Quản lý đăng ký học phần	admin	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
11	admin.grade-entry.lock.manage	Khóa/mở nhập điểm theo học kỳ	admin	\N	2026-05-04 11:07:21	2026-05-25 17:45:29
42	admin.student-info.manage	Quản lý thông tin sinh viên	admin	\N	2026-05-25 17:45:29	2026-05-25 17:45:29
43	admin.backup.manage	Sao lưu và phục hồi dữ liệu	admin	\N	2026-05-25 23:32:38	2026-05-25 23:32:38
44	training_officer.grades.edit	Sửa điểm và thêm học phần miễn/hoàn thành	training_officer	\N	2026-05-25 23:51:09	2026-05-25 23:51:09
\.


--
-- Data for Name: personal_access_tokens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.personal_access_tokens (id, tokenable_type, tokenable_id, name, token, abilities, last_used_at, expires_at, created_at, updated_at) FROM stdin;
1	App\\Models\\User	2	auth_token	97207be4db437738d8fad1c3848d456bf9e8b882c6a168b7aadb22daca6956fb	["*"]	\N	\N	2026-03-29 09:46:33	2026-03-29 09:46:33
2	App\\Models\\User	2	auth_token	dfc46f09dda0cd1b7a0406c4f7e7d8197a2c4a1792f51cea208e5d1d63a2efaa	["*"]	\N	\N	2026-03-29 10:24:33	2026-03-29 10:24:33
3	App\\Models\\User	2	auth_token	43a62ff2014f2f928f248c4dfb4971f6daa2e8146888db97a42e999c369d71a9	["*"]	\N	\N	2026-03-29 10:25:41	2026-03-29 10:25:41
4	App\\Models\\User	2	auth_token	b63b21c7f3559e837f25a3ea9820e91bb85aeed540364f964b75b250b7e1bd8f	["*"]	2026-03-29 10:30:56	\N	2026-03-29 10:29:34	2026-03-29 10:30:56
7	App\\Models\\User	2	auth_token	ad17f561cfa443c7f0ef45af0549e225dd846fba1b6e6079c8a6e7167bd20de9	["*"]	2026-03-29 13:38:02	\N	2026-03-29 13:37:41	2026-03-29 13:38:02
8	App\\Models\\User	2	auth_token	4a0238a49b28334a4ed091f7961b0ae89218bd0624c5f33b91a107e88cb18d57	["*"]	\N	\N	2026-03-29 14:14:47	2026-03-29 14:14:47
9	App\\Models\\User	2	auth_token	9e75cdb91eafb0da69772d21c9f31814a88d09007ce532deb7fa56b4ad83caf3	["*"]	\N	\N	2026-03-29 14:38:17	2026-03-29 14:38:17
10	App\\Models\\User	2	auth_token	307c09ddfacd71a98abcdb93af8a79795ec3ba7ae0517825c9fa1f354f7c4076	["*"]	\N	\N	2026-03-29 14:39:07	2026-03-29 14:39:07
11	App\\Models\\User	2	auth_token	38882672fbbda6d6b1c26a77bfc070266496991eac8e46d6e65f65d984bf2736	["*"]	\N	\N	2026-03-29 14:39:09	2026-03-29 14:39:09
12	App\\Models\\User	2	auth_token	396abdd20a71cda7fa3069726f11564fb627219680ce704819ada0df86f6e068	["*"]	\N	\N	2026-03-29 14:39:11	2026-03-29 14:39:11
13	App\\Models\\User	2	auth_token	120d33139743fad2b5c043088215079d60d1f61e2c0b055d8fcc8865eeeed23c	["*"]	\N	\N	2026-03-29 14:39:13	2026-03-29 14:39:13
14	App\\Models\\User	2	auth_token	ba595d57ba16e629fab0c2358d2cc80e8d51042141fda648567592dff420ec27	["*"]	\N	\N	2026-03-29 14:39:15	2026-03-29 14:39:15
15	App\\Models\\User	2	auth_token	fc62d29a94d6860f7d96132b73fae5d4cd62209944b28c83cf8147f2103f1a16	["*"]	\N	\N	2026-03-29 14:42:05	2026-03-29 14:42:05
16	App\\Models\\User	2	auth_token	284fbee190b1826abdfdcb974cd10425124c92688f8bbf8aba8e09e6c7dfc000	["*"]	\N	\N	2026-03-29 14:42:05	2026-03-29 14:42:05
17	App\\Models\\User	2	auth_token	80d8cb2413d6b4ca7e262f7ef68919a445d05b92b7e51c7ec672f6fc6de41b06	["*"]	\N	\N	2026-03-29 14:42:05	2026-03-29 14:42:05
18	App\\Models\\User	2	auth_token	9e3cf9066cbc0851e0d7733d6f7806988c0ab23227dc5d5a15c5a6036b15c4a7	["*"]	\N	\N	2026-03-29 14:42:05	2026-03-29 14:42:05
19	App\\Models\\User	2	auth_token	1be2c4eacf33a166cb1910deb9766a25092b8d34d3712ebacf77205a4b831e21	["*"]	\N	\N	2026-03-29 14:42:05	2026-03-29 14:42:05
20	App\\Models\\User	2	auth_token	ebd0dbded5b6f286f3ed33578671292cabb9089b5ef9cd43fea30fcd5fd236c2	["*"]	\N	\N	2026-03-29 14:42:32	2026-03-29 14:42:32
21	App\\Models\\User	3	auth_token	7fd302ce87cc3471cf1c9fee7314bc5988131ac677dfb8ab03cb23b8c939eb19	["*"]	\N	\N	2026-03-29 14:48:30	2026-03-29 14:48:30
22	App\\Models\\User	3	auth_token	8e924c61771eb161e00cf31703f95709b910069f74d1f232753bd34e3271dd85	["*"]	\N	\N	2026-03-29 14:49:31	2026-03-29 14:49:31
105	App\\Models\\User	1	auth_token	fd8220564540a2e74f025e949da23ad28ca875984e682f18ea986c10be14ea4f	["*"]	2026-05-12 09:34:51	\N	2026-05-12 09:30:49	2026-05-12 09:34:51
24	App\\Models\\User	3	auth_token	bfc6d446e49d316b14103479c463017b28385252129531b9c4d06a144d7e867d	["*"]	\N	\N	2026-03-30 14:58:14	2026-03-30 14:58:14
30	App\\Models\\User	10	auth_token	e953d712ae71b976a4707ef00da1be7fa668bde964515efa43b8ef60d64cd6f6	["*"]	\N	\N	2026-03-30 18:10:37	2026-03-30 18:10:37
48	App\\Models\\User	3	auth_token	b14cca4bfed0caad5dacd39ac71755691642ba387f3f1677ca53ccd5bc71ceab	["*"]	2026-03-31 14:19:53	\N	2026-03-31 14:19:52	2026-03-31 14:19:53
54	App\\Models\\User	13	auth_token	15c9a5a111cd13c1614a49f0a20408890a26bb745845c2d2b2d00e4ed3791a64	["*"]	2026-03-31 15:47:18	\N	2026-03-31 15:47:17	2026-03-31 15:47:18
53	App\\Models\\User	13	auth_token	7e2ce89fbbf1182c98b8dec16ce012772da66f6de94e2a3230a2294bdafc552b	["*"]	2026-03-31 15:48:36	\N	2026-03-31 15:45:13	2026-03-31 15:48:36
55	App\\Models\\User	13	auth_token	b227980735d59c705554dc3521e739d9edebf50684ba4c1d79724eb581708365	["*"]	2026-03-31 16:14:45	\N	2026-03-31 16:14:45	2026-03-31 16:14:45
56	App\\Models\\User	13	auth_token	84acc3f970cf585b4d4f2d47d24a9044ebf46a9498b856e2ae80920c922d9e67	["*"]	2026-03-31 16:16:12	\N	2026-03-31 16:15:32	2026-03-31 16:16:12
51	App\\Models\\User	2	auth_token	61e95ede7d2d630e0c25492ea97946b6d3c431d05680083ce0914219273a5cee	["*"]	\N	\N	2026-03-31 15:38:44	2026-03-31 15:38:44
52	App\\Models\\User	13	auth_token	aca4fbb61349513b15610fd3244166b70c5bf9bb4fc02f94ac0d9ec39763b214	["*"]	2026-03-31 15:44:00	\N	2026-03-31 15:41:59	2026-03-31 15:44:00
66	App\\Models\\User	13	auth_token	d0d0c96ae8a953a9b2ad1b580a9dea143e6068e1a14aa05218fbf19139f35ed1	["*"]	2026-04-25 08:56:13	\N	2026-04-25 08:55:45	2026-04-25 08:56:13
57	App\\Models\\User	13	auth_token	fd1a9b9964c6517ba5755c115d3633763e62755e86405308459fba7364d2b9d5	["*"]	2026-03-31 16:22:30	\N	2026-03-31 16:21:22	2026-03-31 16:22:30
58	App\\Models\\User	13	auth_token	eeaebb8c2595b34216a4b12722e6bd492f3a8e0cc71aed4e88cacefb356e8449	["*"]	\N	\N	2026-03-31 16:43:51	2026-03-31 16:43:51
59	App\\Models\\User	13	auth_token	981c582c2655ca6814f2377eabd239e047450480f57b89490800615dbe7e1382	["*"]	\N	\N	2026-03-31 16:50:25	2026-03-31 16:50:25
60	App\\Models\\User	13	auth_token	11fb126a72c5ae6515a8fc1487d630f82ae429ace4c58254d1b53160b35ee850	["*"]	\N	\N	2026-03-31 17:20:00	2026-03-31 17:20:00
63	App\\Models\\User	13	auth_token	d58ab6a31fbe6064f5013944c5c7df0cc78f4316199ef355c44c5c1a2a8f26dc	["*"]	2026-04-01 10:45:10	\N	2026-04-01 10:39:02	2026-04-01 10:45:10
68	App\\Models\\User	13	auth_token	e137d9247479735c96fd71c9c85bc03a3f6447b7122b004ff0a85efbe02b1467	["*"]	2026-05-05 17:25:57	\N	2026-05-05 17:25:13	2026-05-05 17:25:57
74	App\\Models\\User	14	auth_token	a4aa853ff73902571271d1932ab29e9f26db621d0f936e2120ba19b41445b696	["*"]	2026-05-10 16:49:09	\N	2026-05-10 16:36:57	2026-05-10 16:49:09
72	App\\Models\\User	13	auth_token	63c67719e75fb7704d505f2a4e15b3b628f25427d7bd67141233e2cb4e4dba2c	["*"]	2026-05-10 15:58:20	\N	2026-05-10 15:46:36	2026-05-10 15:58:20
76	App\\Models\\User	13	auth_token	1b7f73a4dfe1ea8d46776641eff897030f99c75e8a87062e9cdbcd56eecb3152	["*"]	2026-05-10 16:58:19	\N	2026-05-10 16:58:09	2026-05-10 16:58:19
78	App\\Models\\User	13	auth_token	16f2aba7014364b5afb2b914bcbffa1ac76db5b3c5862fab20a1bea1c36d3d37	["*"]	2026-05-11 14:01:59	\N	2026-05-11 14:01:53	2026-05-11 14:01:59
79	App\\Models\\User	13	auth_token	68864bbcab365309179bd84face8c963e9fa94caa80d5caf2450415e8ee5f278	["*"]	2026-05-11 14:32:16	\N	2026-05-11 14:32:10	2026-05-11 14:32:16
81	App\\Models\\User	13	auth_token	7147a4d9cfed97069ae77958400745fa554d3ca424ca74473a44f6b8272a389f	["*"]	2026-05-11 15:32:27	\N	2026-05-11 15:19:49	2026-05-11 15:32:27
87	App\\Models\\User	13	auth_token	1b0b68493b384e6d4d3f5cc47e90f9c0ea7da8d94c06a0060b8a835bfeae8d1c	["*"]	2026-05-11 16:22:46	\N	2026-05-11 16:14:20	2026-05-11 16:22:46
141	App\\Models\\User	15	auth_token	926a42648a9bf936d9be874c55697b4930d68b6a70982436a6f325cec36d5eca	["*"]	2026-05-15 10:41:12	\N	2026-05-15 10:35:37	2026-05-15 10:41:12
89	App\\Models\\User	13	auth_token	77625d19c0cee4f37c0aa779062c25a0bbbae37bbdd1c48fb2a8c2fc7b5a6077	["*"]	2026-05-12 08:21:28	\N	2026-05-12 08:21:13	2026-05-12 08:21:28
160	App\\Models\\User	14	auth_token	3bf1940e2e4fd09e1be22f91a456cc515267b64db57548c5913f61086b772334	["*"]	2026-05-17 16:46:57	\N	2026-05-17 16:32:10	2026-05-17 16:46:57
136	App\\Models\\User	15	auth_token	f82d197afdba0c477e4695fe9462d0faf461966c13118aed26fcacc5710ac854	["*"]	2026-05-13 20:22:50	\N	2026-05-13 20:14:08	2026-05-13 20:22:50
126	App\\Models\\User	14	auth_token	31a1e1d7bdc764eb4720e98afc44e76052c0b9c71e8600cf6a1172aa4d8a199d	["*"]	2026-05-13 17:39:39	\N	2026-05-13 17:26:18	2026-05-13 17:39:39
115	App\\Models\\User	1	auth_token	3d8969ce858282a73321c4f1f722e30fd05e3be028eb6ec3684f787662ca2ca5	["*"]	2026-05-12 15:12:04	\N	2026-05-12 15:10:48	2026-05-12 15:12:04
127	App\\Models\\User	14	auth_token	b0752bf21fee6630171d3bef99f675f9ddb9f7981c416e0cba416c42aef57332	["*"]	2026-05-13 17:43:27	\N	2026-05-13 17:43:26	2026-05-13 17:43:27
330	App\\Models\\User	15	auth_token	8abd79cb3b51b3ca79af47a092a5ea4f53abb769267315c38e1a52d24d00f7de	["*"]	2026-05-18 22:18:11	\N	2026-05-18 22:15:05	2026-05-18 22:18:11
142	App\\Models\\User	15	auth_token	0f15223fbe10b6c6c940f130b9a510018ad87c7b9b3c93dbde4786d0771dfc2a	["*"]	2026-05-15 11:00:06	\N	2026-05-15 10:52:04	2026-05-15 11:00:06
111	App\\Models\\User	1	auth_token	d0ed370690c5a6cfea3bba2273f10c74407a7d21ca7ade80701ac5e316180135	["*"]	2026-05-12 14:40:12	\N	2026-05-12 14:39:26	2026-05-12 14:40:12
158	App\\Models\\User	14	auth_token	79f312c45ea57ab63051dc8f8e85f8905d5585369445494baad380cff4010497	["*"]	2026-05-17 16:16:38	\N	2026-05-17 16:01:45	2026-05-17 16:16:38
157	App\\Models\\User	14	auth_token	7769fe0dca721f1fcbd4d75c34a45f87085a4cefd906c4a6eab09fb1d2a62b00	["*"]	2026-05-17 15:55:02	\N	2026-05-17 15:44:13	2026-05-17 15:55:02
108	App\\Models\\User	13	auth_token	b4d2b07bf66497fc4222ba683aa6cbc574a0fe5265ed6508da0a48e360edb8a2	["*"]	2026-05-12 09:51:45	\N	2026-05-12 09:47:57	2026-05-12 09:51:45
135	App\\Models\\User	15	auth_token	fa23b7f0661ab8e9632eb313437125f6af0957dfaf8c3a6d1f78752257e60d85	["*"]	2026-05-13 19:45:55	\N	2026-05-13 19:43:37	2026-05-13 19:45:55
153	App\\Models\\User	14	auth_token	6f2b1a5da1aba3bf84b9a8876b2dcd95060d5bedeabaad5fadf43b8c7b1c5b3e	["*"]	2026-05-17 14:54:35	\N	2026-05-17 14:42:02	2026-05-17 14:54:35
140	App\\Models\\User	15	auth_token	147287a71d7292c99d34f6946653196b82a36b955a78e5df52de6b37cb24255c	["*"]	2026-05-14 17:37:49	\N	2026-05-14 17:26:33	2026-05-14 17:37:49
148	App\\Models\\User	14	auth_token	4627aab72586cab266b9fa3a41c9964fdf8e64ad3e9f2cbdfdf3b9e0d0fa5ad3	["*"]	2026-05-16 16:18:08	\N	2026-05-16 16:03:43	2026-05-16 16:18:08
146	App\\Models\\User	15	auth_token	3e5e1fbe206936651976ca71f2124992489e5ded783cdcc9df8ace391e1529aa	["*"]	2026-05-15 17:13:32	\N	2026-05-15 17:09:05	2026-05-15 17:13:32
164	App\\Models\\User	15	auth_token	7f71a64c8b5891b859ee75cb383cfd807e65fcf6240804bd95a665e2982469db	["*"]	2026-05-17 20:53:23	\N	2026-05-17 20:41:42	2026-05-17 20:53:23
178	App\\Models\\User	15	auth_token	e4019ad457beb8098ec4f9a9911f842c092fc1f9db2fb297b202c99d4145d4f0	["*"]	2026-05-17 23:01:06	\N	2026-05-17 22:46:17	2026-05-17 23:01:06
149	App\\Models\\User	14	auth_token	310e1d68f4eb620d87c186c2365381917c549914edc753b410dff35ab3f869e1	["*"]	2026-05-16 16:32:53	\N	2026-05-16 16:20:30	2026-05-16 16:32:53
161	App\\Models\\User	14	auth_token	0c8c5279dd0db9342824db4cbca4d8e77ee6276d58ad3e3a0b4f9a638963109e	["*"]	2026-05-17 17:01:51	\N	2026-05-17 16:47:12	2026-05-17 17:01:51
151	App\\Models\\User	15	auth_token	6d9203d9aa395bbdedd94176fba3600922ad0305127064c66999b794795de4be	["*"]	2026-05-16 16:53:07	\N	2026-05-16 16:51:58	2026-05-16 16:53:07
154	App\\Models\\User	14	auth_token	84cabd7b05625c60301da46680ef44c1cf9db7d4e937f6232852922207d36011	["*"]	2026-05-17 15:22:03	\N	2026-05-17 15:08:01	2026-05-17 15:22:03
163	App\\Models\\User	14	auth_token	b2c5fb4d616df245277c0c1f69809583014c90eeac077876af5370e540d9052e	["*"]	2026-05-17 17:34:49	\N	2026-05-17 17:19:54	2026-05-17 17:34:49
162	App\\Models\\User	14	auth_token	730af5d5e6aefcda505a8446bec22e7d79b839b8d274a08658395abb0196812b	["*"]	2026-05-17 17:15:36	\N	2026-05-17 17:02:14	2026-05-17 17:15:36
171	App\\Models\\User	14	auth_token	31debc3e21ebad1d5778a48f3cb8f0ad171b435b25637c4061be6d7acc79a8f8	["*"]	2026-05-17 21:53:20	\N	2026-05-17 21:48:20	2026-05-17 21:53:20
165	App\\Models\\User	15	auth_token	b864c6a8dd25781da8ee0bb94c9dae85ed53b05c3cf966e25acea473ee7d0f66	["*"]	2026-05-17 21:17:35	\N	2026-05-17 21:02:51	2026-05-17 21:17:35
217	App\\Models\\User	15	auth_token	bcc17de1d86db9b6cdd2865e90a8591108bd06048d41beb700d50ebda39fb3e9	["*"]	2026-05-18 10:24:35	\N	2026-05-18 10:19:04	2026-05-18 10:24:35
177	App\\Models\\User	15	auth_token	80ec1b09df7a59750452b7e78f134249ccb8028580d3d43c209f643d2a855999	["*"]	2026-05-17 22:41:15	\N	2026-05-17 22:31:08	2026-05-17 22:41:15
181	App\\Models\\User	15	auth_token	51510e4ea5b960b0231bdb1f8796700e91464d3e7791c907d582ff58f3a213f0	["*"]	2026-05-17 23:10:08	\N	2026-05-17 23:09:15	2026-05-17 23:10:08
216	App\\Models\\User	15	auth_token	b6b9e195d17d8d166de8db9c5e94f848984e4951f826b9668fdc31a7e47723cd	["*"]	2026-05-18 08:44:03	\N	2026-05-18 08:42:04	2026-05-18 08:44:03
218	App\\Models\\User	15	auth_token	64b166f00ec6f7a56f7f1d16845c560a09471cf15d4829eca067e0b9196d294b	["*"]	2026-05-18 10:52:18	\N	2026-05-18 10:39:15	2026-05-18 10:52:18
220	App\\Models\\User	14	auth_token	e0892734ea2c7908d9abd0267ff7102a75050193ad261fd52c0eeef26d2030aa	["*"]	2026-05-18 11:09:12	\N	2026-05-18 11:02:46	2026-05-18 11:09:12
225	App\\Models\\User	14	auth_token	614953d78a3538318655aad2a7e1235b7d5e231618e7be1c7574fdf4f08a3b81	["*"]	2026-05-18 12:56:34	\N	2026-05-18 12:44:28	2026-05-18 12:56:34
228	App\\Models\\User	1	auth_token	4f2f4ca098588926423ef3ff91271e638529441a3fc73c3fc4d76d3fa8ebfc1e	["*"]	2026-05-18 13:16:46	\N	2026-05-18 13:16:42	2026-05-18 13:16:46
269	App\\Models\\User	15	auth_token	19e2090737dc9998f2754e70dfcd3c6776471dc16d7d8532b30e5c4596e5c7a1	["*"]	2026-05-18 16:02:18	\N	2026-05-18 16:02:05	2026-05-18 16:02:18
272	App\\Models\\User	15	auth_token	5453bf76f004e4be47fb35f20942a429be0aa8e5bca58258e0fb241dc382346f	["*"]	2026-05-18 17:10:24	\N	2026-05-18 17:01:21	2026-05-18 17:10:24
274	App\\Models\\User	15	auth_token	668f9e6c6a7d3a98abffa57ec08edc961febf573a9088660c022de1654b619b2	["*"]	2026-05-18 17:37:20	\N	2026-05-18 17:23:43	2026-05-18 17:37:20
278	App\\Models\\User	15	auth_token	c7bfed2ca4074baac694735a399a5d87c3eea79aff4f4c55a8022d573946fbf8	["*"]	2026-05-18 18:05:54	\N	2026-05-18 17:52:49	2026-05-18 18:05:54
283	App\\Models\\User	1	auth_token	37c2d7e2ad4e4610edbeae64e45d57684ee84609f115aba8034075724405298d	["*"]	2026-05-18 18:28:44	\N	2026-05-18 18:27:58	2026-05-18 18:28:44
317	App\\Models\\User	14	auth_token	6d122c54bc5b61fca3bbf1cd865332306d2e5c88796452e45a5324756cadc1b8	["*"]	2026-05-18 20:54:33	\N	2026-05-18 20:41:46	2026-05-18 20:54:33
338	App\\Models\\User	150	auth_token	60a43e1ff8a99ab942ba2f37ea05172530c7beff85aa2b19bc1eb1f8f880fe5f	["*"]	2026-05-19 09:52:50	\N	2026-05-19 09:51:55	2026-05-19 09:52:50
333	App\\Models\\User	15	auth_token	7fbc4d21233153e8ae247fe37de11d0dce8b8cba2c50ba84c560582dc178421d	["*"]	2026-05-19 08:52:09	\N	2026-05-19 08:37:54	2026-05-19 08:52:09
495	App\\Models\\User	152	auth_token	9621ce3085fb3d6fda9a13927fa53fd03050833342b6939dcb5baf76d4e9a34b	["*"]	2026-05-22 07:12:03	\N	2026-05-22 07:00:46	2026-05-22 07:12:03
496	App\\Models\\User	152	auth_token	285ad22484393adc04626c59df7527493e99437525d9dffe8514e0d92c2a836f	["*"]	2026-05-22 07:22:20	\N	2026-05-22 07:21:37	2026-05-22 07:22:20
334	App\\Models\\User	15	auth_token	e870e001607575c885c3a66605f047c87ed6feca3e3aacfa8939abb5c9136929	["*"]	2026-05-19 09:07:54	\N	2026-05-19 08:52:55	2026-05-19 09:07:54
340	App\\Models\\User	150	auth_token	2b6c9dcc0fe8795c9b24cb12c51619cc2c8c9490968ec5a64bf32bf5ed9dc66b	["*"]	2026-05-19 10:40:58	\N	2026-05-19 10:35:25	2026-05-19 10:40:58
339	App\\Models\\User	150	auth_token	04192fc9d7522dfc76d0c86f25642562e81430921b5901e14f36c93ae1378341	["*"]	2026-05-19 10:23:37	\N	2026-05-19 10:09:14	2026-05-19 10:23:37
343	App\\Models\\User	150	auth_token	5f673d4e0355df947aa2a22be07beb00b3c16fbc345559cdd960728078c7bddf	["*"]	2026-05-19 15:24:29	\N	2026-05-19 15:10:43	2026-05-19 15:24:29
337	App\\Models\\User	150	auth_token	96e849315166e1bfa6e6d5dd9328b46efd29ead89ed66ade0c6b0d014ce433be	["*"]	2026-05-19 09:50:49	\N	2026-05-19 09:36:10	2026-05-19 09:50:49
401	App\\Models\\User	150	auth_token	0b43ef49c2882ad5947d7ed32dde80689ae856175298b80ea90fcfba3f20e73f	["*"]	2026-05-19 19:51:25	\N	2026-05-19 19:51:25	2026-05-19 19:51:25
341	App\\Models\\User	150	auth_token	dc9a192e423fd3eac15a5b581008a5e484df92388035c2aee14e82f8ba0611b1	["*"]	2026-05-19 10:57:39	\N	2026-05-19 10:56:11	2026-05-19 10:57:39
608	App\\Models\\User	458	auth_token	26f6eeb6272a0b5247ef66174cd2a6c2702e6d99e6b38ce8dbdc7b10ab63ed8a	["*"]	2026-05-24 13:36:53	\N	2026-05-24 13:36:41	2026-05-24 13:36:53
342	App\\Models\\User	150	auth_token	ad693e563b41df2e71d7667abc780756f20834de28ad7cb4e832cab537739347	["*"]	2026-05-19 11:16:09	\N	2026-05-19 11:16:04	2026-05-19 11:16:09
\.


--
-- Data for Name: phien_ban_ctdt_hoc_phans; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.phien_ban_ctdt_hoc_phans (id, phien_ban_ctdt_id, hoc_phan_id, nhom_hoc_phan_id, vai_tro, hoc_ky_goi_y, ap_dung_cho, chuyen_nganh_id, created_at, updated_at) FROM stdin;
42	1	42	7	bat_buoc	4	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
43	1	43	8	tu_chon	4	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
44	1	44	8	tu_chon	4	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
45	1	45	8	tu_chon	4	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
46	1	46	8	tu_chon	4	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
47	1	47	9	bat_buoc	4	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
48	1	48	9	bat_buoc	6	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
49	1	49	9	bat_buoc	5	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
50	1	50	9	bat_buoc	7	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
51	1	51	10	bat_buoc	5	specialization	1	2026-06-01 15:26:46	2026-06-01 15:26:46
52	1	52	10	bat_buoc	6	specialization	1	2026-06-01 15:26:46	2026-06-01 15:26:46
53	1	53	10	bat_buoc	6	specialization	1	2026-06-01 15:26:46	2026-06-01 15:26:46
54	1	54	10	bat_buoc	6	specialization	1	2026-06-01 15:26:46	2026-06-01 15:26:46
55	1	55	10	bat_buoc	7	specialization	1	2026-06-01 15:26:46	2026-06-01 15:26:46
56	1	56	10	bat_buoc	7	specialization	1	2026-06-01 15:26:46	2026-06-01 15:26:46
58	1	51	11	bat_buoc	5	specialization	2	2026-06-01 15:26:46	2026-06-01 15:26:46
59	1	52	11	bat_buoc	6	specialization	2	2026-06-01 15:26:46	2026-06-01 15:26:46
60	1	58	11	bat_buoc	6	specialization	2	2026-06-01 15:26:46	2026-06-01 15:26:46
61	1	59	11	bat_buoc	6	specialization	2	2026-06-01 15:26:46	2026-06-01 15:26:46
62	1	60	11	bat_buoc	7	specialization	2	2026-06-01 15:26:46	2026-06-01 15:26:46
63	1	56	11	bat_buoc	7	specialization	2	2026-06-01 15:26:46	2026-06-01 15:26:46
64	1	61	11	bat_buoc	7	specialization	2	2026-06-01 15:26:46	2026-06-01 15:26:46
65	1	62	12	bat_buoc	5	specialization	3	2026-06-01 15:26:46	2026-06-01 15:26:46
66	1	63	12	bat_buoc	6	specialization	3	2026-06-01 15:26:46	2026-06-01 15:26:46
67	1	64	12	bat_buoc	6	specialization	3	2026-06-01 15:26:46	2026-06-01 15:26:46
68	1	65	12	bat_buoc	6	specialization	3	2026-06-01 15:26:46	2026-06-01 15:26:46
69	1	66	12	bat_buoc	7	specialization	3	2026-06-01 15:26:46	2026-06-01 15:26:46
70	1	67	12	bat_buoc	7	specialization	3	2026-06-01 15:26:46	2026-06-01 15:26:46
71	1	68	12	bat_buoc	7	specialization	3	2026-06-01 15:26:46	2026-06-01 15:26:46
72	1	69	13	tu_chon	5	specialization	1	2026-06-01 15:26:46	2026-06-01 15:26:46
73	1	70	13	tu_chon	5	specialization	1	2026-06-01 15:26:46	2026-06-01 15:26:46
74	1	71	13	tu_chon	6	specialization	1	2026-06-01 15:26:46	2026-06-01 15:26:46
75	1	72	13	tu_chon	6	specialization	1	2026-06-01 15:26:46	2026-06-01 15:26:46
76	1	73	13	tu_chon	7	specialization	1	2026-06-01 15:26:46	2026-06-01 15:26:46
77	1	74	13	tu_chon	5	specialization	1	2026-06-01 15:26:46	2026-06-01 15:26:46
2	1	2	1	bat_buoc	2	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
3	1	3	1	bat_buoc	3	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
4	1	4	1	bat_buoc	5	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
5	1	5	1	bat_buoc	4	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
6	1	6	1	bat_buoc	1	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
7	1	7	1	bat_buoc	2	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
8	1	8	1	bat_buoc	3	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
9	1	9	2	tu_chon	3	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
10	1	10	2	tu_chon	3	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
12	1	12	3	bat_buoc	1	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
13	1	13	3	bat_buoc	2	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
14	1	14	3	bat_buoc	4	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
15	1	15	3	bat_buoc	1	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
16	1	16	3	bat_buoc	3	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
17	1	17	3	bat_buoc	3	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
18	1	18	4	bat_buoc	1	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
19	1	19	4	bat_buoc	2	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
20	1	20	5	bat_buoc	\N	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
21	1	21	5	bat_buoc	\N	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
22	1	22	5	bat_buoc	\N	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
23	1	23	5	bat_buoc	\N	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
24	1	24	5	bat_buoc	1	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
25	1	25	6	tu_chon	2	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
26	1	26	6	tu_chon	2	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
27	1	27	6	tu_chon	2	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
28	1	28	6	tu_chon	2	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
29	1	29	6	tu_chon	2	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
30	1	30	6	tu_chon	2	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
31	1	31	7	bat_buoc	1	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
32	1	32	7	bat_buoc	2	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
33	1	33	7	bat_buoc	3	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
34	1	34	7	bat_buoc	3	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
35	1	35	7	bat_buoc	3	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
37	1	37	7	bat_buoc	5	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
38	1	38	7	bat_buoc	2	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
39	1	39	7	bat_buoc	2	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
40	1	40	7	bat_buoc	4	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
41	1	41	7	bat_buoc	4	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
80	1	69	14	tu_chon	5	specialization	2	2026-06-01 15:26:47	2026-06-01 15:26:47
81	1	70	14	tu_chon	5	specialization	2	2026-06-01 15:26:47	2026-06-01 15:26:47
101	1	93	20	tu_chon	1	all	\N	2026-05-11 14:00:35	2026-05-11 14:00:35
102	1	94	20	tu_chon	1	all	\N	2026-05-11 14:00:35	2026-05-11 14:00:35
103	1	95	20	tu_chon	2	all	\N	2026-05-11 14:00:35	2026-05-11 14:00:35
82	1	77	14	tu_chon	6	specialization	2	2026-06-01 15:26:47	2026-06-01 15:26:47
83	1	78	14	tu_chon	6	specialization	2	2026-06-01 15:26:47	2026-06-01 15:26:47
84	1	76	14	tu_chon	7	specialization	2	2026-06-01 15:26:47	2026-06-01 15:26:47
85	1	79	14	tu_chon	7	specialization	2	2026-06-01 15:26:47	2026-06-01 15:26:47
86	1	80	15	tu_chon	5	specialization	3	2026-06-01 15:26:47	2026-06-01 15:26:47
87	1	81	15	tu_chon	5	specialization	3	2026-06-01 15:26:47	2026-06-01 15:26:47
88	1	82	15	tu_chon	6	specialization	3	2026-06-01 15:26:47	2026-06-01 15:26:47
89	1	83	15	tu_chon	6	specialization	3	2026-06-01 15:26:47	2026-06-01 15:26:47
90	1	72	15	tu_chon	7	specialization	3	2026-06-01 15:26:47	2026-06-01 15:26:47
91	1	84	15	tu_chon	7	specialization	3	2026-06-01 15:26:47	2026-06-01 15:26:47
92	1	85	15	tu_chon	7	specialization	3	2026-06-01 15:26:47	2026-06-01 15:26:47
93	1	86	16	tu_chon	8	all	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
94	1	87	16	tu_chon	8	all	\N	2026-06-01 15:26:47	2026-06-01 15:26:47
95	1	88	17	tu_chon	8	specialization	1	2026-06-01 15:26:47	2026-06-01 15:26:47
96	1	89	17	tu_chon	8	specialization	1	2026-06-01 15:26:47	2026-06-01 15:26:47
97	1	88	18	tu_chon	8	specialization	2	2026-06-01 15:26:47	2026-06-01 15:26:47
98	1	90	18	tu_chon	8	specialization	2	2026-06-01 15:26:47	2026-06-01 15:26:47
99	1	91	19	tu_chon	8	specialization	3	2026-06-01 15:26:47	2026-06-01 15:26:47
100	1	92	19	tu_chon	8	specialization	3	2026-06-01 15:26:47	2026-06-01 15:26:47
104	2	1	21	bat_buoc	1	all	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
105	2	2	21	bat_buoc	2	all	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
106	2	3	21	bat_buoc	3	all	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
107	2	4	21	bat_buoc	5	all	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
108	2	5	21	bat_buoc	4	all	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
109	2	6	21	bat_buoc	1	all	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
110	2	7	21	bat_buoc	4	all	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
111	2	8	21	bat_buoc	5	all	\N	2026-06-01 15:26:48	2026-06-01 15:26:48
112	2	9	22	tu_chon	3	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
113	2	96	22	tu_chon	3	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
114	2	12	23	bat_buoc	1	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
115	2	14	23	bat_buoc	3	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
116	2	15	23	bat_buoc	1	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
117	2	18	24	bat_buoc	1	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
118	2	19	24	bat_buoc	2	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
119	2	20	25	bat_buoc	1	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
120	2	21	25	bat_buoc	\N	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
121	2	22	25	bat_buoc	\N	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
122	2	23	25	bat_buoc	\N	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
123	2	24	25	bat_buoc	1	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
124	2	25	26	tu_chon	2	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
125	2	26	26	tu_chon	2	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
126	2	27	26	tu_chon	2	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
127	2	28	26	tu_chon	3	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
128	2	29	26	tu_chon	3	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
129	2	30	26	tu_chon	3	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
130	2	97	27	bat_buoc	1	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
131	2	98	27	bat_buoc	3	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
132	2	35	27	bat_buoc	2	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
133	2	99	27	bat_buoc	2	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
134	2	100	27	bat_buoc	3	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
135	2	101	27	bat_buoc	4	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
137	2	103	27	bat_buoc	4	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
138	2	104	27	bat_buoc	5	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
139	2	105	27	bat_buoc	2	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
140	2	106	27	bat_buoc	5	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
141	2	107	27	bat_buoc	6	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
142	2	108	27	bat_buoc	3	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
143	2	109	27	bat_buoc	5	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
144	2	110	28	tu_chon	3	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
145	2	111	28	tu_chon	3	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
146	2	53	28	tu_chon	4	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
147	2	112	28	tu_chon	4	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
148	2	47	29	bat_buoc	5	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
149	2	113	29	bat_buoc	6	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
150	2	77	29	bat_buoc	6	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
11	1	11	2	tu_chon	3	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
36	1	36	7	bat_buoc	5	all	\N	2026-06-01 15:26:46	2026-06-01 15:26:46
78	1	75	13	tu_chon	7	specialization	1	2026-06-01 15:26:47	2026-06-01 15:26:47
79	1	76	13	tu_chon	7	specialization	1	2026-06-01 15:26:47	2026-06-01 15:26:47
1	1	1	1	bat_buoc	1	all	\N	2026-06-01 15:26:45	2026-06-01 15:26:45
57	1	57	10	bat_buoc	7	specialization	1	2026-06-01 15:26:46	2026-06-01 15:26:46
136	2	102	27	bat_buoc	4	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
151	2	58	29	bat_buoc	7	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
152	2	114	29	bat_buoc	6	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
153	2	115	29	bat_buoc	7	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
154	2	116	29	bat_buoc	7	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
155	2	59	29	bat_buoc	7	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
156	2	117	29	bat_buoc	7	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
157	2	118	30	tu_chon	5	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
158	2	55	30	tu_chon	6	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
159	2	119	30	tu_chon	5	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
160	2	120	30	tu_chon	6	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
161	2	121	31	tu_chon	8	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
162	2	122	31	tu_chon	8	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
163	2	87	31	tu_chon	8	all	\N	2026-06-01 15:26:49	2026-06-01 15:26:49
\.


--
-- Data for Name: phien_ban_ctdts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.phien_ban_ctdts (id, chuong_trinh_dao_tao_id, version_no, hieu_luc_tu, hieu_luc_den, trang_thai, ghi_chu, created_at, updated_at) FROM stdin;
1	1	1	2023-09-01	\N	published	Phiên bản CTĐT đang áp dụng cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
2	2	1	2023-09-01	\N	published	Phiên bản CTĐT đang áp dụng cho sinh viên K65 ngành Hệ thống thông tin quản lý.	2026-06-01 15:26:48	2026-06-01 15:26:48
\.


--
-- Data for Name: phong_hocs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.phong_hocs (id, giang_duong_id, ma_phong, created_at, updated_at) FROM stdin;
1	2	G2.101	2026-05-16 16:51:17	2026-05-16 16:51:17
2	4	G6.101	2026-05-17 17:21:52	2026-05-17 17:21:52
3	4	G6.102	2026-05-17 17:22:11	2026-05-17 17:22:11
4	4	G6.103	2026-05-17 17:22:56	2026-05-17 17:22:56
5	4	G6.104	2026-05-17 17:23:23	2026-05-17 17:23:23
6	4	G6.201	2026-05-17 17:23:38	2026-05-17 17:23:38
7	4	G6.202	2026-05-17 17:23:47	2026-05-17 17:23:47
8	4	G6.203	2026-05-17 17:23:56	2026-05-17 17:23:56
9	4	G6.204	2026-05-17 17:24:08	2026-05-17 17:24:08
10	4	G6.301	2026-05-17 17:24:24	2026-05-17 17:24:24
11	4	G6.302	2026-05-17 17:24:36	2026-05-17 17:24:36
12	4	G6.303	2026-05-17 17:24:47	2026-05-17 17:24:47
13	4	G6.304	2026-05-17 17:25:01	2026-05-17 17:25:01
14	5	G7.101	2026-05-17 17:25:13	2026-05-17 17:25:13
15	5	G7.102	2026-05-17 17:25:26	2026-05-17 17:25:26
16	5	G7.201	2026-05-17 17:25:41	2026-05-17 17:25:41
17	5	G7.202	2026-05-17 17:25:51	2026-05-17 17:25:51
18	5	G7.203	2026-05-17 17:26:03	2026-05-17 17:26:03
19	5	G7.204	2026-05-17 17:26:15	2026-05-17 17:26:15
20	5	G7.205	2026-05-17 17:26:27	2026-05-17 17:26:27
21	5	G7.301	2026-05-17 17:26:37	2026-05-17 17:26:37
22	5	G7.302	2026-05-17 17:26:47	2026-05-17 17:26:47
23	5	G7.303	2026-05-17 17:27:00	2026-05-17 17:27:00
24	5	G7.304	2026-05-17 17:27:08	2026-05-17 17:27:08
25	5	G7.305	2026-05-17 17:27:15	2026-05-17 17:27:15
26	5	G7.401	2026-05-17 17:27:29	2026-05-17 17:27:29
27	5	G7.402	2026-05-17 17:27:37	2026-05-17 17:27:37
28	5	G7.403	2026-05-17 17:27:49	2026-05-17 17:27:49
29	5	G7.404	2026-05-17 17:27:58	2026-05-17 17:27:58
30	5	G7.405	2026-05-17 17:28:06	2026-05-17 17:28:06
31	5	G7.501	2026-05-17 17:28:20	2026-05-17 17:28:20
32	5	G7.502	2026-05-17 17:28:28	2026-05-17 17:28:28
33	5	G7.503	2026-05-17 17:28:36	2026-05-17 17:28:36
34	5	G7.504	2026-05-17 17:28:44	2026-05-17 17:28:44
35	5	G7.505	2026-05-17 17:28:56	2026-05-17 17:28:56
36	6	G5.101	2026-05-17 17:29:24	2026-05-17 17:29:24
38	6	G5.102	2026-05-17 17:29:39	2026-05-17 17:34:11
39	6	G5.103	2026-05-17 17:34:26	2026-05-17 17:34:26
41	6	G5.105	2026-05-17 17:34:48	2026-05-17 17:34:48
40	6	G5.104	2026-05-17 17:34:35	2026-05-17 21:29:03
42	6	G5.201	2026-05-17 21:29:21	2026-05-17 21:29:21
43	6	G5.202	2026-05-17 21:29:35	2026-05-17 21:29:35
44	6	G5.203	2026-05-17 21:29:43	2026-05-17 21:29:48
45	6	G5.204	2026-05-17 21:29:57	2026-05-17 21:29:57
46	6	G5.205	2026-05-17 21:30:04	2026-05-17 21:30:04
47	7	G4.101	2026-05-17 21:30:26	2026-05-17 21:30:26
50	7	G4.104	2026-05-17 21:30:54	2026-05-17 21:30:54
48	7	G4.102	2026-05-17 21:30:35	2026-05-17 21:31:02
49	7	G4.103	2026-05-17 21:30:44	2026-05-17 21:31:06
51	7	G4.105	2026-05-17 21:31:18	2026-05-17 21:31:18
52	9	NDN.707	2026-05-17 21:32:02	2026-05-17 21:32:02
53	9	LAB.TA1	2026-05-17 21:33:23	2026-05-17 21:33:23
54	9	LAB.TA2	2026-05-17 21:33:39	2026-05-17 21:33:39
55	9	LAB.TA3	2026-05-17 21:34:11	2026-05-17 21:34:11
56	9	LAB.TA4	2026-05-17 21:34:40	2026-05-17 21:34:40
57	9	NDN.401	2026-05-17 21:34:53	2026-05-17 21:34:53
58	2	G2.102	2026-05-17 21:48:41	2026-05-17 21:48:41
88	3	G3.201	2026-05-17 22:08:29	2026-05-17 22:08:29
89	3	G3.202	2026-05-17 22:08:43	2026-05-17 22:08:43
60	2	G2.104	2026-05-17 21:49:13	2026-05-17 21:49:13
61	2	G2.105	2026-05-17 21:49:23	2026-05-17 21:49:23
62	2	G2.106	2026-05-17 21:49:30	2026-05-17 21:49:30
63	2	G2.201	2026-05-17 21:49:44	2026-05-17 21:49:44
64	2	G2.202	2026-05-17 21:50:10	2026-05-17 21:50:10
59	2	G2.103	2026-05-17 21:48:50	2026-05-17 21:50:24
65	2	G2.203	2026-05-17 21:50:38	2026-05-17 21:50:38
66	2	G2.204	2026-05-17 21:50:44	2026-05-17 21:50:44
67	2	G2.301	2026-05-17 21:50:51	2026-05-17 21:51:26
68	2	G2.302	2026-05-17 21:51:38	2026-05-17 21:51:38
69	2	G2.303	2026-05-17 21:51:45	2026-05-17 21:51:45
70	2	G2.401	2026-05-17 21:51:53	2026-05-17 21:51:53
71	2	G2.402	2026-05-17 21:52:00	2026-05-17 21:52:00
72	2	G2.403	2026-05-17 21:52:06	2026-05-17 21:52:06
73	2	G2.404	2026-05-17 21:52:13	2026-05-17 21:52:13
74	2	G2.501	2026-05-17 21:52:20	2026-05-17 21:52:20
75	2	G2.502	2026-05-17 21:52:28	2026-05-17 21:52:28
76	2	G2.503	2026-05-17 21:52:40	2026-05-17 21:52:40
77	2	G2.504	2026-05-17 21:52:47	2026-05-17 21:52:47
78	3	G3.101	2026-05-17 21:52:58	2026-05-17 21:52:58
79	3	G3.102	2026-05-17 21:53:12	2026-05-17 21:53:12
80	3	G3.103	2026-05-17 21:53:20	2026-05-17 21:53:20
81	3	G3.501	2026-05-17 22:05:55	2026-05-17 22:05:55
82	3	G3.401	2026-05-17 22:06:07	2026-05-17 22:06:07
83	3	G3.402	2026-05-17 22:06:25	2026-05-17 22:06:25
84	3	G3.104	2026-05-17 22:06:44	2026-05-17 22:06:44
85	3	G3.301	2026-05-17 22:07:55	2026-05-17 22:07:55
86	3	G3.302	2026-05-17 22:08:02	2026-05-17 22:08:02
87	3	G3.303	2026-05-17 22:08:10	2026-05-17 22:08:10
91	3	G3.204	2026-05-17 22:09:06	2026-05-17 22:09:06
92	3	G3.205	2026-05-17 22:09:14	2026-05-17 22:09:14
90	3	G3.203	2026-05-17 22:08:55	2026-05-17 22:10:04
93	3	G3.206	2026-05-17 22:10:20	2026-05-17 22:10:20
94	8	G8.101	2026-05-17 23:06:02	2026-05-17 23:06:02
95	8	G8.102	2026-05-17 23:06:20	2026-05-17 23:06:20
97	8	G8.104	2026-05-17 23:06:47	2026-05-17 23:07:52
96	8	G8.103	2026-05-17 23:06:31	2026-05-17 23:08:01
98	8	G8.105	2026-05-17 23:08:22	2026-05-17 23:08:22
99	8	G8.201	2026-05-17 23:08:34	2026-05-17 23:08:34
100	8	G8.202	2026-05-17 23:08:42	2026-05-17 23:08:42
101	8	G8.203	2026-05-17 23:08:53	2026-05-17 23:08:53
102	8	G8.204	2026-05-17 23:09:01	2026-05-17 23:09:01
103	8	G8.205	2026-05-17 23:09:08	2026-05-17 23:09:08
128	10	C1	2026-05-23 17:19:31	2026-05-23 17:19:31
129	10	C2	2026-05-23 17:19:38	2026-05-23 17:19:38
130	10	C3	2026-05-23 17:19:55	2026-05-23 17:19:55
131	10	C4	2026-05-23 17:20:05	2026-05-23 17:20:05
132	9	NDN.101	2026-05-28 16:04:19	2026-05-28 16:04:19
133	9	NDN.102	2026-05-28 16:10:34	2026-05-28 16:10:34
\.


--
-- Data for Name: provinces; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.provinces (id, name, code, created_at, updated_at) FROM stdin;
1	Thành phố Hà Nội	01	2026-06-01 15:26:50	2026-06-01 15:26:50
2	Tỉnh Cao Bằng	04	2026-06-01 15:26:50	2026-06-01 15:26:50
3	Tỉnh Tuyên Quang	08	2026-06-01 15:26:50	2026-06-01 15:26:50
4	Tỉnh Điện Biên	11	2026-06-01 15:26:50	2026-06-01 15:26:50
5	Tỉnh Lai Châu	12	2026-06-01 15:26:50	2026-06-01 15:26:50
6	Tỉnh Sơn La	14	2026-06-01 15:26:50	2026-06-01 15:26:50
7	Tỉnh Lào Cai	15	2026-06-01 15:26:50	2026-06-01 15:26:50
8	Tỉnh Thái Nguyên	19	2026-06-01 15:26:50	2026-06-01 15:26:50
9	Tỉnh Lạng Sơn	20	2026-06-01 15:26:50	2026-06-01 15:26:50
10	Tỉnh Quảng Ninh	22	2026-06-01 15:26:50	2026-06-01 15:26:50
11	Tỉnh Bắc Ninh	24	2026-06-01 15:26:50	2026-06-01 15:26:50
12	Tỉnh Phú Thọ	25	2026-06-01 15:26:50	2026-06-01 15:26:50
13	Thành phố Hải Phòng	31	2026-06-01 15:26:50	2026-06-01 15:26:50
14	Tỉnh Hưng Yên	33	2026-06-01 15:26:50	2026-06-01 15:26:50
15	Tỉnh Ninh Bình	37	2026-06-01 15:26:50	2026-06-01 15:26:50
16	Tỉnh Thanh Hóa	38	2026-06-01 15:26:50	2026-06-01 15:26:50
17	Tỉnh Nghệ An	40	2026-06-01 15:26:50	2026-06-01 15:26:50
18	Tỉnh Hà Tĩnh	42	2026-06-01 15:26:50	2026-06-01 15:26:50
19	Tỉnh Quảng Trị	44	2026-06-01 15:26:50	2026-06-01 15:26:50
20	Thành phố Huế	46	2026-06-01 15:26:50	2026-06-01 15:26:50
21	Thành phố Đà Nẵng	48	2026-06-01 15:26:50	2026-06-01 15:26:50
22	Tỉnh Quảng Ngãi	51	2026-06-01 15:26:50	2026-06-01 15:26:50
23	Tỉnh Gia Lai	52	2026-06-01 15:26:50	2026-06-01 15:26:50
24	Tỉnh Khánh Hòa	56	2026-06-01 15:26:50	2026-06-01 15:26:50
25	Tỉnh Đắk Lắk	66	2026-06-01 15:26:50	2026-06-01 15:26:50
26	Tỉnh Lâm Đồng	68	2026-06-01 15:26:50	2026-06-01 15:26:50
27	Thành phố Đồng Nai	75	2026-06-01 15:26:50	2026-06-01 15:26:50
28	Thành phố Hồ Chí Minh	79	2026-06-01 15:26:50	2026-06-01 15:26:50
29	Tỉnh Tây Ninh	80	2026-06-01 15:26:50	2026-06-01 15:26:50
30	Tỉnh Đồng Tháp	82	2026-06-01 15:26:50	2026-06-01 15:26:50
31	Tỉnh Vĩnh Long	86	2026-06-01 15:26:50	2026-06-01 15:26:50
32	Tỉnh An Giang	91	2026-06-01 15:26:50	2026-06-01 15:26:50
33	Thành phố Cần Thơ	92	2026-06-01 15:26:50	2026-06-01 15:26:50
34	Tỉnh Cà Mau	96	2026-06-01 15:26:50	2026-06-01 15:26:50
\.


--
-- Data for Name: quan_lys; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.quan_lys (id, ten_nguoi_quan_ly, email, chuc_vu, que_quan, ngay_sinh, so_dien_thoai, ton_giao, dan_toc, don_vi_id, created_at, updated_at, user_id) FROM stdin;
4	Phạm Thị Thu Thúy	\N	\N	\N	\N	\N	\N	\N	1	2026-05-25 16:58:10	2026-05-25 16:58:10	pttthuy
6	Quan ly bcthanh	bcthanh@ntu.edu.vn	\N	\N	\N	\N	\N	\N	1	2026-05-29 16:19:20	2026-06-01 15:26:43	bcthanh
\.


--
-- Data for Name: role_permissions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.role_permissions (id, role_id, permission_id) FROM stdin;
1	1	1
2	1	2
3	1	3
8	5	1
9	5	2
10	5	3
15	5	8
18	5	11
19	1	12
20	1	13
21	1	14
22	1	15
23	1	16
24	1	17
25	1	18
26	2	19
27	2	20
28	2	21
30	3	27
31	3	28
32	3	29
33	3	30
34	3	31
35	3	32
36	3	33
37	4	23
38	4	24
39	4	25
40	4	26
41	5	12
42	5	13
43	5	14
44	5	15
45	5	16
46	5	17
47	5	18
48	5	19
49	5	20
50	5	21
51	5	22
52	5	23
53	5	24
54	5	25
55	5	26
56	5	27
57	5	28
58	5	29
59	5	30
60	5	31
61	5	32
62	5	33
63	5	34
64	5	35
65	5	36
66	5	37
67	5	38
68	5	39
69	5	40
70	5	41
71	5	42
72	3	44
74	3	36
75	3	38
76	2	22
\.


--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.roles (id, code, name, description, created_at, updated_at) FROM stdin;
1	student	Sinh vien	\N	2026-03-29 09:43:15	2026-03-29 14:38:30
2	lecturer	Giang vien	\N	2026-03-29 09:43:15	2026-03-29 14:38:31
3	training_officer	Chuyen vien phong Dao tao	\N	2026-03-29 09:43:15	2026-03-29 14:38:31
4	manager	Truong/Pho khoa	\N	2026-03-29 09:43:15	2026-03-29 14:38:31
5	admin	Quan tri he thong	\N	2026-03-29 09:43:15	2026-03-29 14:38:31
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.sessions (id, user_id, ip_address, user_agent, payload, last_activity) FROM stdin;
\.


--
-- Data for Name: sinh_vien_chuong_trinhs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.sinh_vien_chuong_trinhs (id, sinh_vien_id, phien_ban_ctdt_id, ngay_ap_dung, locked, ghi_chu, created_at, updated_at) FROM stdin;
16	52	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
17	53	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
18	54	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
19	55	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
20	56	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
21	57	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
22	58	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
23	59	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
24	60	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
25	61	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
26	62	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
27	63	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
28	64	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
30	66	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
31	67	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
32	68	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
33	69	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
34	70	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
35	71	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
36	72	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
37	73	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
38	74	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
39	75	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
40	76	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
41	77	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
42	78	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
43	79	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
44	80	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
45	81	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
46	82	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
47	83	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
48	84	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
49	85	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
50	86	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
51	87	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
52	88	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
53	89	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
54	90	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
55	91	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
56	92	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
57	93	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
58	94	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
59	95	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
61	97	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
62	98	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
63	99	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
64	100	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
65	101	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
66	102	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
67	103	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
68	104	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
69	105	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
70	106	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
71	107	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
8	42	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
9	43	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
10	44	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
11	46	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
12	47	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
13	48	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
14	50	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
15	51	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
81	117	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
82	118	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
83	119	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
84	120	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
85	121	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
86	122	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
87	123	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
88	124	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
89	125	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
90	126	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
91	127	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
92	128	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
93	129	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
94	130	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
95	131	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
96	132	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
97	133	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
98	134	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
99	135	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
101	137	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
102	138	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
103	139	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
104	140	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
105	141	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
106	142	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
107	143	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
108	144	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
109	145	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
110	146	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
111	147	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
112	148	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
113	149	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
114	150	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
115	151	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
116	152	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
117	153	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
118	154	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
119	155	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
120	156	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
121	157	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
122	158	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
123	159	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
124	160	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
125	161	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
126	162	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
127	163	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
128	164	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
129	165	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
130	166	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
132	168	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
133	169	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
134	170	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
135	171	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
136	172	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
73	109	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
74	110	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
75	111	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
76	112	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
77	113	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
78	114	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
79	115	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
80	116	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
146	182	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
147	183	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
148	184	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
149	185	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
150	186	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
151	187	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
152	188	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
153	189	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
154	190	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
155	191	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
156	192	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
157	193	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
158	194	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
159	195	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
160	196	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
161	197	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
162	198	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
163	199	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
164	200	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
166	202	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
167	203	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
168	204	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
169	205	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
170	206	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
171	207	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
172	208	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
173	209	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
174	210	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
175	211	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
176	212	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
177	213	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
178	214	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
179	215	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
180	216	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
181	217	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
182	218	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
183	219	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
184	220	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
185	221	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
186	222	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
187	223	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
188	224	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
189	225	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
190	226	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
191	227	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
192	228	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
193	229	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
194	230	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
195	231	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
197	233	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
198	234	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
199	235	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
200	236	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
201	237	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
138	174	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
139	175	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
140	176	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
141	177	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
142	178	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
143	179	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
144	180	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
145	181	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
206	242	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
207	243	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
208	244	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
209	245	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
210	246	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
211	247	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
212	248	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
213	249	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
214	250	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
215	251	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
216	252	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
217	253	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
218	254	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
219	255	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
220	256	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
221	257	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
231	267	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
100	136	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
131	167	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
137	173	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
165	201	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
196	232	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
202	238	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
203	239	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
204	240	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
205	241	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
222	258	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
223	259	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
224	260	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
225	261	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
226	262	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:45	2026-06-01 15:26:45
227	263	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
228	264	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
229	265	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
230	266	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
232	268	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
233	269	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
234	270	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
235	271	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
236	272	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
237	273	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
238	274	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
239	275	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
240	276	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
241	277	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
242	278	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
243	279	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
244	280	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
245	281	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
246	282	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
247	283	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
248	284	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
249	285	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
250	286	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
251	287	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
253	289	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
254	290	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
255	291	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
7	41	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
29	65	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
60	96	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
72	108	1	2023-09-01	t	Tự động gán CTĐT CNTT cho sinh viên K65.	2026-06-01 15:26:44	2026-06-01 15:26:44
252	288	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
256	292	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
257	293	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
258	294	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
259	295	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
260	296	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
261	297	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
262	298	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
263	299	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
264	300	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
265	301	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
266	302	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
267	303	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
268	304	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
269	305	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
273	309	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
274	310	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
275	311	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
276	312	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
277	313	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
278	314	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
279	315	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
280	316	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
281	317	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
282	318	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
283	319	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
284	320	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
285	321	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
270	306	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
271	307	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
272	308	2	2023-09-01	t	Tự động gán CTĐT HTTTQL cho sinh viên K65.	2026-06-01 15:26:48	2026-06-01 15:26:48
\.


--
-- Data for Name: sinh_viens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.sinh_viens (id, anh, ten_sinh_vien, ngay_sinh, email, so_dien_thoai, ma_lop, nganh_dao_tao_id, don_vi_id, he_dao_tao, so_cccd, ngay_cap_cccd, noi_cap_cccd, que_quan, dan_toc, ton_giao, dia_chi_lien_lac, so_dien_thoai_gia_dinh, ho_ten_cha, ho_ten_me, ngay_sinh_cha, ngay_sinh_me, que_quan_cha, que_quan_me, nghe_nghiep_cha, nghe_nghiep_me, created_at, updated_at, user_id, gioi_tinh, noi_sinh, ten_don_vi, ten_nganh_hoc, ho_khau_tinh_thanh_pho, ho_khau_quan_huyen, que_quan_tinh_thanh_pho, que_quan_quan_huyen, lop_id, nam_nhap_hoc, khoa_hoc) FROM stdin;
98	\N	Huỳnh Thanh Hiếu	2005-06-27	hieu.hth.65cntt@ntu.edu.vn	0900001961	65.CNTT-1	1	1	Đại học Chính quy	079065130053	2022-09-04	Bộ Công An	Ninh Thuận	Kinh	Không	Phan Rang - Tháp Chàm, Ninh Thuận	0800002809	Huỳnh Văn Thành	Võ Thị Hà	1975-01-27	1978-02-27	Ninh Thuận	Ninh Thuận	Kỹ sư	Lao động tự do	2026-05-22 18:46:55	2026-05-22 18:57:25	65130053	Nam	Ninh Thuận	Khoa Công nghệ thông tin	Công nghệ thông tin	Ninh Thuận	Phan Rang - Tháp Chàm	Ninh Thuận	Phan Rang - Tháp Chàm	2	2023	2023-2027
46	\N	Trần Tấn An	2005-06-05	an.tt.65cntt@ntu.edu.vn	\N	65.CNTT-2	1	1	Đại học Chính quy	056121489646	2026-05-20	Bộ Công An	\N	Kinh	Không	Lương Định Của	\N	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-22 18:03:10	2026-05-22 18:03:10	65130002	Nam	Tỉnh Thanh Hóa	Khoa Công nghệ thông tin	Công nghệ thông tin	Tỉnh Khánh Hòa	Phường Tây Nha Trang	Tỉnh Thanh Hóa	Phường Quang Trung	1	2023	2023-2027
47	\N	Nguyễn Trường An	2005-03-03	an.nt.65cntt@ntu.edu.vn	\N	65.CNTT-1	1	1	Đại học Chính quy	056315468461	2025-02-28	Bộ Công An	\N	Kinh	Không	Ngọc Hiệp	\N	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-22 18:04:54	2026-05-22 18:04:54	65130003	Nam	Tỉnh Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Tỉnh Khánh Hòa	Phường Tây Nha Trang	Thành phố Hải Phòng	Phường Chí Linh	2	2023	2023-2027
48	\N	Trần Thiên An	2005-02-03	an.tth.65cntt@ntu.edu.vn	\N	65.CNTT-2	1	1	Đại học Chính quy	056154684813	2021-08-05	Bộ Công An	\N	Kinh	Không	Hùng Vương	\N	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-22 18:08:57	2026-05-22 18:08:57	65130004	Nữ	Tỉnh Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Tỉnh Khánh Hòa	Phường Phan Rang	Tỉnh Khánh Hòa	Phường Phan Rang	1	2023	2023-2027
100	\N	Đặng Đình Khánh	2005-08-02	khanh.ddi.65cntt@ntu.edu.vn	0900002035	65.CNTT-1	1	1	Đại học Chính quy	079065130055	2022-11-06	Bộ Công An	Quảng Ngãi	Kinh	Không	Quảng Ngãi, Quảng Ngãi	0800002915	Vũ Văn Trí	Bùi Thị Hoa	1975-01-02	1978-02-02	Quảng Ngãi	Quảng Ngãi	Lao động tự do	Nông dân	2026-05-22 18:46:55	2026-05-22 18:57:25	65130055	Nam	Quảng Ngãi	Khoa Công nghệ thông tin	Công nghệ thông tin	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	2	2023	2023-2027
102	\N	Ngô Bảo Minh	2005-10-04	minh.nba.65cntt@ntu.edu.vn	0900002109	65.CNTT-1	1	1	Đại học Chính quy	079065130057	2022-01-08	Bộ Công An	Phú Yên	Kinh	Không	Tuy Hòa, Phú Yên	0800003021	Đặng Văn Việt	Hồ Thị Khánh	1975-01-04	1978-02-04	Phú Yên	Phú Yên	Nông dân	Giáo viên	2026-05-22 18:46:55	2026-05-22 18:57:25	65130057	Nam	Phú Yên	Khoa Công nghệ thông tin	Công nghệ thông tin	Phú Yên	Tuy Hòa	Phú Yên	Tuy Hòa	2	2023	2023-2027
104	\N	Trần Hữu Phong	2005-12-06	phong.thu.65cntt@ntu.edu.vn	0900002183	65.CNTT-1	1	1	Đại học Chính quy	079065130059	2022-03-10	Bộ Công An	Gia Lai	Kinh	Không	Pleiku, Gia Lai	0800003127	Đỗ Văn An	Dương Thị Loan	1975-01-06	1978-02-06	Gia Lai	Gia Lai	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:55	2026-05-22 18:57:25	65130059	Nam	Gia Lai	Khoa Công nghệ thông tin	Công nghệ thông tin	Gia Lai	Pleiku	Gia Lai	Pleiku	2	2023	2023-2027
106	\N	Huỳnh Minh Sơn	2005-02-08	son.hmi.65cntt@ntu.edu.vn	0900002257	65.CNTT-1	1	1	Đại học Chính quy	079065130061	2022-05-12	Bộ Công An	TP. Hồ Chí Minh	Kinh	Không	Thủ Đức, TP. Hồ Chí Minh	0800003233	Ngô Văn Cường	Nguyễn Thị My	1975-01-08	1978-02-08	TP. Hồ Chí Minh	TP. Hồ Chí Minh	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:55	2026-05-22 18:57:25	65130061	Nam	TP. Hồ Chí Minh	Khoa Công nghệ thông tin	Công nghệ thông tin	TP. Hồ Chí Minh	Thủ Đức	TP. Hồ Chí Minh	Thủ Đức	2	2023	2023-2027
133	\N	Trần Gia Dung	2005-05-08	dung.tgi.65cntt@ntu.edu.vn	0900003256	65.CNTT-2	1	1	Đại học Chính quy	079065130088	2022-08-14	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800004664	Võ Văn Tuấn	Đỗ Thị Mai	1975-01-08	1978-02-08	Đắk Lắk	Đắk Lắk	Kỹ sư	Lao động tự do	2026-05-22 18:46:56	2026-05-22 18:57:25	65130088	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	1	2023	2023-2027
156	\N	Lý Quang An	2005-04-04	an.lqu.65cntt@ntu.edu.vn	0900004107	65.CNTT-2	1	1	Đại học Chính quy	079065130111	2022-07-12	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800005883	Lý Văn Phúc	Lê Thị Hoa	1975-01-04	1978-02-04	Khánh Hòa	Khánh Hòa	Lao động tự do	Nông dân	2026-05-22 18:46:56	2026-05-22 18:57:25	65130111	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	1	2023	2023-2027
158	\N	Phạm Tuấn Đạt	2005-06-06	dat.ptu.65cntt@ntu.edu.vn	0900004181	65.CNTT-2	1	1	Đại học Chính quy	079065130113	2022-09-14	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800005989	Trần Văn Quang	Hoàng Thị Khánh	1975-01-06	1978-02-06	Đắk Lắk	Đắk Lắk	Nông dân	Giáo viên	2026-05-22 18:46:56	2026-05-22 18:57:25	65130113	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	1	2023	2023-2027
43	\N	Lê Kim Linh	2005-04-28	linh.lk.65cntt@ntu.edu.vn	\N	65.CNTT-1	1	1	Đại học Chính quy	056046546515	2023-04-28	Cục cảnh sát QLHC về TTXH	\N	Kinh	Phật giáo	xã Hòa Trí	\N	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-22 17:56:59	2026-05-22 19:53:35	65131708	Nữ	Tỉnh Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Tỉnh Khánh Hòa	Xã Hòa Trí	Tỉnh Khánh Hòa	Xã Hòa Trí	9	2023	2023-2027
41	students/152/1779350693_manh.jpg	Nguyễn Đức Mạnh	2005-02-03	manh.nd.65cntt@ntu.edu.vn	\N	65.CNTT-3	1	1	Đại học Chính quy	056205005229	2021-12-08	Cục cảnh sát QLHC về TTXH	\N	Kinh	Phật giáo	259/11 Lê Hồng Phong	\N	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-21 14:30:14	2026-05-21 15:04:53	65134542	Nam	Tỉnh Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Tỉnh Khánh Hòa	Phường Nha Trang	Tỉnh Gia Lai	Xã Đề Gi	9	2023	2023-2027
42	students/154/1779447304_tấn.jpg	Đào Duy Tấn	2005-07-12	tan.dd.65cntt@ntu.edu.vn	\N	65.CNTT-1	1	1	Đại học Chính quy	056205004525	2024-12-31	Bộ Công An	\N	Kinh	Phật giáo	190/43 Lê Hồng Phong, phường Nam Nha Trang, tỉnh Khánh Hòa	\N	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-22 17:54:21	2026-05-22 17:55:04	65133141	Nam	Tỉnh Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Tỉnh Khánh Hòa	Phường Nam Nha Trang	Tỉnh Khánh Hòa	Phường Nha Trang	2	2023	2023-2027
44	\N	Trần Quốc Việt	2005-09-02	viet.tq.65cntt@ntu.edu.vn	\N	65.CNTT-3	1	1	Đại học Chính quy	056116846511	2026-05-22	Bộ Công An	\N	Kinh	Không	Thôn Bãi Giếng 2	\N	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-22 17:59:28	2026-05-22 17:59:28	65134313	Nam	Tỉnh Gia Lai	Khoa Công nghệ thông tin	Công nghệ thông tin	Tỉnh Khánh Hòa	Xã Cam Lâm	Tỉnh Gia Lai	Xã An Lương	9	2023	2023-2027
160	\N	Vũ Anh Hòa	2005-08-08	hoa.van.65cntt@ntu.edu.vn	0900004255	65.CNTT-2	1	1	Đại học Chính quy	079065130115	2022-11-16	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800006095	Phạm Văn Tài	Phan Thị Loan	1975-01-08	1978-02-08	Đà Nẵng	Đà Nẵng	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:56	2026-05-22 18:57:25	65130115	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	1	2023	2023-2027
162	\N	Đỗ Nhật Kiên	2005-10-10	kien.dnh.65cntt@ntu.edu.vn	0900004329	65.CNTT-2	1	1	Đại học Chính quy	079065130117	2022-01-18	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800006201	Huỳnh Văn Thành	Võ Thị My	1975-01-10	1978-02-10	Bình Định	Bình Định	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:57	2026-05-22 18:57:25	65130117	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	1	2023	2023-2027
164	\N	Lý Văn Nam	2005-12-12	nam.lva.65cntt@ntu.edu.vn	0900004403	65.CNTT-2	1	1	Đại học Chính quy	079065130119	2022-03-20	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800006307	Vũ Văn Trí	Bùi Thị Ngọc	1975-01-12	1978-02-12	Lâm Đồng	Lâm Đồng	Công nhân	Kinh doanh	2026-05-22 18:46:57	2026-05-22 18:57:25	65130119	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	1	2023	2023-2027
214	\N	Đặng Nhật Cường	2005-02-08	cuong.dnh.65cntt@ntu.edu.vn	0900006253	65.CNTT-3	1	1	Đại học Chính quy	079065130169	2022-05-20	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800008957	Đặng Văn Mạnh	Hồ Thị Khánh	1975-01-08	1978-02-08	Lâm Đồng	Lâm Đồng	Nông dân	Giáo viên	2026-05-22 18:46:58	2026-05-22 18:57:25	65130169	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	9	2023	2023-2027
216	\N	Ngô Văn Hải	2005-04-10	hai.nva.65cntt@ntu.edu.vn	0900006327	65.CNTT-3	1	1	Đại học Chính quy	079065130171	2022-07-22	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800009063	Đỗ Văn Nam	Dương Thị Loan	1975-01-10	1978-02-10	Khánh Hòa	Khánh Hòa	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:58	2026-05-22 18:57:25	65130171	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	9	2023	2023-2027
218	\N	Trần Đức Khang	2005-06-12	khang.tdu.65cntt@ntu.edu.vn	0900006401	65.CNTT-3	1	1	Đại học Chính quy	079065130173	2022-09-24	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800009169	Ngô Văn Nhật	Nguyễn Thị My	1975-01-12	1978-02-12	Đắk Lắk	Đắk Lắk	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:58	2026-05-22 18:57:25	65130173	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	9	2023	2023-2027
220	\N	Huỳnh Quang Mạnh	2005-08-14	manh.hqu.65cntt@ntu.edu.vn	0900006475	65.CNTT-3	1	1	Đại học Chính quy	079065130175	2022-11-01	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800009275	Lý Văn Phúc	Lê Thị Ngọc	1975-01-14	1978-02-14	Đà Nẵng	Đà Nẵng	Công nhân	Kinh doanh	2026-05-22 18:46:58	2026-05-22 18:57:25	65130175	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	9	2023	2023-2027
222	\N	Đặng Tuấn Nhật	2005-10-16	nhat.dtu.65cntt@ntu.edu.vn	0900006549	65.CNTT-3	1	1	Đại học Chính quy	079065130177	2022-01-03	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800009381	Trần Văn Quang	Hoàng Thị Nhi	1975-01-16	1978-02-16	Bình Định	Bình Định	Kinh doanh	Kỹ sư	2026-05-22 18:46:58	2026-05-22 18:57:25	65130177	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	9	2023	2023-2027
312	\N	Hồ Gia Khang	2005-04-25	khang.hgi.65ttql@ntu.edu.vn	0900009879	65.TTQL-1	44	1	Đại học Chính quy	079065130267	2022-07-18	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800014151	Đỗ Văn Nam	Dương Thị Trâm	1975-01-25	1978-02-25	Khánh Hòa	Khánh Hòa	Nông dân	Giáo viên	2026-05-22 18:47:01	2026-05-22 18:57:25	65130267	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	14	2023	2023-2027
314	\N	Nguyễn Thanh Mạnh	2005-06-27	manh.nth.65ttql@ntu.edu.vn	0900009953	65.TTQL-1	44	1	Đại học Chính quy	079065130269	2022-09-20	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800014257	Ngô Văn Nhật	Nguyễn Thị Tú	1975-01-27	1978-02-27	Đắk Lắk	Đắk Lắk	Giáo viên	Nhân viên văn phòng	2026-05-22 18:47:01	2026-05-22 18:57:25	65130269	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	14	2023	2023-2027
316	\N	Hoàng Đình Nhật	2005-08-02	nhat.hdi.65ttql@ntu.edu.vn	0900010027	65.TTQL-1	44	1	Đại học Chính quy	079065130271	2022-11-22	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800014363	Lý Văn Phúc	Lê Thị Yến	1975-01-02	1978-02-02	Đà Nẵng	Đà Nẵng	Nhân viên văn phòng	Công nhân	2026-05-22 18:47:01	2026-05-22 18:57:25	65130271	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	14	2023	2023-2027
318	\N	Võ Bảo Quang	2005-10-04	quang.vba.65ttql@ntu.edu.vn	0900010101	65.TTQL-1	44	1	Đại học Chính quy	079065130273	2022-01-24	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800014469	Trần Văn Quang	Hoàng Thị Anh	1975-01-04	1978-02-04	Bình Định	Bình Định	Công nhân	Kinh doanh	2026-05-22 18:47:01	2026-05-22 18:57:25	65130273	Nam	Bình Định	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	14	2023	2023-2027
226	\N	Võ Đình An	2005-02-20	an.vd.65cntt@ntu.edu.vn	0900006697	65.CNTT-CLC	43	1	Đại học Chính quy	079065130181	2022-05-07	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800009593	Huỳnh Văn Thành	Võ Thị Thảo	1975-01-20	1978-02-20	Bình Định	Bình Định	Lao động tự do	Nông dân	2026-05-22 18:46:58	2026-05-25 16:28:19	65130181	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	8	2023	2023-2027
227	\N	Bùi Diệu Yến	2005-03-21	yen.bd.65cntt@ntu.edu.vn	0900006734	65.CNTT-CLC	43	1	Đại học Chính quy	079065130182	2022-06-08	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800009646	Phan Văn Thiện	Đặng Thị Trang	1975-01-21	1978-02-21	Đắk Lắk	Đắk Lắk	Công nhân	Kinh doanh	2026-05-22 18:46:58	2026-05-25 16:28:19	65130182	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	8	2023	2023-2027
228	\N	Hồ Bảo Đạt	2005-04-22	dat.hb.65cntt@ntu.edu.vn	0900006771	65.CNTT-CLC	43	1	Đại học Chính quy	079065130183	2022-07-09	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800009699	Vũ Văn Trí	Bùi Thị Trâm	1975-01-22	1978-02-22	Lâm Đồng	Lâm Đồng	Nông dân	Giáo viên	2026-05-22 18:46:58	2026-05-25 16:28:19	65130183	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	8	2023	2023-2027
229	\N	Dương Thị Dung	2005-05-23	dung.dt.65cntt@ntu.edu.vn	0900006808	65.CNTT-CLC	43	1	Đại học Chính quy	079065130184	2022-08-10	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800009752	Võ Văn Tuấn	Đỗ Thị Trúc	1975-01-23	1978-02-23	Đà Nẵng	Đà Nẵng	Kinh doanh	Kỹ sư	2026-05-22 18:46:58	2026-05-25 16:28:19	65130184	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	8	2023	2023-2027
230	\N	Nguyễn Hữu Hòa	2005-06-24	hoa.nh.65cntt@ntu.edu.vn	0900006845	65.CNTT-CLC	43	1	Đại học Chính quy	079065130185	2022-09-11	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800009805	Đặng Văn Việt	Hồ Thị Tú	1975-01-24	1978-02-24	Khánh Hòa	Khánh Hòa	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:58	2026-05-25 16:28:19	65130185	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	8	2023	2023-2027
231	\N	Lê Thu Hoa	2005-07-25	hoa.lt.65cntt@ntu.edu.vn	0900006882	65.CNTT-CLC	43	1	Đại học Chính quy	079065130186	2022-10-12	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800009858	Bùi Văn Vinh	Ngô Thị Vy	1975-01-25	1978-02-25	Bình Định	Bình Định	Kỹ sư	Lao động tự do	2026-05-22 18:46:58	2026-05-25 16:28:19	65130186	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	8	2023	2023-2027
232	\N	Hoàng Minh Kiên	2005-08-26	kien.hm.65cntt@ntu.edu.vn	0900006919	65.CNTT-CLC	43	1	Đại học Chính quy	079065130187	2022-11-13	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800009911	Đỗ Văn An	Dương Thị Yến	1975-01-26	1978-02-26	Đắk Lắk	Đắk Lắk	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:58	2026-05-25 16:28:19	65130187	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	8	2023	2023-2027
233	\N	Phan Mỹ Loan	2005-09-27	loan.pm.65cntt@ntu.edu.vn	0900006956	65.CNTT-CLC	43	1	Đại học Chính quy	079065130188	2022-12-14	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800009964	Hồ Văn Bình	Lý Thị Lan	1975-01-27	1978-02-27	Lâm Đồng	Lâm Đồng	Lao động tự do	Nông dân	2026-05-22 18:46:58	2026-05-25 16:28:19	65130188	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	8	2023	2023-2027
234	\N	Võ Gia Nam	2005-10-01	nam.vg.65cntt@ntu.edu.vn	0900006993	65.CNTT-CLC	43	1	Đại học Chính quy	079065130189	2022-01-15	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800010017	Ngô Văn Cường	Nguyễn Thị Anh	1975-01-01	1978-02-01	Đà Nẵng	Đà Nẵng	Công nhân	Kinh doanh	2026-05-22 18:46:58	2026-05-25 16:28:19	65130189	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	8	2023	2023-2027
235	\N	Bùi Minh Ngọc	2005-11-02	ngoc.bm.65cntt@ntu.edu.vn	0900007030	65.CNTT-CLC	43	1	Đại học Chính quy	079065130190	2022-02-16	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800010070	Dương Văn Dũng	Trần Thị Chi	1975-01-02	1978-02-02	Khánh Hòa	Khánh Hòa	Nông dân	Giáo viên	2026-05-22 18:46:58	2026-05-25 16:28:19	65130190	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	8	2023	2023-2027
236	\N	Hồ Thanh Phúc	2005-12-03	phuc.ht.65cntt@ntu.edu.vn	0900007067	65.CNTT-CLC	43	1	Đại học Chính quy	079065130191	2022-03-17	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800010123	Lý Văn Đạt	Lê Thị Dung	1975-01-03	1978-02-03	Bình Định	Bình Định	Kinh doanh	Kỹ sư	2026-05-22 18:46:59	2026-05-25 16:28:19	65130191	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	8	2023	2023-2027
237	\N	Dương Bảo Phương	2005-01-04	phuong.db.65cntt@ntu.edu.vn	0900007104	65.CNTT-CLC	43	1	Đại học Chính quy	079065130192	2022-04-18	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800010176	Nguyễn Văn Duy	Phạm Thị Giang	1975-01-04	1978-02-04	Đắk Lắk	Đắk Lắk	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:59	2026-05-25 16:28:19	65130192	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	8	2023	2023-2027
238	\N	Nguyễn Đình Tài	2005-02-05	tai.nd.65cntt@ntu.edu.vn	0900007141	65.CNTT-CLC	43	1	Đại học Chính quy	079065130193	2022-05-19	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800010229	Trần Văn Hải	Hoàng Thị Hà	1975-01-05	1978-02-05	Lâm Đồng	Lâm Đồng	Kỹ sư	Lao động tự do	2026-05-22 18:46:59	2026-05-25 16:28:19	65130193	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	8	2023	2023-2027
239	\N	Lê Diệu Trâm	2005-03-06	tram.ld.65cntt@ntu.edu.vn	0900007178	65.CNTT-CLC	43	1	Đại học Chính quy	079065130194	2022-06-20	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800010282	Lê Văn Hiếu	Huỳnh Thị Hạnh	1975-01-06	1978-02-06	Đà Nẵng	Đà Nẵng	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:59	2026-05-25 16:28:19	65130194	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	8	2023	2023-2027
240	\N	Hoàng Bảo Trí	2005-04-07	tri.hb.65cntt@ntu.edu.vn	0900007215	65.CNTT-CLC	43	1	Đại học Chính quy	079065130195	2022-07-21	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800010335	Phạm Văn Hòa	Phan Thị Hoa	1975-01-07	1978-02-07	Khánh Hòa	Khánh Hòa	Lao động tự do	Nông dân	2026-05-22 18:46:59	2026-05-25 16:28:19	65130195	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	8	2023	2023-2027
241	\N	Phan Thị Yến	2005-05-08	yen.pt.65cntt@ntu.edu.vn	0900007252	65.CNTT-CLC	43	1	Đại học Chính quy	079065130196	2022-08-22	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800010388	Hoàng Văn Hưng	Vũ Thị Hương	1975-01-08	1978-02-08	Bình Định	Bình Định	Công nhân	Kinh doanh	2026-05-22 18:46:59	2026-05-25 16:28:19	65130196	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	8	2023	2023-2027
242	\N	Võ Hữu An	2005-06-09	an.vh.65cntt@ntu.edu.vn	0900007289	65.CNTT-CLC	43	1	Đại học Chính quy	079065130197	2022-09-23	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800010441	Huỳnh Văn Khang	Võ Thị Khánh	1975-01-09	1978-02-09	Đắk Lắk	Đắk Lắk	Nông dân	Giáo viên	2026-05-22 18:46:59	2026-05-25 16:28:19	65130197	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	8	2023	2023-2027
243	\N	Bùi Thu Dung	2005-07-10	dung.bt.65cntt@ntu.edu.vn	0900007326	65.CNTT-CLC	43	1	Đại học Chính quy	079065130198	2022-10-24	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800010494	Phan Văn Khánh	Đặng Thị Linh	1975-01-10	1978-02-10	Lâm Đồng	Lâm Đồng	Kinh doanh	Kỹ sư	2026-05-22 18:46:59	2026-05-25 16:28:19	65130198	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	8	2023	2023-2027
244	\N	Hồ Minh Đạt	2005-08-11	dat.hm.65cntt@ntu.edu.vn	0900007363	65.CNTT-CLC	43	1	Đại học Chính quy	079065130199	2022-11-25	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800010547	Vũ Văn Kiên	Bùi Thị Loan	1975-01-11	1978-02-11	Đà Nẵng	Đà Nẵng	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:59	2026-05-25 16:28:19	65130199	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	8	2023	2023-2027
245	\N	Dương Mỹ Hoa	2005-09-12	hoa.dm.65cntt@ntu.edu.vn	0900007400	65.CNTT-CLC	43	1	Đại học Chính quy	079065130200	2022-12-01	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800010600	Võ Văn Long	Đỗ Thị Mai	1975-01-12	1978-02-12	Khánh Hòa	Khánh Hòa	Kỹ sư	Lao động tự do	2026-05-22 18:46:59	2026-05-25 16:28:19	65130200	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	8	2023	2023-2027
246	\N	Nguyễn Gia Hòa	2005-10-13	hoa.ng.65cntt@ntu.edu.vn	0900007437	65.CNTT-CLC	43	1	Đại học Chính quy	079065130201	2022-01-02	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800010653	Đặng Văn Mạnh	Hồ Thị My	1975-01-13	1978-02-13	Bình Định	Bình Định	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:59	2026-05-25 16:28:19	65130201	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	8	2023	2023-2027
247	\N	Lê Minh Loan	2005-11-14	loan.lm.65cntt@ntu.edu.vn	0900007474	65.CNTT-CLC	43	1	Đại học Chính quy	079065130202	2022-02-03	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800010706	Bùi Văn Minh	Ngô Thị Ngân	1975-01-14	1978-02-14	Đắk Lắk	Đắk Lắk	Lao động tự do	Nông dân	2026-05-22 18:46:59	2026-05-25 16:28:19	65130202	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	8	2023	2023-2027
248	\N	Hoàng Thanh Kiên	2005-12-15	kien.ht.65cntt@ntu.edu.vn	0900007511	65.CNTT-CLC	43	1	Đại học Chính quy	079065130203	2022-03-04	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800010759	Đỗ Văn Nam	Dương Thị Ngọc	1975-01-15	1978-02-15	Lâm Đồng	Lâm Đồng	Công nhân	Kinh doanh	2026-05-22 18:46:59	2026-05-25 16:28:19	65130203	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	8	2023	2023-2027
249	\N	Phan Bảo Ngọc	2005-01-16	ngoc.pb.65cntt@ntu.edu.vn	0900007548	65.CNTT-CLC	43	1	Đại học Chính quy	079065130204	2022-04-05	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800010812	Hồ Văn Nghĩa	Lý Thị Như	1975-01-16	1978-02-16	Đà Nẵng	Đà Nẵng	Nông dân	Giáo viên	2026-05-22 18:46:59	2026-05-25 16:28:19	65130204	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	8	2023	2023-2027
250	\N	Võ Đình Nam	2005-02-17	nam.vd.65cntt@ntu.edu.vn	0900007585	65.CNTT-CLC	43	1	Đại học Chính quy	079065130205	2022-05-06	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800010865	Ngô Văn Nhật	Nguyễn Thị Nhi	1975-01-17	1978-02-17	Khánh Hòa	Khánh Hòa	Kinh doanh	Kỹ sư	2026-05-22 18:46:59	2026-05-25 16:28:19	65130205	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	8	2023	2023-2027
251	\N	Bùi Diệu Phương	2005-03-18	phuong.bd.65cntt@ntu.edu.vn	0900007622	65.CNTT-CLC	43	1	Đại học Chính quy	079065130206	2022-06-07	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800010918	Dương Văn Phong	Trần Thị Oanh	1975-01-18	1978-02-18	Bình Định	Bình Định	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:59	2026-05-25 16:28:19	65130206	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	8	2023	2023-2027
252	\N	Hồ Bảo Phúc	2005-04-19	phuc.hb.65cntt@ntu.edu.vn	0900007659	65.CNTT-CLC	43	1	Đại học Chính quy	079065130207	2022-07-08	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800010971	Lý Văn Phúc	Lê Thị Phương	1975-01-19	1978-02-19	Đắk Lắk	Đắk Lắk	Kỹ sư	Lao động tự do	2026-05-22 18:46:59	2026-05-25 16:28:19	65130207	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	8	2023	2023-2027
253	\N	Dương Thị Trâm	2005-05-20	tram.dt.65cntt@ntu.edu.vn	0900007696	65.CNTT-CLC	43	1	Đại học Chính quy	079065130208	2022-08-09	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800011024	Nguyễn Văn Quân	Phạm Thị Quỳnh	1975-01-20	1978-02-20	Lâm Đồng	Lâm Đồng	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:59	2026-05-25 16:28:19	65130208	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	8	2023	2023-2027
254	\N	Nguyễn Hữu Tài	2005-06-21	tai.nh.65cntt@ntu.edu.vn	0900007733	65.CNTT-CLC	43	1	Đại học Chính quy	079065130209	2022-09-10	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800011077	Trần Văn Quang	Hoàng Thị Thảo	1975-01-21	1978-02-21	Đà Nẵng	Đà Nẵng	Lao động tự do	Nông dân	2026-05-22 18:46:59	2026-05-25 16:28:19	65130209	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	8	2023	2023-2027
255	\N	Lê Thu Yến	2005-07-22	yen.lt.65cntt@ntu.edu.vn	0900007770	65.CNTT-CLC	43	1	Đại học Chính quy	079065130210	2022-10-11	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800011130	Lê Văn Sơn	Huỳnh Thị Trang	1975-01-22	1978-02-22	Khánh Hòa	Khánh Hòa	Công nhân	Kinh doanh	2026-05-22 18:46:59	2026-05-25 16:28:19	65130210	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	8	2023	2023-2027
256	\N	Hoàng Minh Trí	2005-08-23	tri.hm.65cntt@ntu.edu.vn	0900007807	65.CNTT-CLC	43	1	Đại học Chính quy	079065130211	2022-11-12	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800011183	Phạm Văn Tài	Phan Thị Trâm	1975-01-23	1978-02-23	Bình Định	Bình Định	Nông dân	Giáo viên	2026-05-22 18:46:59	2026-05-25 16:28:19	65130211	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	8	2023	2023-2027
257	\N	Phan Mỹ Dung	2005-09-24	dung.pm.65cntt@ntu.edu.vn	0900007844	65.CNTT-CLC	43	1	Đại học Chính quy	079065130212	2022-12-13	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800011236	Hoàng Văn Thắng	Vũ Thị Trúc	1975-01-24	1978-02-24	Đắk Lắk	Đắk Lắk	Kinh doanh	Kỹ sư	2026-05-22 18:46:59	2026-05-25 16:28:19	65130212	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	8	2023	2023-2027
258	\N	Võ Gia An	2005-10-25	an.vg.65cntt@ntu.edu.vn	0900007881	65.CNTT-CLC	43	1	Đại học Chính quy	079065130213	2022-01-14	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800011289	Huỳnh Văn Thành	Võ Thị Tú	1975-01-25	1978-02-25	Lâm Đồng	Lâm Đồng	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:59	2026-05-25 16:28:19	65130213	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	8	2023	2023-2027
259	\N	Bùi Minh Hoa	2005-11-26	hoa.bm.65cntt@ntu.edu.vn	0900007918	65.CNTT-CLC	43	1	Đại học Chính quy	079065130214	2022-02-15	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800011342	Phan Văn Thiện	Đặng Thị Vy	1975-01-26	1978-02-26	Đà Nẵng	Đà Nẵng	Kỹ sư	Lao động tự do	2026-05-22 18:46:59	2026-05-25 16:28:19	65130214	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	8	2023	2023-2027
260	\N	Hồ Thanh Đạt	2005-12-27	dat.ht.65cntt@ntu.edu.vn	0900007955	65.CNTT-CLC	43	1	Đại học Chính quy	079065130215	2022-03-16	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800011395	Vũ Văn Trí	Bùi Thị Yến	1975-01-27	1978-02-27	Khánh Hòa	Khánh Hòa	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:59	2026-05-25 16:28:19	65130215	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	8	2023	2023-2027
261	\N	Dương Bảo Loan	2005-01-01	loan.db.65cntt@ntu.edu.vn	0900007992	65.CNTT-CLC	43	1	Đại học Chính quy	079065130216	2022-04-17	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800011448	Võ Văn Tuấn	Đỗ Thị Lan	1975-01-01	1978-02-01	Bình Định	Bình Định	Lao động tự do	Nông dân	2026-05-22 18:46:59	2026-05-25 16:28:19	65130216	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	8	2023	2023-2027
262	\N	Nguyễn Đình Hòa	2005-02-02	hoa.nd.65cntt@ntu.edu.vn	0900008029	65.CNTT-CLC	43	1	Đại học Chính quy	079065130217	2022-05-18	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800011501	Đặng Văn Việt	Hồ Thị Anh	1975-01-02	1978-02-02	Đắk Lắk	Đắk Lắk	Công nhân	Kinh doanh	2026-05-22 18:46:59	2026-05-25 16:28:19	65130217	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	8	2023	2023-2027
50	\N	Huỳnh Thanh Hiếu	2005-06-06	hieu.ht.65cntt@ntu.edu.vn	0900000185	65.CNTT-1	1	1	Đại học Chính quy	079065130005	2022-09-06	Bộ Công An	Quảng Ngãi	Kinh	Không	Quảng Ngãi, Quảng Ngãi	0800000265	Huỳnh Văn Khang	Võ Thị My	1975-01-06	1978-02-06	Quảng Ngãi	Quảng Ngãi	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:54	2026-05-22 18:53:38	65130005	Nam	Quảng Ngãi	Khoa Công nghệ thông tin	Công nghệ thông tin	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	2	2023	2023-2027
51	\N	Vũ Bảo Linh	2005-07-07	linh.vb.65cntt@ntu.edu.vn	0900000222	65.CNTT-1	1	1	Đại học Chính quy	079065130006	2022-10-07	Bộ Công An	TP. Hồ Chí Minh	Kinh	Không	Thủ Đức, TP. Hồ Chí Minh	0800000318	Phan Văn Khánh	Đặng Thị Ngân	1975-01-07	1978-02-07	TP. Hồ Chí Minh	TP. Hồ Chí Minh	Lao động tự do	Nông dân	2026-05-22 18:46:54	2026-05-22 18:53:38	65130006	Nữ	TP. Hồ Chí Minh	Khoa Công nghệ thông tin	Công nghệ thông tin	TP. Hồ Chí Minh	Thủ Đức	TP. Hồ Chí Minh	Thủ Đức	2	2023	2023-2027
52	\N	Đặng Đình Khánh	2005-08-08	khanh.dd.65cntt@ntu.edu.vn	0900000259	65.CNTT-1	1	1	Đại học Chính quy	079065130007	2022-11-08	Bộ Công An	Phú Yên	Kinh	Không	Tuy Hòa, Phú Yên	0800000371	Vũ Văn Kiên	Bùi Thị Ngọc	1975-01-08	1978-02-08	Phú Yên	Phú Yên	Công nhân	Kinh doanh	2026-05-22 18:46:54	2026-05-22 18:53:38	65130007	Nam	Phú Yên	Khoa Công nghệ thông tin	Công nghệ thông tin	Phú Yên	Tuy Hòa	Phú Yên	Tuy Hòa	2	2023	2023-2027
53	\N	Đỗ Diệu Ngân	2005-09-09	ngan.dd.65cntt@ntu.edu.vn	0900000296	65.CNTT-1	1	1	Đại học Chính quy	079065130008	2022-12-09	Bộ Công An	Ninh Thuận	Kinh	Không	Phan Rang - Tháp Chàm, Ninh Thuận	0800000424	Võ Văn Long	Đỗ Thị Như	1975-01-09	1978-02-09	Ninh Thuận	Ninh Thuận	Nông dân	Giáo viên	2026-05-22 18:46:54	2026-05-22 18:53:38	65130008	Nữ	Ninh Thuận	Khoa Công nghệ thông tin	Công nghệ thông tin	Ninh Thuận	Phan Rang - Tháp Chàm	Ninh Thuận	Phan Rang - Tháp Chàm	2	2023	2023-2027
54	\N	Ngô Bảo Minh	2005-10-10	minh.nb.65cntt@ntu.edu.vn	0900000333	65.CNTT-1	1	1	Đại học Chính quy	079065130009	2022-01-10	Bộ Công An	Gia Lai	Kinh	Không	Pleiku, Gia Lai	0800000477	Đặng Văn Mạnh	Hồ Thị Nhi	1975-01-10	1978-02-10	Gia Lai	Gia Lai	Kinh doanh	Kỹ sư	2026-05-22 18:46:54	2026-05-22 18:53:38	65130009	Nam	Gia Lai	Khoa Công nghệ thông tin	Công nghệ thông tin	Gia Lai	Pleiku	Gia Lai	Pleiku	2	2023	2023-2027
55	\N	Lý Thị Oanh	2005-11-11	oanh.lt.65cntt@ntu.edu.vn	0900000370	65.CNTT-1	1	1	Đại học Chính quy	079065130010	2022-02-11	Bộ Công An	Quảng Ngãi	Kinh	Không	Quảng Ngãi, Quảng Ngãi	0800000530	Bùi Văn Minh	Ngô Thị Oanh	1975-01-11	1978-02-11	Quảng Ngãi	Quảng Ngãi	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:54	2026-05-22 18:53:38	65130010	Nữ	Quảng Ngãi	Khoa Công nghệ thông tin	Công nghệ thông tin	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	2	2023	2023-2027
56	\N	Trần Hữu Phong	2005-12-12	phong.th.65cntt@ntu.edu.vn	0900000407	65.CNTT-1	1	1	Đại học Chính quy	079065130011	2022-03-12	Bộ Công An	TP. Hồ Chí Minh	Kinh	Không	Thủ Đức, TP. Hồ Chí Minh	0800000583	Đỗ Văn Nam	Dương Thị Phương	1975-01-12	1978-02-12	TP. Hồ Chí Minh	TP. Hồ Chí Minh	Kỹ sư	Lao động tự do	2026-05-22 18:46:54	2026-05-22 18:53:38	65130011	Nam	TP. Hồ Chí Minh	Khoa Công nghệ thông tin	Công nghệ thông tin	TP. Hồ Chí Minh	Thủ Đức	TP. Hồ Chí Minh	Thủ Đức	2	2023	2023-2027
57	\N	Phạm Thu Trang	2005-01-13	trang.pt.65cntt@ntu.edu.vn	0900000444	65.CNTT-1	1	1	Đại học Chính quy	079065130012	2022-04-13	Bộ Công An	Phú Yên	Kinh	Không	Tuy Hòa, Phú Yên	0800000636	Hồ Văn Nghĩa	Lý Thị Quỳnh	1975-01-13	1978-02-13	Phú Yên	Phú Yên	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:54	2026-05-22 18:53:38	65130012	Nữ	Phú Yên	Khoa Công nghệ thông tin	Công nghệ thông tin	Phú Yên	Tuy Hòa	Phú Yên	Tuy Hòa	2	2023	2023-2027
58	\N	Huỳnh Minh Sơn	2005-02-14	son.hm.65cntt@ntu.edu.vn	0900000481	65.CNTT-1	1	1	Đại học Chính quy	079065130013	2022-05-14	Bộ Công An	Ninh Thuận	Kinh	Không	Phan Rang - Tháp Chàm, Ninh Thuận	0800000689	Ngô Văn Nhật	Nguyễn Thị Thảo	1975-01-14	1978-02-14	Ninh Thuận	Ninh Thuận	Lao động tự do	Nông dân	2026-05-22 18:46:54	2026-05-22 18:53:38	65130013	Nam	Ninh Thuận	Khoa Công nghệ thông tin	Công nghệ thông tin	Ninh Thuận	Phan Rang - Tháp Chàm	Ninh Thuận	Phan Rang - Tháp Chàm	2	2023	2023-2027
59	\N	Vũ Mỹ Vy	2005-03-15	vy.vm.65cntt@ntu.edu.vn	0900000518	65.CNTT-1	1	1	Đại học Chính quy	079065130014	2022-06-15	Bộ Công An	Gia Lai	Kinh	Không	Pleiku, Gia Lai	0800000742	Dương Văn Phong	Trần Thị Trang	1975-01-15	1978-02-15	Gia Lai	Gia Lai	Công nhân	Kinh doanh	2026-05-22 18:46:54	2026-05-22 18:53:38	65130014	Nữ	Gia Lai	Khoa Công nghệ thông tin	Công nghệ thông tin	Gia Lai	Pleiku	Gia Lai	Pleiku	2	2023	2023-2027
60	\N	Đặng Gia Thiện	2005-04-16	thien.dg.65cntt@ntu.edu.vn	0900000555	65.CNTT-1	1	1	Đại học Chính quy	079065130015	2022-07-16	Bộ Công An	Quảng Ngãi	Kinh	Không	Quảng Ngãi, Quảng Ngãi	0800000795	Lý Văn Phúc	Lê Thị Trâm	1975-01-16	1978-02-16	Quảng Ngãi	Quảng Ngãi	Nông dân	Giáo viên	2026-05-22 18:46:54	2026-05-22 18:53:38	65130015	Nam	Quảng Ngãi	Khoa Công nghệ thông tin	Công nghệ thông tin	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	2	2023	2023-2027
61	\N	Đỗ Minh Chi	2005-05-17	chi.dm.65cntt@ntu.edu.vn	0900000592	65.CNTT-1	1	1	Đại học Chính quy	079065130016	2022-08-17	Bộ Công An	TP. Hồ Chí Minh	Kinh	Không	Thủ Đức, TP. Hồ Chí Minh	0800000848	Nguyễn Văn Quân	Phạm Thị Trúc	1975-01-17	1978-02-17	TP. Hồ Chí Minh	TP. Hồ Chí Minh	Kinh doanh	Kỹ sư	2026-05-22 18:46:54	2026-05-22 18:53:38	65130016	Nữ	TP. Hồ Chí Minh	Khoa Công nghệ thông tin	Công nghệ thông tin	TP. Hồ Chí Minh	Thủ Đức	TP. Hồ Chí Minh	Thủ Đức	2	2023	2023-2027
62	\N	Ngô Thanh Vinh	2005-06-18	vinh.nt.65cntt@ntu.edu.vn	0900000629	65.CNTT-1	1	1	Đại học Chính quy	079065130017	2022-09-18	Bộ Công An	Phú Yên	Kinh	Không	Tuy Hòa, Phú Yên	0800000901	Trần Văn Quang	Hoàng Thị Tú	1975-01-18	1978-02-18	Phú Yên	Phú Yên	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:54	2026-05-22 18:53:38	65130017	Nam	Phú Yên	Khoa Công nghệ thông tin	Công nghệ thông tin	Phú Yên	Tuy Hòa	Phú Yên	Tuy Hòa	2	2023	2023-2027
63	\N	Lý Bảo Hạnh	2005-07-19	hanh.lb.65cntt@ntu.edu.vn	0900000666	65.CNTT-1	1	1	Đại học Chính quy	079065130018	2022-10-19	Bộ Công An	Ninh Thuận	Kinh	Không	Phan Rang - Tháp Chàm, Ninh Thuận	0800000954	Lê Văn Sơn	Huỳnh Thị Vy	1975-01-19	1978-02-19	Ninh Thuận	Ninh Thuận	Kỹ sư	Lao động tự do	2026-05-22 18:46:54	2026-05-22 18:53:38	65130018	Nữ	Ninh Thuận	Khoa Công nghệ thông tin	Công nghệ thông tin	Ninh Thuận	Phan Rang - Tháp Chàm	Ninh Thuận	Phan Rang - Tháp Chàm	2	2023	2023-2027
64	\N	Trần Đình Dũng	2005-08-20	dung.td.65cntt@ntu.edu.vn	0900000703	65.CNTT-1	1	1	Đại học Chính quy	079065130019	2022-11-20	Bộ Công An	Gia Lai	Kinh	Không	Pleiku, Gia Lai	0800001007	Phạm Văn Tài	Phan Thị Yến	1975-01-20	1978-02-20	Gia Lai	Gia Lai	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:54	2026-05-22 18:53:38	65130019	Nam	Gia Lai	Khoa Công nghệ thông tin	Công nghệ thông tin	Gia Lai	Pleiku	Gia Lai	Pleiku	2	2023	2023-2027
65	\N	Phạm Diệu Linh	2005-09-21	linh.pd.65cntt@ntu.edu.vn	0900000740	65.CNTT-1	1	1	Đại học Chính quy	079065130020	2022-12-21	Bộ Công An	Quảng Ngãi	Kinh	Không	Quảng Ngãi, Quảng Ngãi	0800001060	Hoàng Văn Thắng	Vũ Thị Lan	1975-01-21	1978-02-21	Quảng Ngãi	Quảng Ngãi	Lao động tự do	Nông dân	2026-05-22 18:46:54	2026-05-22 18:53:38	65130020	Nữ	Quảng Ngãi	Khoa Công nghệ thông tin	Công nghệ thông tin	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	2	2023	2023-2027
66	\N	Huỳnh Bảo Hiếu	2005-10-22	hieu.hb.65cntt@ntu.edu.vn	0900000777	65.CNTT-1	1	1	Đại học Chính quy	079065130021	2022-01-22	Bộ Công An	TP. Hồ Chí Minh	Kinh	Không	Thủ Đức, TP. Hồ Chí Minh	0800001113	Huỳnh Văn Thành	Võ Thị Anh	1975-01-22	1978-02-22	TP. Hồ Chí Minh	TP. Hồ Chí Minh	Công nhân	Kinh doanh	2026-05-22 18:46:54	2026-05-22 18:53:38	65130021	Nam	TP. Hồ Chí Minh	Khoa Công nghệ thông tin	Công nghệ thông tin	TP. Hồ Chí Minh	Thủ Đức	TP. Hồ Chí Minh	Thủ Đức	2	2023	2023-2027
67	\N	Vũ Thị Ngân	2005-11-23	ngan.vt.65cntt@ntu.edu.vn	0900000814	65.CNTT-1	1	1	Đại học Chính quy	079065130022	2022-02-23	Bộ Công An	Phú Yên	Kinh	Không	Tuy Hòa, Phú Yên	0800001166	Phan Văn Thiện	Đặng Thị Chi	1975-01-23	1978-02-23	Phú Yên	Phú Yên	Nông dân	Giáo viên	2026-05-22 18:46:54	2026-05-22 18:53:38	65130022	Nữ	Phú Yên	Khoa Công nghệ thông tin	Công nghệ thông tin	Phú Yên	Tuy Hòa	Phú Yên	Tuy Hòa	2	2023	2023-2027
68	\N	Đặng Hữu Khánh	2005-12-24	khanh.dh.65cntt@ntu.edu.vn	0900000851	65.CNTT-1	1	1	Đại học Chính quy	079065130023	2022-03-24	Bộ Công An	Ninh Thuận	Kinh	Không	Phan Rang - Tháp Chàm, Ninh Thuận	0800001219	Vũ Văn Trí	Bùi Thị Dung	1975-01-24	1978-02-24	Ninh Thuận	Ninh Thuận	Kinh doanh	Kỹ sư	2026-05-22 18:46:54	2026-05-22 18:53:38	65130023	Nam	Ninh Thuận	Khoa Công nghệ thông tin	Công nghệ thông tin	Ninh Thuận	Phan Rang - Tháp Chàm	Ninh Thuận	Phan Rang - Tháp Chàm	2	2023	2023-2027
69	\N	Đỗ Thu Oanh	2005-01-25	oanh.dt.65cntt@ntu.edu.vn	0900000888	65.CNTT-1	1	1	Đại học Chính quy	079065130024	2022-04-25	Bộ Công An	Gia Lai	Kinh	Không	Pleiku, Gia Lai	0800001272	Võ Văn Tuấn	Đỗ Thị Giang	1975-01-25	1978-02-25	Gia Lai	Gia Lai	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:54	2026-05-22 18:53:38	65130024	Nữ	Gia Lai	Khoa Công nghệ thông tin	Công nghệ thông tin	Gia Lai	Pleiku	Gia Lai	Pleiku	2	2023	2023-2027
70	\N	Ngô Minh Minh	2005-02-26	minh.nm.65cntt@ntu.edu.vn	0900000925	65.CNTT-1	1	1	Đại học Chính quy	079065130025	2022-05-01	Bộ Công An	Quảng Ngãi	Kinh	Không	Quảng Ngãi, Quảng Ngãi	0800001325	Đặng Văn Việt	Hồ Thị Hà	1975-01-26	1978-02-26	Quảng Ngãi	Quảng Ngãi	Kỹ sư	Lao động tự do	2026-05-22 18:46:54	2026-05-22 18:53:38	65130025	Nam	Quảng Ngãi	Khoa Công nghệ thông tin	Công nghệ thông tin	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	2	2023	2023-2027
71	\N	Lý Mỹ Trang	2005-03-27	trang.lm.65cntt@ntu.edu.vn	0900000962	65.CNTT-1	1	1	Đại học Chính quy	079065130026	2022-06-02	Bộ Công An	TP. Hồ Chí Minh	Kinh	Không	Thủ Đức, TP. Hồ Chí Minh	0800001378	Bùi Văn Vinh	Ngô Thị Hạnh	1975-01-27	1978-02-27	TP. Hồ Chí Minh	TP. Hồ Chí Minh	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:54	2026-05-22 18:53:38	65130026	Nữ	TP. Hồ Chí Minh	Khoa Công nghệ thông tin	Công nghệ thông tin	TP. Hồ Chí Minh	Thủ Đức	TP. Hồ Chí Minh	Thủ Đức	2	2023	2023-2027
72	\N	Trần Gia Phong	2005-04-01	phong.tg.65cntt@ntu.edu.vn	0900000999	65.CNTT-1	1	1	Đại học Chính quy	079065130027	2022-07-03	Bộ Công An	Phú Yên	Kinh	Không	Tuy Hòa, Phú Yên	0800001431	Đỗ Văn An	Dương Thị Hoa	1975-01-01	1978-02-01	Phú Yên	Phú Yên	Lao động tự do	Nông dân	2026-05-22 18:46:54	2026-05-22 18:53:38	65130027	Nam	Phú Yên	Khoa Công nghệ thông tin	Công nghệ thông tin	Phú Yên	Tuy Hòa	Phú Yên	Tuy Hòa	2	2023	2023-2027
73	\N	Phạm Minh Vy	2005-05-02	vy.pm.65cntt@ntu.edu.vn	0900001036	65.CNTT-1	1	1	Đại học Chính quy	079065130028	2022-08-04	Bộ Công An	Ninh Thuận	Kinh	Không	Phan Rang - Tháp Chàm, Ninh Thuận	0800001484	Hồ Văn Bình	Lý Thị Hương	1975-01-02	1978-02-02	Ninh Thuận	Ninh Thuận	Công nhân	Kinh doanh	2026-05-22 18:46:54	2026-05-22 18:53:38	65130028	Nữ	Ninh Thuận	Khoa Công nghệ thông tin	Công nghệ thông tin	Ninh Thuận	Phan Rang - Tháp Chàm	Ninh Thuận	Phan Rang - Tháp Chàm	2	2023	2023-2027
74	\N	Huỳnh Thanh Sơn	2005-06-03	son.ht.65cntt@ntu.edu.vn	0900001073	65.CNTT-1	1	1	Đại học Chính quy	079065130029	2022-09-05	Bộ Công An	Gia Lai	Kinh	Không	Pleiku, Gia Lai	0800001537	Ngô Văn Cường	Nguyễn Thị Khánh	1975-01-03	1978-02-03	Gia Lai	Gia Lai	Nông dân	Giáo viên	2026-05-22 18:46:54	2026-05-22 18:53:38	65130029	Nam	Gia Lai	Khoa Công nghệ thông tin	Công nghệ thông tin	Gia Lai	Pleiku	Gia Lai	Pleiku	2	2023	2023-2027
75	\N	Vũ Bảo Chi	2005-07-04	chi.vb.65cntt@ntu.edu.vn	0900001110	65.CNTT-1	1	1	Đại học Chính quy	079065130030	2022-10-06	Bộ Công An	Quảng Ngãi	Kinh	Không	Quảng Ngãi, Quảng Ngãi	0800001590	Dương Văn Dũng	Trần Thị Linh	1975-01-04	1978-02-04	Quảng Ngãi	Quảng Ngãi	Kinh doanh	Kỹ sư	2026-05-22 18:46:54	2026-05-22 18:53:38	65130030	Nữ	Quảng Ngãi	Khoa Công nghệ thông tin	Công nghệ thông tin	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	2	2023	2023-2027
76	\N	Đặng Đình Thiện	2005-08-05	thien.dd.65cntt@ntu.edu.vn	0900001147	65.CNTT-1	1	1	Đại học Chính quy	079065130031	2022-11-07	Bộ Công An	TP. Hồ Chí Minh	Kinh	Không	Thủ Đức, TP. Hồ Chí Minh	0800001643	Lý Văn Đạt	Lê Thị Loan	1975-01-05	1978-02-05	TP. Hồ Chí Minh	TP. Hồ Chí Minh	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:54	2026-05-22 18:53:38	65130031	Nam	TP. Hồ Chí Minh	Khoa Công nghệ thông tin	Công nghệ thông tin	TP. Hồ Chí Minh	Thủ Đức	TP. Hồ Chí Minh	Thủ Đức	2	2023	2023-2027
77	\N	Đỗ Diệu Hạnh	2005-09-06	hanh.dd.65cntt@ntu.edu.vn	0900001184	65.CNTT-1	1	1	Đại học Chính quy	079065130032	2022-12-08	Bộ Công An	Phú Yên	Kinh	Không	Tuy Hòa, Phú Yên	0800001696	Nguyễn Văn Duy	Phạm Thị Mai	1975-01-06	1978-02-06	Phú Yên	Phú Yên	Kỹ sư	Lao động tự do	2026-05-22 18:46:54	2026-05-22 18:53:38	65130032	Nữ	Phú Yên	Khoa Công nghệ thông tin	Công nghệ thông tin	Phú Yên	Tuy Hòa	Phú Yên	Tuy Hòa	2	2023	2023-2027
78	\N	Ngô Bảo Vinh	2005-10-07	vinh.nb.65cntt@ntu.edu.vn	0900001221	65.CNTT-1	1	1	Đại học Chính quy	079065130033	2022-01-09	Bộ Công An	Ninh Thuận	Kinh	Không	Phan Rang - Tháp Chàm, Ninh Thuận	0800001749	Trần Văn Hải	Hoàng Thị My	1975-01-07	1978-02-07	Ninh Thuận	Ninh Thuận	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:54	2026-05-22 18:53:38	65130033	Nam	Ninh Thuận	Khoa Công nghệ thông tin	Công nghệ thông tin	Ninh Thuận	Phan Rang - Tháp Chàm	Ninh Thuận	Phan Rang - Tháp Chàm	2	2023	2023-2027
79	\N	Lý Thị Linh	2005-11-08	linh.lt.65cntt@ntu.edu.vn	0900001258	65.CNTT-1	1	1	Đại học Chính quy	079065130034	2022-02-10	Bộ Công An	Gia Lai	Kinh	Không	Pleiku, Gia Lai	0800001802	Lê Văn Hiếu	Huỳnh Thị Ngân	1975-01-08	1978-02-08	Gia Lai	Gia Lai	Lao động tự do	Nông dân	2026-05-22 18:46:54	2026-05-22 18:53:38	65130034	Nữ	Gia Lai	Khoa Công nghệ thông tin	Công nghệ thông tin	Gia Lai	Pleiku	Gia Lai	Pleiku	2	2023	2023-2027
80	\N	Trần Hữu Dũng	2005-12-09	dung.th.65cntt@ntu.edu.vn	0900001295	65.CNTT-1	1	1	Đại học Chính quy	079065130035	2022-03-11	Bộ Công An	Quảng Ngãi	Kinh	Không	Quảng Ngãi, Quảng Ngãi	0800001855	Phạm Văn Hòa	Phan Thị Ngọc	1975-01-09	1978-02-09	Quảng Ngãi	Quảng Ngãi	Công nhân	Kinh doanh	2026-05-22 18:46:54	2026-05-22 18:53:38	65130035	Nam	Quảng Ngãi	Khoa Công nghệ thông tin	Công nghệ thông tin	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	2	2023	2023-2027
81	\N	Phạm Thu Ngân	2005-01-10	ngan.pt.65cntt@ntu.edu.vn	0900001332	65.CNTT-1	1	1	Đại học Chính quy	079065130036	2022-04-12	Bộ Công An	TP. Hồ Chí Minh	Kinh	Không	Thủ Đức, TP. Hồ Chí Minh	0800001908	Hoàng Văn Hưng	Vũ Thị Như	1975-01-10	1978-02-10	TP. Hồ Chí Minh	TP. Hồ Chí Minh	Nông dân	Giáo viên	2026-05-22 18:46:54	2026-05-22 18:53:38	65130036	Nữ	TP. Hồ Chí Minh	Khoa Công nghệ thông tin	Công nghệ thông tin	TP. Hồ Chí Minh	Thủ Đức	TP. Hồ Chí Minh	Thủ Đức	2	2023	2023-2027
82	\N	Huỳnh Minh Hiếu	2005-02-11	hieu.hm.65cntt@ntu.edu.vn	0900001369	65.CNTT-1	1	1	Đại học Chính quy	079065130037	2022-05-13	Bộ Công An	Phú Yên	Kinh	Không	Tuy Hòa, Phú Yên	0800001961	Huỳnh Văn Khang	Võ Thị Nhi	1975-01-11	1978-02-11	Phú Yên	Phú Yên	Kinh doanh	Kỹ sư	2026-05-22 18:46:54	2026-05-22 18:53:38	65130037	Nam	Phú Yên	Khoa Công nghệ thông tin	Công nghệ thông tin	Phú Yên	Tuy Hòa	Phú Yên	Tuy Hòa	2	2023	2023-2027
83	\N	Vũ Mỹ Oanh	2005-03-12	oanh.vm.65cntt@ntu.edu.vn	0900001406	65.CNTT-1	1	1	Đại học Chính quy	079065130038	2022-06-14	Bộ Công An	Ninh Thuận	Kinh	Không	Phan Rang - Tháp Chàm, Ninh Thuận	0800002014	Phan Văn Khánh	Đặng Thị Oanh	1975-01-12	1978-02-12	Ninh Thuận	Ninh Thuận	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:54	2026-05-22 18:53:38	65130038	Nữ	Ninh Thuận	Khoa Công nghệ thông tin	Công nghệ thông tin	Ninh Thuận	Phan Rang - Tháp Chàm	Ninh Thuận	Phan Rang - Tháp Chàm	2	2023	2023-2027
84	\N	Đặng Gia Khánh	2005-04-13	khanh.dg.65cntt@ntu.edu.vn	0900001443	65.CNTT-1	1	1	Đại học Chính quy	079065130039	2022-07-15	Bộ Công An	Gia Lai	Kinh	Không	Pleiku, Gia Lai	0800002067	Vũ Văn Kiên	Bùi Thị Phương	1975-01-13	1978-02-13	Gia Lai	Gia Lai	Kỹ sư	Lao động tự do	2026-05-22 18:46:54	2026-05-22 18:53:38	65130039	Nam	Gia Lai	Khoa Công nghệ thông tin	Công nghệ thông tin	Gia Lai	Pleiku	Gia Lai	Pleiku	2	2023	2023-2027
85	\N	Đỗ Minh Trang	2005-05-14	trang.dm.65cntt@ntu.edu.vn	0900001480	65.CNTT-1	1	1	Đại học Chính quy	079065130040	2022-08-16	Bộ Công An	Quảng Ngãi	Kinh	Không	Quảng Ngãi, Quảng Ngãi	0800002120	Võ Văn Long	Đỗ Thị Quỳnh	1975-01-14	1978-02-14	Quảng Ngãi	Quảng Ngãi	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:54	2026-05-22 18:53:38	65130040	Nữ	Quảng Ngãi	Khoa Công nghệ thông tin	Công nghệ thông tin	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	2	2023	2023-2027
86	\N	Ngô Thanh Minh	2005-06-15	minh.nt.65cntt@ntu.edu.vn	0900001517	65.CNTT-1	1	1	Đại học Chính quy	079065130041	2022-09-17	Bộ Công An	TP. Hồ Chí Minh	Kinh	Không	Thủ Đức, TP. Hồ Chí Minh	0800002173	Đặng Văn Mạnh	Hồ Thị Thảo	1975-01-15	1978-02-15	TP. Hồ Chí Minh	TP. Hồ Chí Minh	Lao động tự do	Nông dân	2026-05-22 18:46:54	2026-05-22 18:53:38	65130041	Nam	TP. Hồ Chí Minh	Khoa Công nghệ thông tin	Công nghệ thông tin	TP. Hồ Chí Minh	Thủ Đức	TP. Hồ Chí Minh	Thủ Đức	2	2023	2023-2027
87	\N	Lý Bảo Vy	2005-07-16	vy.lb.65cntt@ntu.edu.vn	0900001554	65.CNTT-1	1	1	Đại học Chính quy	079065130042	2022-10-18	Bộ Công An	Phú Yên	Kinh	Không	Tuy Hòa, Phú Yên	0800002226	Bùi Văn Minh	Ngô Thị Trang	1975-01-16	1978-02-16	Phú Yên	Phú Yên	Công nhân	Kinh doanh	2026-05-22 18:46:54	2026-05-22 18:53:38	65130042	Nữ	Phú Yên	Khoa Công nghệ thông tin	Công nghệ thông tin	Phú Yên	Tuy Hòa	Phú Yên	Tuy Hòa	2	2023	2023-2027
88	\N	Trần Đình Phong	2005-08-17	phong.td.65cntt@ntu.edu.vn	0900001591	65.CNTT-1	1	1	Đại học Chính quy	079065130043	2022-11-19	Bộ Công An	Ninh Thuận	Kinh	Không	Phan Rang - Tháp Chàm, Ninh Thuận	0800002279	Đỗ Văn Nam	Dương Thị Trâm	1975-01-17	1978-02-17	Ninh Thuận	Ninh Thuận	Nông dân	Giáo viên	2026-05-22 18:46:55	2026-05-22 18:53:38	65130043	Nam	Ninh Thuận	Khoa Công nghệ thông tin	Công nghệ thông tin	Ninh Thuận	Phan Rang - Tháp Chàm	Ninh Thuận	Phan Rang - Tháp Chàm	2	2023	2023-2027
89	\N	Phạm Diệu Chi	2005-09-18	chi.pd.65cntt@ntu.edu.vn	0900001628	65.CNTT-1	1	1	Đại học Chính quy	079065130044	2022-12-20	Bộ Công An	Gia Lai	Kinh	Không	Pleiku, Gia Lai	0800002332	Hồ Văn Nghĩa	Lý Thị Trúc	1975-01-18	1978-02-18	Gia Lai	Gia Lai	Kinh doanh	Kỹ sư	2026-05-22 18:46:55	2026-05-22 18:53:38	65130044	Nữ	Gia Lai	Khoa Công nghệ thông tin	Công nghệ thông tin	Gia Lai	Pleiku	Gia Lai	Pleiku	2	2023	2023-2027
90	\N	Huỳnh Bảo Sơn	2005-10-19	son.hb.65cntt@ntu.edu.vn	0900001665	65.CNTT-1	1	1	Đại học Chính quy	079065130045	2022-01-21	Bộ Công An	Quảng Ngãi	Kinh	Không	Quảng Ngãi, Quảng Ngãi	0800002385	Ngô Văn Nhật	Nguyễn Thị Tú	1975-01-19	1978-02-19	Quảng Ngãi	Quảng Ngãi	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:55	2026-05-22 18:53:38	65130045	Nam	Quảng Ngãi	Khoa Công nghệ thông tin	Công nghệ thông tin	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	2	2023	2023-2027
91	\N	Vũ Thị Hạnh	2005-11-20	hanh.vt.65cntt@ntu.edu.vn	0900001702	65.CNTT-1	1	1	Đại học Chính quy	079065130046	2022-02-22	Bộ Công An	TP. Hồ Chí Minh	Kinh	Không	Thủ Đức, TP. Hồ Chí Minh	0800002438	Dương Văn Phong	Trần Thị Vy	1975-01-20	1978-02-20	TP. Hồ Chí Minh	TP. Hồ Chí Minh	Kỹ sư	Lao động tự do	2026-05-22 18:46:55	2026-05-22 18:53:38	65130046	Nữ	TP. Hồ Chí Minh	Khoa Công nghệ thông tin	Công nghệ thông tin	TP. Hồ Chí Minh	Thủ Đức	TP. Hồ Chí Minh	Thủ Đức	2	2023	2023-2027
92	\N	Đặng Hữu Thiện	2005-12-21	thien.dh.65cntt@ntu.edu.vn	0900001739	65.CNTT-1	1	1	Đại học Chính quy	079065130047	2022-03-23	Bộ Công An	Phú Yên	Kinh	Không	Tuy Hòa, Phú Yên	0800002491	Lý Văn Phúc	Lê Thị Yến	1975-01-21	1978-02-21	Phú Yên	Phú Yên	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:55	2026-05-22 18:53:38	65130047	Nam	Phú Yên	Khoa Công nghệ thông tin	Công nghệ thông tin	Phú Yên	Tuy Hòa	Phú Yên	Tuy Hòa	2	2023	2023-2027
93	\N	Đỗ Thu Linh	2005-01-22	linh.dt.65cntt@ntu.edu.vn	0900001776	65.CNTT-1	1	1	Đại học Chính quy	079065130048	2022-04-24	Bộ Công An	Ninh Thuận	Kinh	Không	Phan Rang - Tháp Chàm, Ninh Thuận	0800002544	Nguyễn Văn Quân	Phạm Thị Lan	1975-01-22	1978-02-22	Ninh Thuận	Ninh Thuận	Lao động tự do	Nông dân	2026-05-22 18:46:55	2026-05-22 18:53:38	65130048	Nữ	Ninh Thuận	Khoa Công nghệ thông tin	Công nghệ thông tin	Ninh Thuận	Phan Rang - Tháp Chàm	Ninh Thuận	Phan Rang - Tháp Chàm	2	2023	2023-2027
94	\N	Ngô Minh Vinh	2005-02-23	vinh.nm.65cntt@ntu.edu.vn	0900001813	65.CNTT-1	1	1	Đại học Chính quy	079065130049	2022-05-25	Bộ Công An	Gia Lai	Kinh	Không	Pleiku, Gia Lai	0800002597	Trần Văn Quang	Hoàng Thị Anh	1975-01-23	1978-02-23	Gia Lai	Gia Lai	Công nhân	Kinh doanh	2026-05-22 18:46:55	2026-05-22 18:53:38	65130049	Nam	Gia Lai	Khoa Công nghệ thông tin	Công nghệ thông tin	Gia Lai	Pleiku	Gia Lai	Pleiku	2	2023	2023-2027
95	\N	Lý Mỹ Ngân	2005-03-24	ngan.lm.65cntt@ntu.edu.vn	0900001850	65.CNTT-1	1	1	Đại học Chính quy	079065130050	2022-06-01	Bộ Công An	Quảng Ngãi	Kinh	Không	Quảng Ngãi, Quảng Ngãi	0800002650	Lê Văn Sơn	Huỳnh Thị Chi	1975-01-24	1978-02-24	Quảng Ngãi	Quảng Ngãi	Nông dân	Giáo viên	2026-05-22 18:46:55	2026-05-22 18:53:38	65130050	Nữ	Quảng Ngãi	Khoa Công nghệ thông tin	Công nghệ thông tin	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	2	2023	2023-2027
96	\N	Trần Gia Dũng	2005-04-25	dung.tg.65cntt@ntu.edu.vn	0900001887	65.CNTT-1	1	1	Đại học Chính quy	079065130051	2022-07-02	Bộ Công An	TP. Hồ Chí Minh	Kinh	Không	Thủ Đức, TP. Hồ Chí Minh	0800002703	Phạm Văn Tài	Phan Thị Dung	1975-01-25	1978-02-25	TP. Hồ Chí Minh	TP. Hồ Chí Minh	Kinh doanh	Kỹ sư	2026-05-22 18:46:55	2026-05-22 18:53:38	65130051	Nam	TP. Hồ Chí Minh	Khoa Công nghệ thông tin	Công nghệ thông tin	TP. Hồ Chí Minh	Thủ Đức	TP. Hồ Chí Minh	Thủ Đức	2	2023	2023-2027
97	\N	Phạm Minh Oanh	2005-05-26	oanh.pm.65cntt@ntu.edu.vn	0900001924	65.CNTT-1	1	1	Đại học Chính quy	079065130052	2022-08-03	Bộ Công An	Phú Yên	Kinh	Không	Tuy Hòa, Phú Yên	0800002756	Hoàng Văn Thắng	Vũ Thị Giang	1975-01-26	1978-02-26	Phú Yên	Phú Yên	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:55	2026-05-22 18:53:38	65130052	Nữ	Phú Yên	Khoa Công nghệ thông tin	Công nghệ thông tin	Phú Yên	Tuy Hòa	Phú Yên	Tuy Hòa	2	2023	2023-2027
99	\N	Vũ Bảo Trang	2005-07-01	trang.vb.65cntt@ntu.edu.vn	0900001998	65.CNTT-1	1	1	Đại học Chính quy	079065130054	2022-10-05	Bộ Công An	Gia Lai	Kinh	Không	Pleiku, Gia Lai	0800002862	Phan Văn Thiện	Đặng Thị Hạnh	1975-01-01	1978-02-01	Gia Lai	Gia Lai	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:55	2026-05-22 18:53:38	65130054	Nữ	Gia Lai	Khoa Công nghệ thông tin	Công nghệ thông tin	Gia Lai	Pleiku	Gia Lai	Pleiku	2	2023	2023-2027
101	\N	Đỗ Diệu Vy	2005-09-03	vy.dd.65cntt@ntu.edu.vn	0900002072	65.CNTT-1	1	1	Đại học Chính quy	079065130056	2022-12-07	Bộ Công An	TP. Hồ Chí Minh	Kinh	Không	Thủ Đức, TP. Hồ Chí Minh	0800002968	Võ Văn Tuấn	Đỗ Thị Hương	1975-01-03	1978-02-03	TP. Hồ Chí Minh	TP. Hồ Chí Minh	Công nhân	Kinh doanh	2026-05-22 18:46:55	2026-05-22 18:53:38	65130056	Nữ	TP. Hồ Chí Minh	Khoa Công nghệ thông tin	Công nghệ thông tin	TP. Hồ Chí Minh	Thủ Đức	TP. Hồ Chí Minh	Thủ Đức	2	2023	2023-2027
103	\N	Lý Thị Chi	2005-11-05	chi.lt.65cntt@ntu.edu.vn	0900002146	65.CNTT-1	1	1	Đại học Chính quy	079065130058	2022-02-09	Bộ Công An	Ninh Thuận	Kinh	Không	Phan Rang - Tháp Chàm, Ninh Thuận	0800003074	Bùi Văn Vinh	Ngô Thị Linh	1975-01-05	1978-02-05	Ninh Thuận	Ninh Thuận	Kinh doanh	Kỹ sư	2026-05-22 18:46:55	2026-05-22 18:53:38	65130058	Nữ	Ninh Thuận	Khoa Công nghệ thông tin	Công nghệ thông tin	Ninh Thuận	Phan Rang - Tháp Chàm	Ninh Thuận	Phan Rang - Tháp Chàm	2	2023	2023-2027
105	\N	Phạm Thu Hạnh	2005-01-07	hanh.pt.65cntt@ntu.edu.vn	0900002220	65.CNTT-1	1	1	Đại học Chính quy	079065130060	2022-04-11	Bộ Công An	Quảng Ngãi	Kinh	Không	Quảng Ngãi, Quảng Ngãi	0800003180	Hồ Văn Bình	Lý Thị Mai	1975-01-07	1978-02-07	Quảng Ngãi	Quảng Ngãi	Kỹ sư	Lao động tự do	2026-05-22 18:46:55	2026-05-22 18:53:38	65130060	Nữ	Quảng Ngãi	Khoa Công nghệ thông tin	Công nghệ thông tin	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	Quảng Ngãi	2	2023	2023-2027
107	\N	Vũ Mỹ Linh	2005-03-09	linh.vm.65cntt@ntu.edu.vn	0900002294	65.CNTT-1	1	1	Đại học Chính quy	079065130062	2022-06-13	Bộ Công An	Phú Yên	Kinh	Không	Tuy Hòa, Phú Yên	0800003286	Dương Văn Dũng	Trần Thị Ngân	1975-01-09	1978-02-09	Phú Yên	Phú Yên	Lao động tự do	Nông dân	2026-05-22 18:46:55	2026-05-22 18:53:38	65130062	Nữ	Phú Yên	Khoa Công nghệ thông tin	Công nghệ thông tin	Phú Yên	Tuy Hòa	Phú Yên	Tuy Hòa	2	2023	2023-2027
108	\N	Lý Quang An	2005-04-10	an.lq.65cntt@ntu.edu.vn	0900002331	65.CNTT-2	1	1	Đại học Chính quy	079065130063	2022-07-14	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800003339	Lý Văn Đạt	Lê Thị Ngọc	1975-01-10	1978-02-10	Đắk Lắk	Đắk Lắk	Công nhân	Kinh doanh	2026-05-22 18:46:55	2026-05-22 18:53:38	65130063	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	1	2023	2023-2027
109	\N	Trần Gia Loan	2005-05-11	loan.tg.65cntt@ntu.edu.vn	0900002368	65.CNTT-2	1	1	Đại học Chính quy	079065130064	2022-08-15	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800003392	Nguyễn Văn Duy	Phạm Thị Như	1975-01-11	1978-02-11	Lâm Đồng	Lâm Đồng	Nông dân	Giáo viên	2026-05-22 18:46:55	2026-05-22 18:53:38	65130064	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	1	2023	2023-2027
110	\N	Phạm Tuấn Đạt	2005-06-12	dat.pt.65cntt@ntu.edu.vn	0900002405	65.CNTT-2	1	1	Đại học Chính quy	079065130065	2022-09-16	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800003445	Trần Văn Hải	Hoàng Thị Nhi	1975-01-12	1978-02-12	Đà Nẵng	Đà Nẵng	Kinh doanh	Kỹ sư	2026-05-22 18:46:55	2026-05-22 18:53:38	65130065	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	1	2023	2023-2027
111	\N	Huỳnh Khánh Ngọc	2005-07-13	ngoc.hk.65cntt@ntu.edu.vn	0900002442	65.CNTT-2	1	1	Đại học Chính quy	079065130066	2022-10-17	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800003498	Lê Văn Hiếu	Huỳnh Thị Oanh	1975-01-13	1978-02-13	Khánh Hòa	Khánh Hòa	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:55	2026-05-22 18:53:38	65130066	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	1	2023	2023-2027
112	\N	Vũ Anh Hòa	2005-08-14	hoa.va.65cntt@ntu.edu.vn	0900002479	65.CNTT-2	1	1	Đại học Chính quy	079065130067	2022-11-18	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800003551	Phạm Văn Hòa	Phan Thị Phương	1975-01-14	1978-02-14	Bình Định	Bình Định	Kỹ sư	Lao động tự do	2026-05-22 18:46:55	2026-05-22 18:53:38	65130067	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	1	2023	2023-2027
113	\N	Đặng Hoài Phương	2005-09-15	phuong.dh.65cntt@ntu.edu.vn	0900002516	65.CNTT-2	1	1	Đại học Chính quy	079065130068	2022-12-19	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800003604	Hoàng Văn Hưng	Vũ Thị Quỳnh	1975-01-15	1978-02-15	Đắk Lắk	Đắk Lắk	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:55	2026-05-22 18:53:38	65130068	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	1	2023	2023-2027
114	\N	Đỗ Nhật Kiên	2005-10-16	kien.dn.65cntt@ntu.edu.vn	0900002553	65.CNTT-2	1	1	Đại học Chính quy	079065130069	2022-01-20	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800003657	Huỳnh Văn Khang	Võ Thị Thảo	1975-01-16	1978-02-16	Lâm Đồng	Lâm Đồng	Lao động tự do	Nông dân	2026-05-22 18:46:55	2026-05-22 18:53:38	65130069	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	1	2023	2023-2027
115	\N	Ngô Phương Trâm	2005-11-17	tram.np.65cntt@ntu.edu.vn	0900002590	65.CNTT-2	1	1	Đại học Chính quy	079065130070	2022-02-21	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800003710	Phan Văn Khánh	Đặng Thị Trang	1975-01-17	1978-02-17	Đà Nẵng	Đà Nẵng	Công nhân	Kinh doanh	2026-05-22 18:46:55	2026-05-22 18:53:38	65130070	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	1	2023	2023-2027
116	\N	Lý Văn Nam	2005-12-18	nam.lv.65cntt@ntu.edu.vn	0900002627	65.CNTT-2	1	1	Đại học Chính quy	079065130071	2022-03-22	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800003763	Vũ Văn Kiên	Bùi Thị Trâm	1975-01-18	1978-02-18	Khánh Hòa	Khánh Hòa	Nông dân	Giáo viên	2026-05-22 18:46:55	2026-05-22 18:53:38	65130071	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	1	2023	2023-2027
117	\N	Trần Ngọc Yến	2005-01-19	yen.tn.65cntt@ntu.edu.vn	0900002664	65.CNTT-2	1	1	Đại học Chính quy	079065130072	2022-04-23	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800003816	Võ Văn Long	Đỗ Thị Trúc	1975-01-19	1978-02-19	Bình Định	Bình Định	Kinh doanh	Kỹ sư	2026-05-22 18:46:55	2026-05-22 18:53:38	65130072	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	1	2023	2023-2027
118	\N	Phạm Đức Phúc	2005-02-20	phuc.pd.65cntt@ntu.edu.vn	0900002701	65.CNTT-2	1	1	Đại học Chính quy	079065130073	2022-05-24	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800003869	Đặng Văn Mạnh	Hồ Thị Tú	1975-01-20	1978-02-20	Đắk Lắk	Đắk Lắk	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:55	2026-05-22 18:53:38	65130073	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	1	2023	2023-2027
119	\N	Huỳnh Thanh Dung	2005-03-21	dung.ht.65cntt@ntu.edu.vn	0900002738	65.CNTT-2	1	1	Đại học Chính quy	079065130074	2022-06-25	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800003922	Bùi Văn Minh	Ngô Thị Vy	1975-01-21	1978-02-21	Lâm Đồng	Lâm Đồng	Kỹ sư	Lao động tự do	2026-05-22 18:46:55	2026-05-22 18:53:38	65130074	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	1	2023	2023-2027
120	\N	Vũ Quang Tài	2005-04-22	tai.vq.65cntt@ntu.edu.vn	0900002775	65.CNTT-2	1	1	Đại học Chính quy	079065130075	2022-07-01	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800003975	Đỗ Văn Nam	Dương Thị Yến	1975-01-22	1978-02-22	Đà Nẵng	Đà Nẵng	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:55	2026-05-22 18:53:38	65130075	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	1	2023	2023-2027
121	\N	Đặng Gia Hoa	2005-05-23	hoa.dg.65cntt@ntu.edu.vn	0900002812	65.CNTT-2	1	1	Đại học Chính quy	079065130076	2022-08-02	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800004028	Hồ Văn Nghĩa	Lý Thị Lan	1975-01-23	1978-02-23	Khánh Hòa	Khánh Hòa	Lao động tự do	Nông dân	2026-05-22 18:46:55	2026-05-22 18:53:38	65130076	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	1	2023	2023-2027
122	\N	Đỗ Tuấn Trí	2005-06-24	tri.dt.65cntt@ntu.edu.vn	0900002849	65.CNTT-2	1	1	Đại học Chính quy	079065130077	2022-09-03	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800004081	Ngô Văn Nhật	Nguyễn Thị Anh	1975-01-24	1978-02-24	Bình Định	Bình Định	Công nhân	Kinh doanh	2026-05-22 18:46:55	2026-05-22 18:53:38	65130077	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	1	2023	2023-2027
123	\N	Ngô Khánh Loan	2005-07-25	loan.nk.65cntt@ntu.edu.vn	0900002886	65.CNTT-2	1	1	Đại học Chính quy	079065130078	2022-10-04	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800004134	Dương Văn Phong	Trần Thị Chi	1975-01-25	1978-02-25	Đắk Lắk	Đắk Lắk	Nông dân	Giáo viên	2026-05-22 18:46:55	2026-05-22 18:53:38	65130078	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	1	2023	2023-2027
124	\N	Lý Anh An	2005-08-26	an.la.65cntt@ntu.edu.vn	0900002923	65.CNTT-2	1	1	Đại học Chính quy	079065130079	2022-11-05	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800004187	Lý Văn Phúc	Lê Thị Dung	1975-01-26	1978-02-26	Lâm Đồng	Lâm Đồng	Kinh doanh	Kỹ sư	2026-05-22 18:46:55	2026-05-22 18:53:38	65130079	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	1	2023	2023-2027
125	\N	Trần Hoài Ngọc	2005-09-27	ngoc.th.65cntt@ntu.edu.vn	0900002960	65.CNTT-2	1	1	Đại học Chính quy	079065130080	2022-12-06	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800004240	Nguyễn Văn Quân	Phạm Thị Giang	1975-01-27	1978-02-27	Đà Nẵng	Đà Nẵng	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:56	2026-05-22 18:53:38	65130080	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	1	2023	2023-2027
126	\N	Phạm Nhật Đạt	2005-10-01	dat.pn.65cntt@ntu.edu.vn	0900002997	65.CNTT-2	1	1	Đại học Chính quy	079065130081	2022-01-07	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800004293	Trần Văn Quang	Hoàng Thị Hà	1975-01-01	1978-02-01	Khánh Hòa	Khánh Hòa	Kỹ sư	Lao động tự do	2026-05-22 18:46:56	2026-05-22 18:53:38	65130081	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	1	2023	2023-2027
127	\N	Huỳnh Phương Phương	2005-11-02	phuong.hp.65cntt@ntu.edu.vn	0900003034	65.CNTT-2	1	1	Đại học Chính quy	079065130082	2022-02-08	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800004346	Lê Văn Sơn	Huỳnh Thị Hạnh	1975-01-02	1978-02-02	Bình Định	Bình Định	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:56	2026-05-22 18:53:38	65130082	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	1	2023	2023-2027
128	\N	Vũ Văn Hòa	2005-12-03	hoa.vv.65cntt@ntu.edu.vn	0900003071	65.CNTT-2	1	1	Đại học Chính quy	079065130083	2022-03-09	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800004399	Phạm Văn Tài	Phan Thị Hoa	1975-01-03	1978-02-03	Đắk Lắk	Đắk Lắk	Lao động tự do	Nông dân	2026-05-22 18:46:56	2026-05-22 18:53:38	65130083	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	1	2023	2023-2027
129	\N	Đặng Ngọc Trâm	2005-01-04	tram.dn.65cntt@ntu.edu.vn	0900003108	65.CNTT-2	1	1	Đại học Chính quy	079065130084	2022-04-10	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800004452	Hoàng Văn Thắng	Vũ Thị Hương	1975-01-04	1978-02-04	Lâm Đồng	Lâm Đồng	Công nhân	Kinh doanh	2026-05-22 18:46:56	2026-05-22 18:53:38	65130084	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	1	2023	2023-2027
130	\N	Đỗ Đức Kiên	2005-02-05	kien.dd.65cntt@ntu.edu.vn	0900003145	65.CNTT-2	1	1	Đại học Chính quy	079065130085	2022-05-11	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800004505	Huỳnh Văn Thành	Võ Thị Khánh	1975-01-05	1978-02-05	Đà Nẵng	Đà Nẵng	Nông dân	Giáo viên	2026-05-22 18:46:56	2026-05-22 18:53:38	65130085	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	1	2023	2023-2027
131	\N	Ngô Thanh Yến	2005-03-06	yen.nt.65cntt@ntu.edu.vn	0900003182	65.CNTT-2	1	1	Đại học Chính quy	079065130086	2022-06-12	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800004558	Phan Văn Thiện	Đặng Thị Linh	1975-01-06	1978-02-06	Khánh Hòa	Khánh Hòa	Kinh doanh	Kỹ sư	2026-05-22 18:46:56	2026-05-22 18:53:38	65130086	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	1	2023	2023-2027
132	\N	Lý Quang Nam	2005-04-07	nam.lq.65cntt@ntu.edu.vn	0900003219	65.CNTT-2	1	1	Đại học Chính quy	079065130087	2022-07-13	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800004611	Vũ Văn Trí	Bùi Thị Loan	1975-01-07	1978-02-07	Bình Định	Bình Định	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:56	2026-05-22 18:53:38	65130087	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	1	2023	2023-2027
134	\N	Phạm Tuấn Phúc	2005-06-09	phuc.pt.65cntt@ntu.edu.vn	0900003293	65.CNTT-2	1	1	Đại học Chính quy	079065130089	2022-09-15	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800004717	Đặng Văn Việt	Hồ Thị My	1975-01-09	1978-02-09	Lâm Đồng	Lâm Đồng	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:56	2026-05-22 18:53:38	65130089	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	1	2023	2023-2027
135	\N	Huỳnh Khánh Hoa	2005-07-10	hoa.hk.65cntt@ntu.edu.vn	0900003330	65.CNTT-2	1	1	Đại học Chính quy	079065130090	2022-10-16	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800004770	Bùi Văn Vinh	Ngô Thị Ngân	1975-01-10	1978-02-10	Đà Nẵng	Đà Nẵng	Lao động tự do	Nông dân	2026-05-22 18:46:56	2026-05-22 18:53:38	65130090	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	1	2023	2023-2027
136	\N	Vũ Anh Tài	2005-08-11	tai.va.65cntt@ntu.edu.vn	0900003367	65.CNTT-2	1	1	Đại học Chính quy	079065130091	2022-11-17	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800004823	Đỗ Văn An	Dương Thị Ngọc	1975-01-11	1978-02-11	Khánh Hòa	Khánh Hòa	Công nhân	Kinh doanh	2026-05-22 18:46:56	2026-05-22 18:53:38	65130091	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	1	2023	2023-2027
137	\N	Đặng Hoài Loan	2005-09-12	loan.dh.65cntt@ntu.edu.vn	0900003404	65.CNTT-2	1	1	Đại học Chính quy	079065130092	2022-12-18	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800004876	Hồ Văn Bình	Lý Thị Như	1975-01-12	1978-02-12	Bình Định	Bình Định	Nông dân	Giáo viên	2026-05-22 18:46:56	2026-05-22 18:53:38	65130092	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	1	2023	2023-2027
138	\N	Đỗ Nhật Trí	2005-10-13	tri.dn.65cntt@ntu.edu.vn	0900003441	65.CNTT-2	1	1	Đại học Chính quy	079065130093	2022-01-19	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800004929	Ngô Văn Cường	Nguyễn Thị Nhi	1975-01-13	1978-02-13	Đắk Lắk	Đắk Lắk	Kinh doanh	Kỹ sư	2026-05-22 18:46:56	2026-05-22 18:53:38	65130093	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	1	2023	2023-2027
139	\N	Ngô Phương Ngọc	2005-11-14	ngoc.np.65cntt@ntu.edu.vn	0900003478	65.CNTT-2	1	1	Đại học Chính quy	079065130094	2022-02-20	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800004982	Dương Văn Dũng	Trần Thị Oanh	1975-01-14	1978-02-14	Lâm Đồng	Lâm Đồng	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:56	2026-05-22 18:53:38	65130094	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	1	2023	2023-2027
140	\N	Lý Văn An	2005-12-15	an.lv.65cntt@ntu.edu.vn	0900003515	65.CNTT-2	1	1	Đại học Chính quy	079065130095	2022-03-21	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800005035	Lý Văn Đạt	Lê Thị Phương	1975-01-15	1978-02-15	Đà Nẵng	Đà Nẵng	Kỹ sư	Lao động tự do	2026-05-22 18:46:56	2026-05-22 18:53:38	65130095	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	1	2023	2023-2027
141	\N	Trần Ngọc Phương	2005-01-16	phuong.tn.65cntt@ntu.edu.vn	0900003552	65.CNTT-2	1	1	Đại học Chính quy	079065130096	2022-04-22	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800005088	Nguyễn Văn Duy	Phạm Thị Quỳnh	1975-01-16	1978-02-16	Khánh Hòa	Khánh Hòa	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:56	2026-05-22 18:53:38	65130096	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	1	2023	2023-2027
142	\N	Phạm Đức Đạt	2005-02-17	dat.pd.65cntt@ntu.edu.vn	0900003589	65.CNTT-2	1	1	Đại học Chính quy	079065130097	2022-05-23	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800005141	Trần Văn Hải	Hoàng Thị Thảo	1975-01-17	1978-02-17	Bình Định	Bình Định	Lao động tự do	Nông dân	2026-05-22 18:46:56	2026-05-22 18:53:38	65130097	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	1	2023	2023-2027
143	\N	Huỳnh Thanh Trâm	2005-03-18	tram.ht.65cntt@ntu.edu.vn	0900003626	65.CNTT-2	1	1	Đại học Chính quy	079065130098	2022-06-24	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800005194	Lê Văn Hiếu	Huỳnh Thị Trang	1975-01-18	1978-02-18	Đắk Lắk	Đắk Lắk	Công nhân	Kinh doanh	2026-05-22 18:46:56	2026-05-22 18:53:38	65130098	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	1	2023	2023-2027
144	\N	Vũ Quang Hòa	2005-04-19	hoa.vq.65cntt@ntu.edu.vn	0900003663	65.CNTT-2	1	1	Đại học Chính quy	079065130099	2022-07-25	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800005247	Phạm Văn Hòa	Phan Thị Trâm	1975-01-19	1978-02-19	Lâm Đồng	Lâm Đồng	Nông dân	Giáo viên	2026-05-22 18:46:56	2026-05-22 18:53:38	65130099	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	1	2023	2023-2027
145	\N	Đặng Gia Yến	2005-05-20	yen.dg.65cntt@ntu.edu.vn	0900003700	65.CNTT-2	1	1	Đại học Chính quy	079065130100	2022-08-01	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800005300	Hoàng Văn Hưng	Vũ Thị Trúc	1975-01-20	1978-02-20	Đà Nẵng	Đà Nẵng	Kinh doanh	Kỹ sư	2026-05-22 18:46:56	2026-05-22 18:53:38	65130100	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	1	2023	2023-2027
146	\N	Đỗ Tuấn Kiên	2005-06-21	kien.dt.65cntt@ntu.edu.vn	0900003737	65.CNTT-2	1	1	Đại học Chính quy	079065130101	2022-09-02	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800005353	Huỳnh Văn Khang	Võ Thị Tú	1975-01-21	1978-02-21	Khánh Hòa	Khánh Hòa	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:56	2026-05-22 18:53:38	65130101	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	1	2023	2023-2027
147	\N	Ngô Khánh Dung	2005-07-22	dung.nk.65cntt@ntu.edu.vn	0900003774	65.CNTT-2	1	1	Đại học Chính quy	079065130102	2022-10-03	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800005406	Phan Văn Khánh	Đặng Thị Vy	1975-01-22	1978-02-22	Bình Định	Bình Định	Kỹ sư	Lao động tự do	2026-05-22 18:46:56	2026-05-22 18:53:38	65130102	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	1	2023	2023-2027
148	\N	Lý Anh Nam	2005-08-23	nam.la.65cntt@ntu.edu.vn	0900003811	65.CNTT-2	1	1	Đại học Chính quy	079065130103	2022-11-04	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800005459	Vũ Văn Kiên	Bùi Thị Yến	1975-01-23	1978-02-23	Đắk Lắk	Đắk Lắk	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:56	2026-05-22 18:53:38	65130103	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	1	2023	2023-2027
149	\N	Trần Hoài Hoa	2005-09-24	hoa.th.65cntt@ntu.edu.vn	0900003848	65.CNTT-2	1	1	Đại học Chính quy	079065130104	2022-12-05	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800005512	Võ Văn Long	Đỗ Thị Lan	1975-01-24	1978-02-24	Lâm Đồng	Lâm Đồng	Lao động tự do	Nông dân	2026-05-22 18:46:56	2026-05-22 18:53:38	65130104	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	1	2023	2023-2027
150	\N	Phạm Nhật Phúc	2005-10-25	phuc.pn.65cntt@ntu.edu.vn	0900003885	65.CNTT-2	1	1	Đại học Chính quy	079065130105	2022-01-06	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800005565	Đặng Văn Mạnh	Hồ Thị Anh	1975-01-25	1978-02-25	Đà Nẵng	Đà Nẵng	Công nhân	Kinh doanh	2026-05-22 18:46:56	2026-05-22 18:53:38	65130105	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	1	2023	2023-2027
151	\N	Huỳnh Phương Loan	2005-11-26	loan.hp.65cntt@ntu.edu.vn	0900003922	65.CNTT-2	1	1	Đại học Chính quy	079065130106	2022-02-07	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800005618	Bùi Văn Minh	Ngô Thị Chi	1975-01-26	1978-02-26	Khánh Hòa	Khánh Hòa	Nông dân	Giáo viên	2026-05-22 18:46:56	2026-05-22 18:53:38	65130106	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	1	2023	2023-2027
152	\N	Vũ Văn Tài	2005-12-27	tai.vv.65cntt@ntu.edu.vn	0900003959	65.CNTT-2	1	1	Đại học Chính quy	079065130107	2022-03-08	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800005671	Đỗ Văn Nam	Dương Thị Dung	1975-01-27	1978-02-27	Bình Định	Bình Định	Kinh doanh	Kỹ sư	2026-05-22 18:46:56	2026-05-22 18:53:38	65130107	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	1	2023	2023-2027
153	\N	Đặng Ngọc Ngọc	2005-01-01	ngoc.dn.65cntt@ntu.edu.vn	0900003996	65.CNTT-2	1	1	Đại học Chính quy	079065130108	2022-04-09	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800005724	Hồ Văn Nghĩa	Lý Thị Giang	1975-01-01	1978-02-01	Đắk Lắk	Đắk Lắk	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:56	2026-05-22 18:53:38	65130108	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	1	2023	2023-2027
154	\N	Đỗ Đức Trí	2005-02-02	tri.dd.65cntt@ntu.edu.vn	0900004033	65.CNTT-2	1	1	Đại học Chính quy	079065130109	2022-05-10	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800005777	Ngô Văn Nhật	Nguyễn Thị Hà	1975-01-02	1978-02-02	Lâm Đồng	Lâm Đồng	Kỹ sư	Lao động tự do	2026-05-22 18:46:56	2026-05-22 18:53:38	65130109	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	1	2023	2023-2027
155	\N	Ngô Thanh Phương	2005-03-03	phuong.nt.65cntt@ntu.edu.vn	0900004070	65.CNTT-2	1	1	Đại học Chính quy	079065130110	2022-06-11	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800005830	Dương Văn Phong	Trần Thị Hạnh	1975-01-03	1978-02-03	Đà Nẵng	Đà Nẵng	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:56	2026-05-22 18:53:38	65130110	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	1	2023	2023-2027
157	\N	Trần Gia Trâm	2005-05-05	tram.tg.65cntt@ntu.edu.vn	0900004144	65.CNTT-2	1	1	Đại học Chính quy	079065130112	2022-08-13	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800005936	Nguyễn Văn Quân	Phạm Thị Hương	1975-01-05	1978-02-05	Bình Định	Bình Định	Công nhân	Kinh doanh	2026-05-22 18:46:56	2026-05-22 18:53:38	65130112	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	1	2023	2023-2027
159	\N	Huỳnh Khánh Yến	2005-07-07	yen.hk.65cntt@ntu.edu.vn	0900004218	65.CNTT-2	1	1	Đại học Chính quy	079065130114	2022-10-15	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800006042	Lê Văn Sơn	Huỳnh Thị Linh	1975-01-07	1978-02-07	Lâm Đồng	Lâm Đồng	Kinh doanh	Kỹ sư	2026-05-22 18:46:56	2026-05-22 18:53:38	65130114	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	1	2023	2023-2027
161	\N	Đặng Hoài Dung	2005-09-09	dung.dh.65cntt@ntu.edu.vn	0900004292	65.CNTT-2	1	1	Đại học Chính quy	079065130116	2022-12-17	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800006148	Hoàng Văn Thắng	Vũ Thị Mai	1975-01-09	1978-02-09	Khánh Hòa	Khánh Hòa	Kỹ sư	Lao động tự do	2026-05-22 18:46:56	2026-05-22 18:53:38	65130116	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	1	2023	2023-2027
163	\N	Ngô Phương Hoa	2005-11-11	hoa.np.65cntt@ntu.edu.vn	0900004366	65.CNTT-2	1	1	Đại học Chính quy	079065130118	2022-02-19	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800006254	Phan Văn Thiện	Đặng Thị Ngân	1975-01-11	1978-02-11	Đắk Lắk	Đắk Lắk	Lao động tự do	Nông dân	2026-05-22 18:46:57	2026-05-22 18:53:38	65130118	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	1	2023	2023-2027
165	\N	Trần Ngọc Loan	2005-01-13	loan.tn.65cntt@ntu.edu.vn	0900004440	65.CNTT-2	1	1	Đại học Chính quy	079065130120	2022-04-21	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800006360	Võ Văn Tuấn	Đỗ Thị Như	1975-01-13	1978-02-13	Đà Nẵng	Đà Nẵng	Nông dân	Giáo viên	2026-05-22 18:46:57	2026-05-22 18:53:38	65130120	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	1	2023	2023-2027
166	\N	Đặng Nhật Cường	2005-02-14	cuong.dn.65cntt@ntu.edu.vn	0900004477	65.CNTT-3	1	1	Đại học Chính quy	079065130121	2022-05-22	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800006413	Đặng Văn Việt	Hồ Thị Nhi	1975-01-14	1978-02-14	Khánh Hòa	Khánh Hòa	Kinh doanh	Kỹ sư	2026-05-22 18:46:57	2026-05-22 18:53:38	65130121	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	9	2023	2023-2027
167	\N	Đỗ Phương Thảo	2005-03-15	thao.dp.65cntt@ntu.edu.vn	0900004514	65.CNTT-3	1	1	Đại học Chính quy	079065130122	2022-06-23	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800006466	Bùi Văn Vinh	Ngô Thị Oanh	1975-01-15	1978-02-15	Bình Định	Bình Định	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:57	2026-05-22 18:53:38	65130122	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	9	2023	2023-2027
168	\N	Ngô Văn Hải	2005-04-16	hai.nv.65cntt@ntu.edu.vn	0900004551	65.CNTT-3	1	1	Đại học Chính quy	079065130123	2022-07-24	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800006519	Đỗ Văn An	Dương Thị Phương	1975-01-16	1978-02-16	Đắk Lắk	Đắk Lắk	Kỹ sư	Lao động tự do	2026-05-22 18:46:57	2026-05-22 18:53:38	65130123	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	9	2023	2023-2027
169	\N	Lý Ngọc Tú	2005-05-17	tu.ln.65cntt@ntu.edu.vn	0900004588	65.CNTT-3	1	1	Đại học Chính quy	079065130124	2022-08-25	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800006572	Hồ Văn Bình	Lý Thị Quỳnh	1975-01-17	1978-02-17	Lâm Đồng	Lâm Đồng	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:57	2026-05-22 18:53:38	65130124	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	9	2023	2023-2027
170	\N	Trần Đức Khang	2005-06-18	khang.td.65cntt@ntu.edu.vn	0900004625	65.CNTT-3	1	1	Đại học Chính quy	079065130125	2022-09-01	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800006625	Ngô Văn Cường	Nguyễn Thị Thảo	1975-01-18	1978-02-18	Đà Nẵng	Đà Nẵng	Lao động tự do	Nông dân	2026-05-22 18:46:57	2026-05-22 18:53:38	65130125	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	9	2023	2023-2027
171	\N	Phạm Thanh Anh	2005-07-19	anh.pt.65cntt@ntu.edu.vn	0900004662	65.CNTT-3	1	1	Đại học Chính quy	079065130126	2022-10-02	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800006678	Dương Văn Dũng	Trần Thị Trang	1975-01-19	1978-02-19	Khánh Hòa	Khánh Hòa	Công nhân	Kinh doanh	2026-05-22 18:46:57	2026-05-22 18:53:38	65130126	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	9	2023	2023-2027
172	\N	Huỳnh Quang Mạnh	2005-08-20	manh.hq.65cntt@ntu.edu.vn	0900004699	65.CNTT-3	1	1	Đại học Chính quy	079065130127	2022-11-03	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800006731	Lý Văn Đạt	Lê Thị Trâm	1975-01-20	1978-02-20	Bình Định	Bình Định	Nông dân	Giáo viên	2026-05-22 18:46:57	2026-05-22 18:53:38	65130127	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	9	2023	2023-2027
173	\N	Vũ Gia Hà	2005-09-21	ha.vg.65cntt@ntu.edu.vn	0900004736	65.CNTT-3	1	1	Đại học Chính quy	079065130128	2022-12-04	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800006784	Nguyễn Văn Duy	Phạm Thị Trúc	1975-01-21	1978-02-21	Đắk Lắk	Đắk Lắk	Kinh doanh	Kỹ sư	2026-05-22 18:46:57	2026-05-22 18:53:38	65130128	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	9	2023	2023-2027
174	\N	Đặng Tuấn Nhật	2005-10-22	nhat.dt.65cntt@ntu.edu.vn	0900004773	65.CNTT-3	1	1	Đại học Chính quy	079065130129	2022-01-05	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800006837	Trần Văn Hải	Hoàng Thị Tú	1975-01-22	1978-02-22	Lâm Đồng	Lâm Đồng	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:57	2026-05-22 18:53:38	65130129	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	9	2023	2023-2027
175	\N	Đỗ Khánh Khánh	2005-11-23	khanh.dk.65cntt@ntu.edu.vn	0900004810	65.CNTT-3	1	1	Đại học Chính quy	079065130130	2022-02-06	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800006890	Lê Văn Hiếu	Huỳnh Thị Vy	1975-01-23	1978-02-23	Đà Nẵng	Đà Nẵng	Kỹ sư	Lao động tự do	2026-05-22 18:46:57	2026-05-22 18:53:38	65130130	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	9	2023	2023-2027
176	\N	Ngô Anh Quang	2005-12-24	quang.na.65cntt@ntu.edu.vn	0900004847	65.CNTT-3	1	1	Đại học Chính quy	079065130131	2022-03-07	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800006943	Phạm Văn Hòa	Phan Thị Yến	1975-01-24	1978-02-24	Khánh Hòa	Khánh Hòa	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:57	2026-05-22 18:53:38	65130131	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	9	2023	2023-2027
177	\N	Lý Hoài My	2005-01-25	my.lh.65cntt@ntu.edu.vn	0900004884	65.CNTT-3	1	1	Đại học Chính quy	079065130132	2022-04-08	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800006996	Hoàng Văn Hưng	Vũ Thị Lan	1975-01-25	1978-02-25	Bình Định	Bình Định	Lao động tự do	Nông dân	2026-05-22 18:46:57	2026-05-22 18:53:38	65130132	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	9	2023	2023-2027
178	\N	Trần Nhật Thành	2005-02-26	thanh.tn.65cntt@ntu.edu.vn	0900004921	65.CNTT-3	1	1	Đại học Chính quy	079065130133	2022-05-09	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800007049	Huỳnh Văn Khang	Võ Thị Anh	1975-01-26	1978-02-26	Đắk Lắk	Đắk Lắk	Công nhân	Kinh doanh	2026-05-22 18:46:57	2026-05-22 18:53:38	65130133	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	9	2023	2023-2027
179	\N	Phạm Phương Nhi	2005-03-27	nhi.pp.65cntt@ntu.edu.vn	0900004958	65.CNTT-3	1	1	Đại học Chính quy	079065130134	2022-06-10	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800007102	Phan Văn Khánh	Đặng Thị Chi	1975-01-27	1978-02-27	Lâm Đồng	Lâm Đồng	Nông dân	Giáo viên	2026-05-22 18:46:57	2026-05-22 18:53:38	65130134	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	9	2023	2023-2027
180	\N	Huỳnh Văn Việt	2005-04-01	viet.hv.65cntt@ntu.edu.vn	0900004995	65.CNTT-3	1	1	Đại học Chính quy	079065130135	2022-07-11	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800007155	Vũ Văn Kiên	Bùi Thị Dung	1975-01-01	1978-02-01	Đà Nẵng	Đà Nẵng	Kinh doanh	Kỹ sư	2026-05-22 18:46:57	2026-05-22 18:53:38	65130135	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	9	2023	2023-2027
181	\N	Vũ Ngọc Thảo	2005-05-02	thao.vn.65cntt@ntu.edu.vn	0900005032	65.CNTT-3	1	1	Đại học Chính quy	079065130136	2022-08-12	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800007208	Võ Văn Long	Đỗ Thị Giang	1975-01-02	1978-02-02	Khánh Hòa	Khánh Hòa	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:57	2026-05-22 18:53:38	65130136	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	9	2023	2023-2027
182	\N	Đặng Đức Cường	2005-06-03	cuong.dd.65cntt@ntu.edu.vn	0900005069	65.CNTT-3	1	1	Đại học Chính quy	079065130137	2022-09-13	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800007261	Đặng Văn Mạnh	Hồ Thị Hà	1975-01-03	1978-02-03	Bình Định	Bình Định	Kỹ sư	Lao động tự do	2026-05-22 18:46:57	2026-05-22 18:53:38	65130137	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	9	2023	2023-2027
183	\N	Đỗ Thanh Tú	2005-07-04	tu.dt.65cntt@ntu.edu.vn	0900005106	65.CNTT-3	1	1	Đại học Chính quy	079065130138	2022-10-14	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800007314	Bùi Văn Minh	Ngô Thị Hạnh	1975-01-04	1978-02-04	Đắk Lắk	Đắk Lắk	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:57	2026-05-22 18:53:38	65130138	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	9	2023	2023-2027
184	\N	Ngô Quang Hải	2005-08-05	hai.nq.65cntt@ntu.edu.vn	0900005143	65.CNTT-3	1	1	Đại học Chính quy	079065130139	2022-11-15	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800007367	Đỗ Văn Nam	Dương Thị Hoa	1975-01-05	1978-02-05	Lâm Đồng	Lâm Đồng	Lao động tự do	Nông dân	2026-05-22 18:46:57	2026-05-22 18:53:38	65130139	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	9	2023	2023-2027
185	\N	Lý Gia Anh	2005-09-06	anh.lg.65cntt@ntu.edu.vn	0900005180	65.CNTT-3	1	1	Đại học Chính quy	079065130140	2022-12-16	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800007420	Hồ Văn Nghĩa	Lý Thị Hương	1975-01-06	1978-02-06	Đà Nẵng	Đà Nẵng	Công nhân	Kinh doanh	2026-05-22 18:46:57	2026-05-22 18:53:38	65130140	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	9	2023	2023-2027
186	\N	Trần Tuấn Khang	2005-10-07	khang.tt.65cntt@ntu.edu.vn	0900005217	65.CNTT-3	1	1	Đại học Chính quy	079065130141	2022-01-17	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800007473	Ngô Văn Nhật	Nguyễn Thị Khánh	1975-01-07	1978-02-07	Khánh Hòa	Khánh Hòa	Nông dân	Giáo viên	2026-05-22 18:46:57	2026-05-22 18:53:38	65130141	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	9	2023	2023-2027
187	\N	Phạm Khánh Hà	2005-11-08	ha.pk.65cntt@ntu.edu.vn	0900005254	65.CNTT-3	1	1	Đại học Chính quy	079065130142	2022-02-18	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800007526	Dương Văn Phong	Trần Thị Linh	1975-01-08	1978-02-08	Bình Định	Bình Định	Kinh doanh	Kỹ sư	2026-05-22 18:46:57	2026-05-22 18:53:38	65130142	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	9	2023	2023-2027
188	\N	Huỳnh Anh Mạnh	2005-12-09	manh.ha.65cntt@ntu.edu.vn	0900005291	65.CNTT-3	1	1	Đại học Chính quy	079065130143	2022-03-19	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800007579	Lý Văn Phúc	Lê Thị Loan	1975-01-09	1978-02-09	Đắk Lắk	Đắk Lắk	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:57	2026-05-22 18:53:38	65130143	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	9	2023	2023-2027
189	\N	Vũ Hoài Khánh	2005-01-10	khanh.vh.65cntt@ntu.edu.vn	0900005328	65.CNTT-3	1	1	Đại học Chính quy	079065130144	2022-04-20	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800007632	Nguyễn Văn Quân	Phạm Thị Mai	1975-01-10	1978-02-10	Lâm Đồng	Lâm Đồng	Kỹ sư	Lao động tự do	2026-05-22 18:46:57	2026-05-22 18:53:38	65130144	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	9	2023	2023-2027
190	\N	Đặng Nhật Nhật	2005-02-11	nhat.dn.65cntt@ntu.edu.vn	0900005365	65.CNTT-3	1	1	Đại học Chính quy	079065130145	2022-05-21	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800007685	Trần Văn Quang	Hoàng Thị My	1975-01-11	1978-02-11	Đà Nẵng	Đà Nẵng	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:57	2026-05-22 18:53:38	65130145	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	9	2023	2023-2027
191	\N	Đỗ Phương My	2005-03-12	my.dp.65cntt@ntu.edu.vn	0900005402	65.CNTT-3	1	1	Đại học Chính quy	079065130146	2022-06-22	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800007738	Lê Văn Sơn	Huỳnh Thị Ngân	1975-01-12	1978-02-12	Khánh Hòa	Khánh Hòa	Lao động tự do	Nông dân	2026-05-22 18:46:57	2026-05-22 18:53:38	65130146	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	9	2023	2023-2027
192	\N	Ngô Văn Quang	2005-04-13	quang.nv.65cntt@ntu.edu.vn	0900005439	65.CNTT-3	1	1	Đại học Chính quy	079065130147	2022-07-23	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800007791	Phạm Văn Tài	Phan Thị Ngọc	1975-01-13	1978-02-13	Bình Định	Bình Định	Công nhân	Kinh doanh	2026-05-22 18:46:57	2026-05-22 18:53:38	65130147	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	9	2023	2023-2027
193	\N	Lý Ngọc Nhi	2005-05-14	nhi.ln.65cntt@ntu.edu.vn	0900005476	65.CNTT-3	1	1	Đại học Chính quy	079065130148	2022-08-24	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800007844	Hoàng Văn Thắng	Vũ Thị Như	1975-01-14	1978-02-14	Đắk Lắk	Đắk Lắk	Nông dân	Giáo viên	2026-05-22 18:46:57	2026-05-22 18:53:38	65130148	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	9	2023	2023-2027
194	\N	Trần Đức Thành	2005-06-15	thanh.td.65cntt@ntu.edu.vn	0900005513	65.CNTT-3	1	1	Đại học Chính quy	079065130149	2022-09-25	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800007897	Huỳnh Văn Thành	Võ Thị Nhi	1975-01-15	1978-02-15	Lâm Đồng	Lâm Đồng	Kinh doanh	Kỹ sư	2026-05-22 18:46:57	2026-05-22 18:53:38	65130149	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	9	2023	2023-2027
195	\N	Phạm Thanh Thảo	2005-07-16	thao.pt.65cntt@ntu.edu.vn	0900005550	65.CNTT-3	1	1	Đại học Chính quy	079065130150	2022-10-01	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800007950	Phan Văn Thiện	Đặng Thị Oanh	1975-01-16	1978-02-16	Đà Nẵng	Đà Nẵng	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:57	2026-05-22 18:53:38	65130150	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	9	2023	2023-2027
196	\N	Huỳnh Quang Việt	2005-08-17	viet.hq.65cntt@ntu.edu.vn	0900005587	65.CNTT-3	1	1	Đại học Chính quy	079065130151	2022-11-02	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800008003	Vũ Văn Trí	Bùi Thị Phương	1975-01-17	1978-02-17	Khánh Hòa	Khánh Hòa	Kỹ sư	Lao động tự do	2026-05-22 18:46:57	2026-05-22 18:53:38	65130151	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	9	2023	2023-2027
197	\N	Vũ Gia Tú	2005-09-18	tu.vg.65cntt@ntu.edu.vn	0900005624	65.CNTT-3	1	1	Đại học Chính quy	079065130152	2022-12-03	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800008056	Võ Văn Tuấn	Đỗ Thị Quỳnh	1975-01-18	1978-02-18	Bình Định	Bình Định	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:57	2026-05-22 18:53:38	65130152	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	9	2023	2023-2027
198	\N	Đặng Tuấn Cường	2005-10-19	cuong.dt.65cntt@ntu.edu.vn	0900005661	65.CNTT-3	1	1	Đại học Chính quy	079065130153	2022-01-04	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800008109	Đặng Văn Việt	Hồ Thị Thảo	1975-01-19	1978-02-19	Đắk Lắk	Đắk Lắk	Lao động tự do	Nông dân	2026-05-22 18:46:57	2026-05-22 18:53:38	65130153	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	9	2023	2023-2027
199	\N	Đỗ Khánh Anh	2005-11-20	anh.dk.65cntt@ntu.edu.vn	0900005698	65.CNTT-3	1	1	Đại học Chính quy	079065130154	2022-02-05	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800008162	Bùi Văn Vinh	Ngô Thị Trang	1975-01-20	1978-02-20	Lâm Đồng	Lâm Đồng	Công nhân	Kinh doanh	2026-05-22 18:46:57	2026-05-22 18:53:38	65130154	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	9	2023	2023-2027
200	\N	Ngô Anh Hải	2005-12-21	hai.na.65cntt@ntu.edu.vn	0900005735	65.CNTT-3	1	1	Đại học Chính quy	079065130155	2022-03-06	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800008215	Đỗ Văn An	Dương Thị Trâm	1975-01-21	1978-02-21	Đà Nẵng	Đà Nẵng	Nông dân	Giáo viên	2026-05-22 18:46:57	2026-05-22 18:53:38	65130155	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	9	2023	2023-2027
201	\N	Lý Hoài Hà	2005-01-22	ha.lh.65cntt@ntu.edu.vn	0900005772	65.CNTT-3	1	1	Đại học Chính quy	079065130156	2022-04-07	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800008268	Hồ Văn Bình	Lý Thị Trúc	1975-01-22	1978-02-22	Khánh Hòa	Khánh Hòa	Kinh doanh	Kỹ sư	2026-05-22 18:46:58	2026-05-22 18:53:38	65130156	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	9	2023	2023-2027
202	\N	Trần Nhật Khang	2005-02-23	khang.tn.65cntt@ntu.edu.vn	0900005809	65.CNTT-3	1	1	Đại học Chính quy	079065130157	2022-05-08	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800008321	Ngô Văn Cường	Nguyễn Thị Tú	1975-01-23	1978-02-23	Bình Định	Bình Định	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:58	2026-05-22 18:53:38	65130157	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	9	2023	2023-2027
203	\N	Phạm Phương Khánh	2005-03-24	khanh.pp.65cntt@ntu.edu.vn	0900005846	65.CNTT-3	1	1	Đại học Chính quy	079065130158	2022-06-09	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800008374	Dương Văn Dũng	Trần Thị Vy	1975-01-24	1978-02-24	Đắk Lắk	Đắk Lắk	Kỹ sư	Lao động tự do	2026-05-22 18:46:58	2026-05-22 18:53:38	65130158	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	9	2023	2023-2027
204	\N	Huỳnh Văn Mạnh	2005-04-25	manh.hv.65cntt@ntu.edu.vn	0900005883	65.CNTT-3	1	1	Đại học Chính quy	079065130159	2022-07-10	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800008427	Lý Văn Đạt	Lê Thị Yến	1975-01-25	1978-02-25	Lâm Đồng	Lâm Đồng	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:58	2026-05-22 18:53:38	65130159	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	9	2023	2023-2027
205	\N	Vũ Ngọc My	2005-05-26	my.vn.65cntt@ntu.edu.vn	0900005920	65.CNTT-3	1	1	Đại học Chính quy	079065130160	2022-08-11	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800008480	Nguyễn Văn Duy	Phạm Thị Lan	1975-01-26	1978-02-26	Đà Nẵng	Đà Nẵng	Lao động tự do	Nông dân	2026-05-22 18:46:58	2026-05-22 18:53:38	65130160	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	9	2023	2023-2027
206	\N	Đặng Đức Nhật	2005-06-27	nhat.dd.65cntt@ntu.edu.vn	0900005957	65.CNTT-3	1	1	Đại học Chính quy	079065130161	2022-09-12	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800008533	Trần Văn Hải	Hoàng Thị Anh	1975-01-27	1978-02-27	Khánh Hòa	Khánh Hòa	Công nhân	Kinh doanh	2026-05-22 18:46:58	2026-05-22 18:53:38	65130161	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	9	2023	2023-2027
207	\N	Đỗ Thanh Nhi	2005-07-01	nhi.dt.65cntt@ntu.edu.vn	0900005994	65.CNTT-3	1	1	Đại học Chính quy	079065130162	2022-10-13	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800008586	Lê Văn Hiếu	Huỳnh Thị Chi	1975-01-01	1978-02-01	Bình Định	Bình Định	Nông dân	Giáo viên	2026-05-22 18:46:58	2026-05-22 18:53:38	65130162	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	9	2023	2023-2027
208	\N	Ngô Quang Quang	2005-08-02	quang.nq.65cntt@ntu.edu.vn	0900006031	65.CNTT-3	1	1	Đại học Chính quy	079065130163	2022-11-14	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800008639	Phạm Văn Hòa	Phan Thị Dung	1975-01-02	1978-02-02	Đắk Lắk	Đắk Lắk	Kinh doanh	Kỹ sư	2026-05-22 18:46:58	2026-05-22 18:53:38	65130163	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	9	2023	2023-2027
209	\N	Lý Gia Thảo	2005-09-03	thao.lg.65cntt@ntu.edu.vn	0900006068	65.CNTT-3	1	1	Đại học Chính quy	079065130164	2022-12-15	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800008692	Hoàng Văn Hưng	Vũ Thị Giang	1975-01-03	1978-02-03	Lâm Đồng	Lâm Đồng	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:58	2026-05-22 18:53:38	65130164	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	9	2023	2023-2027
210	\N	Trần Tuấn Thành	2005-10-04	thanh.tt.65cntt@ntu.edu.vn	0900006105	65.CNTT-3	1	1	Đại học Chính quy	079065130165	2022-01-16	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800008745	Huỳnh Văn Khang	Võ Thị Hà	1975-01-04	1978-02-04	Đà Nẵng	Đà Nẵng	Kỹ sư	Lao động tự do	2026-05-22 18:46:58	2026-05-22 18:53:38	65130165	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	9	2023	2023-2027
211	\N	Phạm Khánh Tú	2005-11-05	tu.pk.65cntt@ntu.edu.vn	0900006142	65.CNTT-3	1	1	Đại học Chính quy	079065130166	2022-02-17	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800008798	Phan Văn Khánh	Đặng Thị Hạnh	1975-01-05	1978-02-05	Khánh Hòa	Khánh Hòa	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:58	2026-05-22 18:53:38	65130166	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	9	2023	2023-2027
212	\N	Huỳnh Anh Việt	2005-12-06	viet.ha.65cntt@ntu.edu.vn	0900006179	65.CNTT-3	1	1	Đại học Chính quy	079065130167	2022-03-18	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800008851	Vũ Văn Kiên	Bùi Thị Hoa	1975-01-06	1978-02-06	Bình Định	Bình Định	Lao động tự do	Nông dân	2026-05-22 18:46:58	2026-05-22 18:53:38	65130167	Nam	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	9	2023	2023-2027
213	\N	Vũ Hoài Anh	2005-01-07	anh.vh.65cntt@ntu.edu.vn	0900006216	65.CNTT-3	1	1	Đại học Chính quy	079065130168	2022-04-19	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800008904	Võ Văn Long	Đỗ Thị Hương	1975-01-07	1978-02-07	Đắk Lắk	Đắk Lắk	Công nhân	Kinh doanh	2026-05-22 18:46:58	2026-05-22 18:53:38	65130168	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Công nghệ thông tin	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	9	2023	2023-2027
215	\N	Đỗ Phương Hà	2005-03-09	ha.dp.65cntt@ntu.edu.vn	0900006290	65.CNTT-3	1	1	Đại học Chính quy	079065130170	2022-06-21	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800009010	Bùi Văn Minh	Ngô Thị Linh	1975-01-09	1978-02-09	Đà Nẵng	Đà Nẵng	Kinh doanh	Kỹ sư	2026-05-22 18:46:58	2026-05-22 18:53:38	65130170	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	9	2023	2023-2027
217	\N	Lý Ngọc Khánh	2005-05-11	khanh.ln.65cntt@ntu.edu.vn	0900006364	65.CNTT-3	1	1	Đại học Chính quy	079065130172	2022-08-23	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800009116	Hồ Văn Nghĩa	Lý Thị Mai	1975-01-11	1978-02-11	Bình Định	Bình Định	Kỹ sư	Lao động tự do	2026-05-22 18:46:58	2026-05-22 18:53:38	65130172	Nữ	Bình Định	Khoa Công nghệ thông tin	Công nghệ thông tin	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	9	2023	2023-2027
219	\N	Phạm Thanh My	2005-07-13	my.pt.65cntt@ntu.edu.vn	0900006438	65.CNTT-3	1	1	Đại học Chính quy	079065130174	2022-10-25	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800009222	Dương Văn Phong	Trần Thị Ngân	1975-01-13	1978-02-13	Lâm Đồng	Lâm Đồng	Lao động tự do	Nông dân	2026-05-22 18:46:58	2026-05-22 18:53:38	65130174	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	9	2023	2023-2027
221	\N	Vũ Gia Nhi	2005-09-15	nhi.vg.65cntt@ntu.edu.vn	0900006512	65.CNTT-3	1	1	Đại học Chính quy	079065130176	2022-12-02	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800009328	Nguyễn Văn Quân	Phạm Thị Như	1975-01-15	1978-02-15	Khánh Hòa	Khánh Hòa	Nông dân	Giáo viên	2026-05-22 18:46:58	2026-05-22 18:53:38	65130176	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	9	2023	2023-2027
223	\N	Lê Minh Phương	2005-11-17	phuong.lm.65cntt@ntu.edu.vn	0900006586	65.CNTT-CLC	43	1	Đại học Chính quy	079065130178	2022-02-04	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800009434	Lê Văn Sơn	Huỳnh Thị Oanh	1975-01-17	1978-02-17	Lâm Đồng	Lâm Đồng	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:58	2026-05-25 16:28:19	65130178	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	8	2023	2023-2027
224	\N	Hoàng Thanh Trí	2005-12-18	tri.ht.65cntt@ntu.edu.vn	0900006623	65.CNTT-CLC	43	1	Đại học Chính quy	079065130179	2022-03-05	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800009487	Phạm Văn Tài	Phan Thị Phương	1975-01-18	1978-02-18	Đà Nẵng	Đà Nẵng	Kỹ sư	Lao động tự do	2026-05-22 18:46:58	2026-05-25 16:28:19	65130179	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	8	2023	2023-2027
225	\N	Phan Bảo Trâm	2005-01-19	tram.pb.65cntt@ntu.edu.vn	0900006660	65.CNTT-CLC	43	1	Đại học Chính quy	079065130180	2022-04-06	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800009540	Hoàng Văn Thắng	Vũ Thị Quỳnh	1975-01-19	1978-02-19	Khánh Hòa	Khánh Hòa	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:58	2026-05-25 16:28:19	65130180	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Công nghệ thông tin (Chương trình đào tạo đặc biệt)	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	8	2023	2023-2027
263	\N	Bùi Mỹ Khánh	2005-03-03	khanh.bm.65ttql@ntu.edu.vn	0900008066	65.TTQL-1	44	1	Đại học Chính quy	079065130218	2022-06-19	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800011554	Bùi Văn Vinh	Ngô Thị Chi	1975-01-03	1978-02-03	Bình Định	Bình Định	Nông dân	Giáo viên	2026-05-22 18:46:59	2026-05-22 18:53:38	65130218	Nữ	Bình Định	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	14	2023	2023-2027
264	\N	Hồ Gia Khang	2005-04-04	khang.hg.65ttql@ntu.edu.vn	0900008103	65.TTQL-1	44	1	Đại học Chính quy	079065130219	2022-07-20	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800011607	Đỗ Văn An	Dương Thị Dung	1975-01-04	1978-02-04	Đắk Lắk	Đắk Lắk	Kinh doanh	Kỹ sư	2026-05-22 18:46:59	2026-05-22 18:53:38	65130219	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	14	2023	2023-2027
265	\N	Dương Minh My	2005-05-05	my.dm.65ttql@ntu.edu.vn	0900008140	65.TTQL-1	44	1	Đại học Chính quy	079065130220	2022-08-21	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800011660	Hồ Văn Bình	Lý Thị Giang	1975-01-05	1978-02-05	Lâm Đồng	Lâm Đồng	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:59	2026-05-22 18:53:38	65130220	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	14	2023	2023-2027
266	\N	Nguyễn Thanh Mạnh	2005-06-06	manh.nt.65ttql@ntu.edu.vn	0900008177	65.TTQL-1	44	1	Đại học Chính quy	079065130221	2022-09-22	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800011713	Ngô Văn Cường	Nguyễn Thị Hà	1975-01-06	1978-02-06	Đà Nẵng	Đà Nẵng	Kỹ sư	Lao động tự do	2026-05-22 18:46:59	2026-05-22 18:53:38	65130221	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	14	2023	2023-2027
267	\N	Lê Bảo Nhi	2005-07-07	nhi.lb.65ttql@ntu.edu.vn	0900008214	65.TTQL-1	44	1	Đại học Chính quy	079065130222	2022-10-23	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800011766	Dương Văn Dũng	Trần Thị Hạnh	1975-01-07	1978-02-07	Khánh Hòa	Khánh Hòa	Nhân viên văn phòng	Công nhân	2026-05-22 18:46:59	2026-05-22 18:53:38	65130222	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	14	2023	2023-2027
268	\N	Hoàng Đình Nhật	2005-08-08	nhat.hd.65ttql@ntu.edu.vn	0900008251	65.TTQL-1	44	1	Đại học Chính quy	079065130223	2022-11-24	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800011819	Lý Văn Đạt	Lê Thị Hoa	1975-01-08	1978-02-08	Bình Định	Bình Định	Lao động tự do	Nông dân	2026-05-22 18:46:59	2026-05-22 18:53:38	65130223	Nam	Bình Định	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	14	2023	2023-2027
269	\N	Phan Diệu Thảo	2005-09-09	thao.pd.65ttql@ntu.edu.vn	0900008288	65.TTQL-1	44	1	Đại học Chính quy	079065130224	2022-12-25	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800011872	Nguyễn Văn Duy	Phạm Thị Hương	1975-01-09	1978-02-09	Đắk Lắk	Đắk Lắk	Công nhân	Kinh doanh	2026-05-22 18:46:59	2026-05-22 18:53:38	65130224	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	14	2023	2023-2027
270	\N	Võ Bảo Quang	2005-10-10	quang.vb.65ttql@ntu.edu.vn	0900008325	65.TTQL-1	44	1	Đại học Chính quy	079065130225	2022-01-01	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800011925	Trần Văn Hải	Hoàng Thị Khánh	1975-01-10	1978-02-10	Lâm Đồng	Lâm Đồng	Nông dân	Giáo viên	2026-05-22 18:46:59	2026-05-22 18:53:38	65130225	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	14	2023	2023-2027
271	\N	Bùi Thị Tú	2005-11-11	tu.bt.65ttql@ntu.edu.vn	0900008362	65.TTQL-1	44	1	Đại học Chính quy	079065130226	2022-02-02	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800011978	Lê Văn Hiếu	Huỳnh Thị Linh	1975-01-11	1978-02-11	Đà Nẵng	Đà Nẵng	Kinh doanh	Kỹ sư	2026-05-22 18:46:59	2026-05-22 18:53:38	65130226	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	14	2023	2023-2027
272	\N	Hồ Hữu Thành	2005-12-12	thanh.hh.65ttql@ntu.edu.vn	0900008399	65.TTQL-1	44	1	Đại học Chính quy	079065130227	2022-03-03	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800012031	Phạm Văn Hòa	Phan Thị Loan	1975-01-12	1978-02-12	Khánh Hòa	Khánh Hòa	Giáo viên	Nhân viên văn phòng	2026-05-22 18:46:59	2026-05-22 18:53:38	65130227	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	14	2023	2023-2027
273	\N	Dương Thu Anh	2005-01-13	anh.dt.65ttql@ntu.edu.vn	0900008436	65.TTQL-1	44	1	Đại học Chính quy	079065130228	2022-04-04	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800012084	Hoàng Văn Hưng	Vũ Thị Mai	1975-01-13	1978-02-13	Bình Định	Bình Định	Kỹ sư	Lao động tự do	2026-05-22 18:47:00	2026-05-22 18:53:38	65130228	Nữ	Bình Định	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	14	2023	2023-2027
274	\N	Nguyễn Minh Việt	2005-02-14	viet.nm.65ttql@ntu.edu.vn	0900008473	65.TTQL-1	44	1	Đại học Chính quy	079065130229	2022-05-05	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800012137	Huỳnh Văn Khang	Võ Thị My	1975-01-14	1978-02-14	Đắk Lắk	Đắk Lắk	Nhân viên văn phòng	Công nhân	2026-05-22 18:47:00	2026-05-22 18:53:38	65130229	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	14	2023	2023-2027
275	\N	Lê Mỹ Hà	2005-03-15	ha.lm.65ttql@ntu.edu.vn	0900008510	65.TTQL-1	44	1	Đại học Chính quy	079065130230	2022-06-06	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800012190	Phan Văn Khánh	Đặng Thị Ngân	1975-01-15	1978-02-15	Lâm Đồng	Lâm Đồng	Lao động tự do	Nông dân	2026-05-22 18:47:00	2026-05-22 18:53:38	65130230	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	14	2023	2023-2027
276	\N	Hoàng Gia Cường	2005-04-16	cuong.hg.65ttql@ntu.edu.vn	0900008547	65.TTQL-1	44	1	Đại học Chính quy	079065130231	2022-07-07	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800012243	Vũ Văn Kiên	Bùi Thị Ngọc	1975-01-16	1978-02-16	Đà Nẵng	Đà Nẵng	Công nhân	Kinh doanh	2026-05-22 18:47:00	2026-05-22 18:53:38	65130231	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	14	2023	2023-2027
277	\N	Phan Minh Khánh	2005-05-17	khanh.pm.65ttql@ntu.edu.vn	0900008584	65.TTQL-1	44	1	Đại học Chính quy	079065130232	2022-08-08	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800012296	Võ Văn Long	Đỗ Thị Như	1975-01-17	1978-02-17	Khánh Hòa	Khánh Hòa	Nông dân	Giáo viên	2026-05-22 18:47:00	2026-05-22 18:53:38	65130232	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	14	2023	2023-2027
278	\N	Võ Thanh Hải	2005-06-18	hai.vt.65ttql@ntu.edu.vn	0900008621	65.TTQL-1	44	1	Đại học Chính quy	079065130233	2022-09-09	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800012349	Đặng Văn Mạnh	Hồ Thị Nhi	1975-01-18	1978-02-18	Bình Định	Bình Định	Kinh doanh	Kỹ sư	2026-05-22 18:47:00	2026-05-22 18:53:38	65130233	Nam	Bình Định	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	14	2023	2023-2027
279	\N	Bùi Bảo My	2005-07-19	my.bb.65ttql@ntu.edu.vn	0900008658	65.TTQL-1	44	1	Đại học Chính quy	079065130234	2022-10-10	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800012402	Bùi Văn Minh	Ngô Thị Oanh	1975-01-19	1978-02-19	Đắk Lắk	Đắk Lắk	Giáo viên	Nhân viên văn phòng	2026-05-22 18:47:00	2026-05-22 18:53:38	65130234	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	14	2023	2023-2027
280	\N	Hồ Đình Khang	2005-08-20	khang.hd.65ttql@ntu.edu.vn	0900008695	65.TTQL-1	44	1	Đại học Chính quy	079065130235	2022-11-11	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800012455	Đỗ Văn Nam	Dương Thị Phương	1975-01-20	1978-02-20	Lâm Đồng	Lâm Đồng	Kỹ sư	Lao động tự do	2026-05-22 18:47:00	2026-05-22 18:53:38	65130235	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	14	2023	2023-2027
281	\N	Dương Diệu Nhi	2005-09-21	nhi.dd.65ttql@ntu.edu.vn	0900008732	65.TTQL-1	44	1	Đại học Chính quy	079065130236	2022-12-12	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800012508	Hồ Văn Nghĩa	Lý Thị Quỳnh	1975-01-21	1978-02-21	Đà Nẵng	Đà Nẵng	Nhân viên văn phòng	Công nhân	2026-05-22 18:47:00	2026-05-22 18:53:38	65130236	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	14	2023	2023-2027
282	\N	Nguyễn Bảo Mạnh	2005-10-22	manh.nb.65ttql@ntu.edu.vn	0900008769	65.TTQL-1	44	1	Đại học Chính quy	079065130237	2022-01-13	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800012561	Ngô Văn Nhật	Nguyễn Thị Thảo	1975-01-22	1978-02-22	Khánh Hòa	Khánh Hòa	Lao động tự do	Nông dân	2026-05-22 18:47:00	2026-05-22 18:53:38	65130237	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	14	2023	2023-2027
283	\N	Lê Thị Thảo	2005-11-23	thao.lt.65ttql@ntu.edu.vn	0900008806	65.TTQL-1	44	1	Đại học Chính quy	079065130238	2022-02-14	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800012614	Dương Văn Phong	Trần Thị Trang	1975-01-23	1978-02-23	Bình Định	Bình Định	Công nhân	Kinh doanh	2026-05-22 18:47:00	2026-05-22 18:53:38	65130238	Nữ	Bình Định	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	14	2023	2023-2027
284	\N	Hoàng Hữu Nhật	2005-12-24	nhat.hh.65ttql@ntu.edu.vn	0900008843	65.TTQL-1	44	1	Đại học Chính quy	079065130239	2022-03-15	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800012667	Lý Văn Phúc	Lê Thị Trâm	1975-01-24	1978-02-24	Đắk Lắk	Đắk Lắk	Nông dân	Giáo viên	2026-05-22 18:47:00	2026-05-22 18:53:38	65130239	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	14	2023	2023-2027
285	\N	Phan Thu Tú	2005-01-25	tu.pt.65ttql@ntu.edu.vn	0900008880	65.TTQL-1	44	1	Đại học Chính quy	079065130240	2022-04-16	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800012720	Nguyễn Văn Quân	Phạm Thị Trúc	1975-01-25	1978-02-25	Lâm Đồng	Lâm Đồng	Kinh doanh	Kỹ sư	2026-05-22 18:47:00	2026-05-22 18:53:38	65130240	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	14	2023	2023-2027
286	\N	Võ Minh Quang	2005-02-26	quang.vm.65ttql@ntu.edu.vn	0900008917	65.TTQL-1	44	1	Đại học Chính quy	079065130241	2022-05-17	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800012773	Trần Văn Quang	Hoàng Thị Tú	1975-01-26	1978-02-26	Đà Nẵng	Đà Nẵng	Giáo viên	Nhân viên văn phòng	2026-05-22 18:47:00	2026-05-22 18:53:38	65130241	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	14	2023	2023-2027
287	\N	Bùi Mỹ Anh	2005-03-27	anh.bm.65ttql@ntu.edu.vn	0900008954	65.TTQL-1	44	1	Đại học Chính quy	079065130242	2022-06-18	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800012826	Lê Văn Sơn	Huỳnh Thị Vy	1975-01-27	1978-02-27	Khánh Hòa	Khánh Hòa	Kỹ sư	Lao động tự do	2026-05-22 18:47:00	2026-05-22 18:53:38	65130242	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	14	2023	2023-2027
288	\N	Hồ Gia Thành	2005-04-01	thanh.hg.65ttql@ntu.edu.vn	0900008991	65.TTQL-1	44	1	Đại học Chính quy	079065130243	2022-07-19	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800012879	Phạm Văn Tài	Phan Thị Yến	1975-01-01	1978-02-01	Bình Định	Bình Định	Nhân viên văn phòng	Công nhân	2026-05-22 18:47:00	2026-05-22 18:53:38	65130243	Nam	Bình Định	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	14	2023	2023-2027
289	\N	Dương Minh Hà	2005-05-02	ha.dm.65ttql@ntu.edu.vn	0900009028	65.TTQL-1	44	1	Đại học Chính quy	079065130244	2022-08-20	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800012932	Hoàng Văn Thắng	Vũ Thị Lan	1975-01-02	1978-02-02	Đắk Lắk	Đắk Lắk	Lao động tự do	Nông dân	2026-05-22 18:47:00	2026-05-22 18:53:38	65130244	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	14	2023	2023-2027
290	\N	Nguyễn Thanh Việt	2005-06-03	viet.nt.65ttql@ntu.edu.vn	0900009065	65.TTQL-1	44	1	Đại học Chính quy	079065130245	2022-09-21	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800012985	Huỳnh Văn Thành	Võ Thị Anh	1975-01-03	1978-02-03	Lâm Đồng	Lâm Đồng	Công nhân	Kinh doanh	2026-05-22 18:47:00	2026-05-22 18:53:38	65130245	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	14	2023	2023-2027
291	\N	Lê Bảo Khánh	2005-07-04	khanh.lb.65ttql@ntu.edu.vn	0900009102	65.TTQL-1	44	1	Đại học Chính quy	079065130246	2022-10-22	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800013038	Phan Văn Thiện	Đặng Thị Chi	1975-01-04	1978-02-04	Đà Nẵng	Đà Nẵng	Nông dân	Giáo viên	2026-05-22 18:47:00	2026-05-22 18:53:38	65130246	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	14	2023	2023-2027
292	\N	Hoàng Đình Cường	2005-08-05	cuong.hd.65ttql@ntu.edu.vn	0900009139	65.TTQL-1	44	1	Đại học Chính quy	079065130247	2022-11-23	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800013091	Vũ Văn Trí	Bùi Thị Dung	1975-01-05	1978-02-05	Khánh Hòa	Khánh Hòa	Kinh doanh	Kỹ sư	2026-05-22 18:47:00	2026-05-22 18:53:38	65130247	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	14	2023	2023-2027
293	\N	Phan Diệu My	2005-09-06	my.pd.65ttql@ntu.edu.vn	0900009176	65.TTQL-1	44	1	Đại học Chính quy	079065130248	2022-12-24	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800013144	Võ Văn Tuấn	Đỗ Thị Giang	1975-01-06	1978-02-06	Bình Định	Bình Định	Giáo viên	Nhân viên văn phòng	2026-05-22 18:47:00	2026-05-22 18:53:38	65130248	Nữ	Bình Định	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	14	2023	2023-2027
294	\N	Võ Bảo Hải	2005-10-07	hai.vb.65ttql@ntu.edu.vn	0900009213	65.TTQL-1	44	1	Đại học Chính quy	079065130249	2022-01-25	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800013197	Đặng Văn Việt	Hồ Thị Hà	1975-01-07	1978-02-07	Đắk Lắk	Đắk Lắk	Kỹ sư	Lao động tự do	2026-05-22 18:47:00	2026-05-22 18:53:38	65130249	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	14	2023	2023-2027
295	\N	Bùi Thị Nhi	2005-11-08	nhi.bt.65ttql@ntu.edu.vn	0900009250	65.TTQL-1	44	1	Đại học Chính quy	079065130250	2022-02-01	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800013250	Bùi Văn Vinh	Ngô Thị Hạnh	1975-01-08	1978-02-08	Lâm Đồng	Lâm Đồng	Nhân viên văn phòng	Công nhân	2026-05-22 18:47:00	2026-05-22 18:53:38	65130250	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	14	2023	2023-2027
296	\N	Hồ Hữu Khang	2005-12-09	khang.hh.65ttql@ntu.edu.vn	0900009287	65.TTQL-1	44	1	Đại học Chính quy	079065130251	2022-03-02	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800013303	Đỗ Văn An	Dương Thị Hoa	1975-01-09	1978-02-09	Đà Nẵng	Đà Nẵng	Lao động tự do	Nông dân	2026-05-22 18:47:00	2026-05-22 18:53:38	65130251	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	14	2023	2023-2027
297	\N	Dương Thu Thảo	2005-01-10	thao.dt.65ttql@ntu.edu.vn	0900009324	65.TTQL-1	44	1	Đại học Chính quy	079065130252	2022-04-03	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800013356	Hồ Văn Bình	Lý Thị Hương	1975-01-10	1978-02-10	Khánh Hòa	Khánh Hòa	Công nhân	Kinh doanh	2026-05-22 18:47:00	2026-05-22 18:53:38	65130252	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	14	2023	2023-2027
298	\N	Nguyễn Minh Mạnh	2005-02-11	manh.nm.65ttql@ntu.edu.vn	0900009361	65.TTQL-1	44	1	Đại học Chính quy	079065130253	2022-05-04	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800013409	Ngô Văn Cường	Nguyễn Thị Khánh	1975-01-11	1978-02-11	Bình Định	Bình Định	Nông dân	Giáo viên	2026-05-22 18:47:00	2026-05-22 18:53:38	65130253	Nam	Bình Định	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	14	2023	2023-2027
299	\N	Lê Mỹ Tú	2005-03-12	tu.lm.65ttql@ntu.edu.vn	0900009398	65.TTQL-1	44	1	Đại học Chính quy	079065130254	2022-06-05	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800013462	Dương Văn Dũng	Trần Thị Linh	1975-01-12	1978-02-12	Đắk Lắk	Đắk Lắk	Kinh doanh	Kỹ sư	2026-05-22 18:47:00	2026-05-22 18:53:38	65130254	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	14	2023	2023-2027
300	\N	Hoàng Gia Nhật	2005-04-13	nhat.hg.65ttql@ntu.edu.vn	0900009435	65.TTQL-1	44	1	Đại học Chính quy	079065130255	2022-07-06	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800013515	Lý Văn Đạt	Lê Thị Loan	1975-01-13	1978-02-13	Lâm Đồng	Lâm Đồng	Giáo viên	Nhân viên văn phòng	2026-05-22 18:47:00	2026-05-22 18:53:38	65130255	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	14	2023	2023-2027
301	\N	Phan Minh Anh	2005-05-14	anh.pm.65ttql@ntu.edu.vn	0900009472	65.TTQL-1	44	1	Đại học Chính quy	079065130256	2022-08-07	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800013568	Nguyễn Văn Duy	Phạm Thị Mai	1975-01-14	1978-02-14	Đà Nẵng	Đà Nẵng	Kỹ sư	Lao động tự do	2026-05-22 18:47:00	2026-05-22 18:53:38	65130256	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	14	2023	2023-2027
302	\N	Võ Thanh Quang	2005-06-15	quang.vt.65ttql@ntu.edu.vn	0900009509	65.TTQL-1	44	1	Đại học Chính quy	079065130257	2022-09-08	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800013621	Trần Văn Hải	Hoàng Thị My	1975-01-15	1978-02-15	Khánh Hòa	Khánh Hòa	Nhân viên văn phòng	Công nhân	2026-05-22 18:47:00	2026-05-22 18:53:38	65130257	Nam	Khánh Hòa	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	14	2023	2023-2027
303	\N	Bùi Bảo Hà	2005-07-16	ha.bb.65ttql@ntu.edu.vn	0900009546	65.TTQL-1	44	1	Đại học Chính quy	079065130258	2022-10-09	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800013674	Lê Văn Hiếu	Huỳnh Thị Ngân	1975-01-16	1978-02-16	Bình Định	Bình Định	Lao động tự do	Nông dân	2026-05-22 18:47:00	2026-05-22 18:53:38	65130258	Nữ	Bình Định	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	14	2023	2023-2027
304	\N	Hồ Đình Thành	2005-08-17	thanh.hd.65ttql@ntu.edu.vn	0900009583	65.TTQL-1	44	1	Đại học Chính quy	079065130259	2022-11-10	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800013727	Phạm Văn Hòa	Phan Thị Ngọc	1975-01-17	1978-02-17	Đắk Lắk	Đắk Lắk	Công nhân	Kinh doanh	2026-05-22 18:47:00	2026-05-22 18:53:38	65130259	Nam	Đắk Lắk	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	14	2023	2023-2027
305	\N	Dương Diệu Khánh	2005-09-18	khanh.dd.65ttql@ntu.edu.vn	0900009620	65.TTQL-1	44	1	Đại học Chính quy	079065130260	2022-12-11	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800013780	Hoàng Văn Hưng	Vũ Thị Như	1975-01-18	1978-02-18	Lâm Đồng	Lâm Đồng	Nông dân	Giáo viên	2026-05-22 18:47:00	2026-05-22 18:53:38	65130260	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	14	2023	2023-2027
306	\N	Nguyễn Bảo Việt	2005-10-19	viet.nb.65ttql@ntu.edu.vn	0900009657	65.TTQL-1	44	1	Đại học Chính quy	079065130261	2022-01-12	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800013833	Huỳnh Văn Khang	Võ Thị Nhi	1975-01-19	1978-02-19	Đà Nẵng	Đà Nẵng	Kinh doanh	Kỹ sư	2026-05-22 18:47:00	2026-05-22 18:53:38	65130261	Nam	Đà Nẵng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	14	2023	2023-2027
307	\N	Lê Thị My	2005-11-20	my.lt.65ttql@ntu.edu.vn	0900009694	65.TTQL-1	44	1	Đại học Chính quy	079065130262	2022-02-13	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800013886	Phan Văn Khánh	Đặng Thị Oanh	1975-01-20	1978-02-20	Khánh Hòa	Khánh Hòa	Giáo viên	Nhân viên văn phòng	2026-05-22 18:47:00	2026-05-22 18:53:38	65130262	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	14	2023	2023-2027
308	\N	Hoàng Hữu Cường	2005-12-21	cuong.hh.65ttql@ntu.edu.vn	0900009731	65.TTQL-1	44	1	Đại học Chính quy	079065130263	2022-03-14	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800013939	Vũ Văn Kiên	Bùi Thị Phương	1975-01-21	1978-02-21	Bình Định	Bình Định	Kỹ sư	Lao động tự do	2026-05-22 18:47:00	2026-05-22 18:53:38	65130263	Nam	Bình Định	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	14	2023	2023-2027
309	\N	Phan Thu Nhi	2005-01-22	nhi.pt.65ttql@ntu.edu.vn	0900009768	65.TTQL-1	44	1	Đại học Chính quy	079065130264	2022-04-15	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800013992	Võ Văn Long	Đỗ Thị Quỳnh	1975-01-22	1978-02-22	Đắk Lắk	Đắk Lắk	Nhân viên văn phòng	Công nhân	2026-05-22 18:47:00	2026-05-22 18:53:38	65130264	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	14	2023	2023-2027
310	\N	Võ Minh Hải	2005-02-23	hai.vm.65ttql@ntu.edu.vn	0900009805	65.TTQL-1	44	1	Đại học Chính quy	079065130265	2022-05-16	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800014045	Đặng Văn Mạnh	Hồ Thị Thảo	1975-01-23	1978-02-23	Lâm Đồng	Lâm Đồng	Lao động tự do	Nông dân	2026-05-22 18:47:01	2026-05-22 18:53:38	65130265	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	14	2023	2023-2027
311	\N	Bùi Mỹ Thảo	2005-03-24	thao.bm.65ttql@ntu.edu.vn	0900009842	65.TTQL-1	44	1	Đại học Chính quy	079065130266	2022-06-17	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800014098	Bùi Văn Minh	Ngô Thị Trang	1975-01-24	1978-02-24	Đà Nẵng	Đà Nẵng	Công nhân	Kinh doanh	2026-05-22 18:47:01	2026-05-22 18:53:38	65130266	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	14	2023	2023-2027
313	\N	Dương Minh Tú	2005-05-26	tu.dm.65ttql@ntu.edu.vn	0900009916	65.TTQL-1	44	1	Đại học Chính quy	079065130268	2022-08-19	Bộ Công An	Bình Định	Kinh	Không	Quy Nhơn, Bình Định	0800014204	Hồ Văn Nghĩa	Lý Thị Trúc	1975-01-26	1978-02-26	Bình Định	Bình Định	Kinh doanh	Kỹ sư	2026-05-22 18:47:01	2026-05-22 18:53:38	65130268	Nữ	Bình Định	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Bình Định	Quy Nhơn	Bình Định	Quy Nhơn	14	2023	2023-2027
315	\N	Lê Bảo Anh	2005-07-01	anh.lb.65ttql@ntu.edu.vn	0900009990	65.TTQL-1	44	1	Đại học Chính quy	079065130270	2022-10-21	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800014310	Dương Văn Phong	Trần Thị Vy	1975-01-01	1978-02-01	Lâm Đồng	Lâm Đồng	Kỹ sư	Lao động tự do	2026-05-22 18:47:01	2026-05-22 18:53:38	65130270	Nữ	Lâm Đồng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	14	2023	2023-2027
317	\N	Phan Diệu Hà	2005-09-03	ha.pd.65ttql@ntu.edu.vn	0900010064	65.TTQL-1	44	1	Đại học Chính quy	079065130272	2022-12-23	Bộ Công An	Khánh Hòa	Kinh	Không	Nha Trang, Khánh Hòa	0800014416	Nguyễn Văn Quân	Phạm Thị Lan	1975-01-03	1978-02-03	Khánh Hòa	Khánh Hòa	Lao động tự do	Nông dân	2026-05-22 18:47:01	2026-05-22 18:53:38	65130272	Nữ	Khánh Hòa	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Khánh Hòa	Nha Trang	Khánh Hòa	Nha Trang	14	2023	2023-2027
319	\N	Bùi Thị Khánh	2005-11-05	khanh.bt.65ttql@ntu.edu.vn	0900010138	65.TTQL-1	44	1	Đại học Chính quy	079065130274	2022-02-25	Bộ Công An	Đắk Lắk	Kinh	Không	Buôn Ma Thuột, Đắk Lắk	0800014522	Lê Văn Sơn	Huỳnh Thị Chi	1975-01-05	1978-02-05	Đắk Lắk	Đắk Lắk	Nông dân	Giáo viên	2026-05-22 18:47:01	2026-05-22 18:53:38	65130274	Nữ	Đắk Lắk	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đắk Lắk	Buôn Ma Thuột	Đắk Lắk	Buôn Ma Thuột	14	2023	2023-2027
321	\N	Dương Thu My	2005-01-07	my.dt.65ttql@ntu.edu.vn	0900010212	65.TTQL-1	44	1	Đại học Chính quy	079065130276	2022-04-02	Bộ Công An	Đà Nẵng	Kinh	Không	Hải Châu, Đà Nẵng	0800014628	Hoàng Văn Thắng	Vũ Thị Giang	1975-01-07	1978-02-07	Đà Nẵng	Đà Nẵng	Giáo viên	Nhân viên văn phòng	2026-05-22 18:47:01	2026-05-22 18:53:38	65130276	Nữ	Đà Nẵng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Đà Nẵng	Hải Châu	Đà Nẵng	Hải Châu	14	2023	2023-2027
320	\N	Hồ Hữu Thành	2005-12-06	thanh.hhu.65ttql@ntu.edu.vn	0900010175	65.TTQL-1	44	1	Đại học Chính quy	079065130275	2022-03-01	Bộ Công An	Lâm Đồng	Kinh	Không	Đà Lạt, Lâm Đồng	0800014575	Phạm Văn Tài	Phan Thị Dung	1975-01-06	1978-02-06	Lâm Đồng	Lâm Đồng	Kinh doanh	Kỹ sư	2026-05-22 18:47:01	2026-05-22 18:57:25	65130275	Nam	Lâm Đồng	Khoa Công nghệ thông tin	Hệ thống thông tin quản lý	Lâm Đồng	Đà Lạt	Lâm Đồng	Đà Lạt	14	2023	2023-2027
\.


--
-- Data for Name: student_grades; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.student_grades (id, dang_ky_hoc_phan_id, sinh_vien_id, hoc_ky_id, lop_hoc_phan_id, lop_hoc_phan_dang_ky_id, giang_vien_id, attendance_score, midterm_score, final_score, average_score, letter_grade, grade_point, result, graded_by, graded_at, locked_at, created_at, updated_at, note) FROM stdin;
12	72	42	7	7	46	17	10.00	10.00	9.50	9.80	A	4.00	passed	150	2026-05-26 10:36:10	\N	2026-05-25 16:54:13	2026-05-26 10:36:10	\N
24	54	41	7	12	59	6	9.00	8.00	9.00	8.70	A	4.00	passed	22	2026-05-26 11:29:03	\N	2026-05-26 11:29:03	2026-05-26 11:29:03	\N
25	60	44	7	12	59	6	9.00	6.00	9.50	8.40	B	3.00	passed	22	2026-05-26 11:29:03	\N	2026-05-26 11:29:03	2026-05-26 11:29:03	\N
27	76	43	7	12	59	6	9.00	7.00	9.50	8.70	A	4.00	passed	22	2026-05-26 11:29:03	\N	2026-05-26 11:29:03	2026-05-26 11:29:03	\N
28	81	52	7	12	59	6	5.00	\N	3.50	\N	\N	\N	pending	22	2026-05-26 11:29:03	\N	2026-05-26 11:29:03	2026-05-26 11:29:03	\N
29	117	51	7	12	59	6	\N	7.00	9.50	\N	\N	\N	pending	22	2026-05-26 11:29:03	\N	2026-05-26 11:29:03	2026-05-26 11:29:03	\N
30	130	53	7	12	59	6	\N	\N	8.00	\N	\N	\N	pending	22	2026-05-26 11:29:03	\N	2026-05-26 11:29:03	2026-05-26 11:29:03	\N
31	136	54	7	12	59	6	\N	6.50	8.00	\N	\N	\N	pending	22	2026-05-26 11:29:03	\N	2026-05-26 11:29:03	2026-05-26 11:29:03	\N
32	105	48	7	8	61	6	9.00	8.00	8.00	8.20	B	3.00	passed	22	2026-05-26 11:54:07	\N	2026-05-26 11:54:00	2026-05-26 11:54:07	\N
33	114	50	7	8	61	6	6.00	6.00	7.00	6.50	C	2.00	passed	22	2026-05-26 11:54:07	\N	2026-05-26 11:54:00	2026-05-26 11:54:07	\N
26	74	42	7	12	59	6	10.00	6.00	9.50	8.60	A	4.00	passed	150	2026-05-26 12:31:37	\N	2026-05-26 11:29:03	2026-05-26 12:31:37	\N
2	61	44	7	23	52	17	10.00	10.00	9.80	9.92	A	4.00	passed	33	2026-05-25 00:15:14	\N	2026-05-24 16:44:34	2026-05-25 00:15:14	\N
3	66	43	7	23	52	17	10.00	8.00	5.00	7.40	B	3.00	passed	33	2026-05-25 00:15:14	\N	2026-05-24 16:44:34	2026-05-25 00:15:14	\N
4	77	52	7	23	52	17	10.00	6.00	6.00	7.20	B	3.00	passed	33	2026-05-25 00:15:14	\N	2026-05-24 16:44:34	2026-05-25 00:15:14	\N
5	123	51	7	23	52	17	8.00	0.00	0.00	2.40	F	0.00	failed	33	2026-05-25 00:15:14	\N	2026-05-24 16:44:34	2026-05-25 00:15:14	\N
6	125	53	7	23	52	17	10.00	3.00	6.00	6.30	C	2.00	passed	33	2026-05-25 00:15:14	\N	2026-05-24 16:44:34	2026-05-25 00:15:14	\N
7	131	54	7	23	52	17	10.00	8.00	4.00	7.00	B	3.00	passed	33	2026-05-25 00:15:14	\N	2026-05-24 16:44:34	2026-05-25 00:15:14	\N
8	139	55	7	23	52	17	9.00	5.00	5.00	6.20	C	2.00	passed	33	2026-05-25 00:15:14	\N	2026-05-24 16:44:34	2026-05-25 00:15:14	\N
9	146	41	7	23	52	17	10.00	10.00	8.00	9.20	A	4.00	passed	33	2026-05-25 00:15:14	\N	2026-05-24 16:44:34	2026-05-25 00:15:14	\N
1	51	41	7	7	46	17	10.00	10.00	9.80	9.90	A	4.00	passed	33	2026-05-25 16:54:13	\N	2026-05-23 16:50:33	2026-05-25 16:54:13	\N
10	57	44	7	7	46	17	10.00	10.00	9.80	9.90	A	4.00	passed	33	2026-05-25 16:54:13	\N	2026-05-25 16:54:13	2026-05-25 16:54:13	\N
11	65	43	7	7	46	17	10.00	10.00	8.00	9.00	A	4.00	passed	33	2026-05-25 16:54:13	\N	2026-05-25 16:54:13	2026-05-25 16:54:13	\N
13	78	52	7	7	46	17	3.00	7.00	4.00	4.70	D	1.00	passed	33	2026-05-25 16:54:13	\N	2026-05-25 16:54:13	2026-05-25 16:54:13	\N
14	85	46	7	7	46	17	9.50	6.50	6.50	7.10	B	3.00	passed	33	2026-05-25 16:54:13	\N	2026-05-25 16:54:13	2026-05-25 16:54:13	\N
15	100	48	7	7	46	17	7.00	6.00	5.00	5.70	C	2.00	passed	33	2026-05-25 16:54:13	\N	2026-05-25 16:54:13	2026-05-25 16:54:13	\N
16	109	50	7	7	46	17	8.00	9.00	9.00	8.80	A	4.00	passed	33	2026-05-25 16:54:13	\N	2026-05-25 16:54:13	2026-05-25 16:54:13	\N
17	116	51	7	7	46	17	6.00	6.00	6.00	6.00	C	2.00	passed	33	2026-05-25 16:54:13	\N	2026-05-25 16:54:13	2026-05-25 16:54:13	\N
18	126	53	7	7	46	17	10.00	8.00	7.00	7.90	B	3.00	passed	33	2026-05-25 16:54:13	\N	2026-05-25 16:54:13	2026-05-25 16:54:13	\N
19	132	54	7	7	46	17	10.00	9.00	8.00	8.70	A	4.00	passed	33	2026-05-25 16:54:13	\N	2026-05-25 16:54:13	2026-05-25 16:54:13	\N
20	138	55	7	7	46	17	10.00	10.00	6.00	8.00	B	3.00	passed	33	2026-05-25 16:54:13	\N	2026-05-25 16:54:13	2026-05-25 16:54:13	\N
\.


--
-- Data for Name: thoi_khoa_bieus; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.thoi_khoa_bieus (id, lop_hoc_phan_id, phong_hoc_id, hoc_ky_id, thu, tiet_bat_dau, so_tiet, tiet_ket_thuc, tuan_bat_dau, so_tuan, tuan_ket_thuc, created_by, created_at, updated_at, ma_hoc_phan_snapshot, ten_hoc_phan_snapshot, lop_hoc_phan_snapshot, ten_giang_vien_snapshot, giang_vien_id_snapshot, si_so_snapshot, ma_phong_snapshot, nhom_hoc_phan_snapshot) FROM stdin;
23	18	20	7	5	4	2	5	1	7	7	ntthuong	2026-05-19 08:39:19	2026-05-19 08:39:19	POL333	Tư tưởng Hồ Chí Minh	TTHCM01	Nguyễn Hữu Tâm	45	80	G7.205	01
25	19	25	7	3	1	2	2	1	7	7	ntthuong	2026-05-19 08:40:52	2026-05-19 08:40:52	POL333	Tư tưởng Hồ Chí Minh	TTHCM02	Nguyễn Hữu Tâm	45	80	G7.305	02
26	19	20	7	6	1	2	2	1	7	7	ntthuong	2026-05-19 08:40:52	2026-05-19 08:40:52	POL333	Tư tưởng Hồ Chí Minh	TTHCM02	Nguyễn Hữu Tâm	45	80	G7.205	02
27	20	32	7	2	9	2	10	1	7	7	ntthuong	2026-05-19 08:42:24	2026-05-19 08:42:24	POL333	Tư tưởng Hồ Chí Minh	TTHCM03	Lưu Mai Hoa	50	80	G7.502	03
28	20	13	7	4	9	2	10	1	7	7	ntthuong	2026-05-19 08:42:25	2026-05-19 08:42:25	POL333	Tư tưởng Hồ Chí Minh	TTHCM03	Lưu Mai Hoa	50	80	G6.304	03
33	21	1	7	4	1	2	2	1	7	7	dvcao	2026-05-19 09:50:48	2026-05-19 09:50:48	POL333	Tư tưởng Hồ Chí Minh	TTHCM04	Lưu Mai Hoa	50	80	G2.101	04
34	21	1	7	5	1	2	2	1	7	7	dvcao	2026-05-19 09:50:48	2026-05-19 09:50:48	POL333	Tư tưởng Hồ Chí Minh	TTHCM04	Lưu Mai Hoa	50	80	G2.101	04
35	8	103	7	7	6	3	8	1	7	7	dvcao	2026-05-19 09:52:48	2026-05-19 09:52:48	SOT355	Phát triển ứng dụng Web	65.CNTT-1	Bùi Chí Thành	6	40	G8.205	01
36	8	103	7	7	6	3	8	10	7	16	dvcao	2026-05-19 09:52:49	2026-05-19 09:52:49	SOT355	Phát triển ứng dụng Web	65.CNTT-1	Bùi Chí Thành	6	40	G8.205	01
21	18	25	7	4	4	2	5	1	7	7	ntthuong	2026-05-19 08:39:18	2026-05-19 08:39:18	POL333	Tư tưởng Hồ Chí Minh	TTHCM01	Nguyễn Hữu Tâm	45	80	G7.305	01
37	12	5	7	6	6	3	8	1	7	7	dvcao	2026-05-19 10:09:51	2026-05-19 10:09:51	SOT355	Phát triển ứng dụng Web	65.CNTT-2	Bùi Chí Thành	6	40	G6.104	02
38	12	5	7	6	6	3	8	10	7	16	dvcao	2026-05-19 10:09:51	2026-05-19 10:09:51	SOT355	Phát triển ứng dụng Web	65.CNTT-2	Bùi Chí Thành	6	40	G6.104	02
39	11	11	7	7	3	3	5	1	7	7	dvcao	2026-05-19 10:10:28	2026-05-19 10:10:28	SOT355	Phát triển ứng dụng Web	65.CNTT-3	Nguyễn Văn Rạng	30	60	G6.302	03
40	11	11	7	7	3	3	5	10	7	16	dvcao	2026-05-19 10:10:28	2026-05-19 10:10:28	SOT355	Phát triển ứng dụng Web	65.CNTT-3	Nguyễn Văn Rạng	30	60	G6.302	03
47	5	2	7	2	1	3	3	1	7	7	dvcao	2026-05-19 10:36:10	2026-05-19 10:36:10	INS360	Phân tích thiết kế hệ thống thông tin	65.CNTT-1	Nguyễn Mạnh Cương	19	70	G6.101	01
48	5	2	7	2	1	3	3	10	7	16	dvcao	2026-05-19 10:36:10	2026-05-19 10:36:10	INS360	Phân tích thiết kế hệ thống thông tin	65.CNTT-1	Nguyễn Mạnh Cương	19	70	G6.101	01
50	6	3	7	4	6	3	8	10	7	16	dvcao	2026-05-19 10:36:59	2026-05-19 10:36:59	INS360	Phân tích thiết kế hệ thống thông tin	65.CNTT-2	Nguyễn Đình Hoàng Sơn	20	40	G6.102	02
55	13	2	7	6	1	3	3	1	7	7	dvcao	2026-05-19 10:39:47	2026-05-19 10:39:47	NEC329	Mạng máy tính	65.CNTT-1	Mai Cường Thọ	18	70	G6.101	01
49	6	3	7	4	6	3	8	1	7	7	dvcao	2026-05-19 10:36:58	2026-05-19 10:37:16	INS360	Phân tích thiết kế hệ thống thông tin	65.CNTT-2	Nguyễn Đình Hoàng Sơn	20	70	G6.102	02
51	7	4	7	2	1	3	3	1	7	7	dvcao	2026-05-19 10:38:07	2026-05-19 10:38:07	INS360	Phân tích thiết kế hệ thống thông tin	65.CNTT-3	Nguyễn Thị Hương Lý	17	80	G6.103	03
52	7	4	7	2	1	3	3	10	7	16	dvcao	2026-05-19 10:38:07	2026-05-19 10:38:07	INS360	Phân tích thiết kế hệ thống thông tin	65.CNTT-3	Nguyễn Thị Hương Lý	17	80	G6.103	03
53	9	103	7	2	6	3	8	1	7	7	dvcao	2026-05-19 10:38:57	2026-05-19 10:38:57	INS360	Phân tích thiết kế hệ thống thông tin	65.TTMMT (Truyền thông và mạng máy tính)	Nguyễn Thủy Đoan Trang	16	50	G8.205	04
54	9	103	7	2	6	3	8	10	7	16	dvcao	2026-05-19 10:38:57	2026-05-19 10:38:57	INS360	Phân tích thiết kế hệ thống thông tin	65.TTMMT (Truyền thông và mạng máy tính)	Nguyễn Thủy Đoan Trang	16	50	G8.205	04
56	13	2	7	6	1	3	3	10	7	16	dvcao	2026-05-19 10:39:47	2026-05-19 10:39:47	NEC329	Mạng máy tính	65.CNTT-1	Mai Cường Thọ	18	70	G6.101	01
57	14	12	7	7	6	3	8	1	7	7	dvcao	2026-05-19 10:40:28	2026-05-19 10:40:28	NEC329	Mạng máy tính	65.CNTT-2	Mai Cường Thọ	18	70	G6.303	02
58	14	12	7	7	6	3	8	10	7	16	dvcao	2026-05-19 10:40:28	2026-05-19 10:40:28	NEC329	Mạng máy tính	65.CNTT-2	Mai Cường Thọ	18	70	G6.303	02
59	16	103	7	3	6	3	8	1	7	7	dvcao	2026-05-19 10:56:47	2026-05-19 10:56:47	NEC329	Mạng máy tính	65.CNTT-3	Nguyễn Mạnh Cương	19	70	G8.205	03
60	16	103	7	3	6	3	8	10	7	16	dvcao	2026-05-19 10:56:48	2026-05-19 10:56:48	NEC329	Mạng máy tính	65.CNTT-3	Nguyễn Mạnh Cương	19	70	G8.205	03
61	22	102	7	5	6	3	8	1	7	7	dvcao	2026-05-19 10:57:38	2026-05-19 10:57:38	NEC329	Mạng máy tính	65.TTMMT (Truyền thông và mạng máy tính)	Phạm Văn Nam	9	50	G8.204	07
62	22	102	7	5	6	3	8	10	7	16	dvcao	2026-05-19 10:57:38	2026-05-19 10:57:38	NEC329	Mạng máy tính	65.TTMMT (Truyền thông và mạng máy tính)	Phạm Văn Nam	9	50	G8.204	07
63	23	2	7	3	6	3	8	1	7	7	dvcao	2026-05-19 15:13:31	2026-05-19 15:13:31	INS335	Thống kê máy tính	65.CNTT-1	Nguyễn Thị Hương Lý	17	40	G6.101	01
64	23	2	7	3	6	3	8	10	7	16	dvcao	2026-05-19 15:13:32	2026-05-19 15:13:32	INS335	Thống kê máy tính	65.CNTT-1	Nguyễn Thị Hương Lý	17	40	G6.101	01
65	24	2	7	5	1	3	3	1	7	7	dvcao	2026-05-19 15:17:53	2026-05-19 15:17:53	INS365	Hệ thống thông tin địa lý (GIS)	65.CNTT-2	Nguyễn Thủy Đoan Trang	16	60	G6.101	01
66	24	2	7	5	1	3	3	10	7	16	dvcao	2026-05-19 15:17:53	2026-05-19 15:17:53	INS365	Hệ thống thông tin địa lý (GIS)	65.CNTT-2	Nguyễn Thủy Đoan Trang	16	60	G6.101	01
67	25	78	7	4	1	2	2	1	7	7	dvcao	2026-05-19 15:19:11	2026-05-19 15:19:11	FLS314	Tiếng Anh B1.1	TAB1101	Võ Nguyễn Hồng Lam	33	40	G3.101	01
68	25	78	7	4	1	2	2	10	7	16	dvcao	2026-05-19 15:19:11	2026-05-19 15:19:11	FLS314	Tiếng Anh B1.1	TAB1101	Võ Nguyễn Hồng Lam	33	40	G3.101	01
69	25	78	7	5	1	2	2	1	7	7	dvcao	2026-05-19 15:19:12	2026-05-19 15:19:12	FLS314	Tiếng Anh B1.1	TAB1101	Võ Nguyễn Hồng Lam	33	40	G3.101	01
70	25	78	7	5	1	2	2	10	7	16	dvcao	2026-05-19 15:19:12	2026-05-19 15:19:12	FLS314	Tiếng Anh B1.1	TAB1101	Võ Nguyễn Hồng Lam	33	40	G3.101	01
71	26	78	7	4	4	2	5	1	7	7	dvcao	2026-05-19 15:20:39	2026-05-19 15:20:39	FLS314	Tiếng Anh B1.1	TAB1102	Võ Nguyễn Hồng Lam	33	40	G3.101	02
72	26	78	7	4	4	2	5	10	7	16	dvcao	2026-05-19 15:20:40	2026-05-19 15:20:40	FLS314	Tiếng Anh B1.1	TAB1102	Võ Nguyễn Hồng Lam	33	40	G3.101	02
73	26	78	7	5	4	2	5	1	7	7	dvcao	2026-05-19 15:20:40	2026-05-19 15:20:40	FLS314	Tiếng Anh B1.1	TAB1102	Võ Nguyễn Hồng Lam	33	40	G3.101	02
74	26	78	7	5	4	2	5	10	7	16	dvcao	2026-05-19 15:20:41	2026-05-19 15:20:41	FLS314	Tiếng Anh B1.1	TAB1102	Võ Nguyễn Hồng Lam	33	40	G3.101	02
75	27	53	7	3	1	2	2	1	7	7	dvcao	2026-05-19 15:24:27	2026-05-19 15:24:27	FLS314	Tiếng Anh B1.1	TAB1103	Lê Hoàng Duy Thuần	34	40	LAB.TA1	03
76	27	53	7	3	1	2	2	10	7	16	dvcao	2026-05-19 15:24:28	2026-05-19 15:24:28	FLS314	Tiếng Anh B1.1	TAB1103	Lê Hoàng Duy Thuần	34	40	LAB.TA1	03
77	27	53	7	7	1	2	2	1	7	7	dvcao	2026-05-19 15:24:28	2026-05-19 15:24:28	FLS314	Tiếng Anh B1.1	TAB1103	Lê Hoàng Duy Thuần	34	40	LAB.TA1	03
78	27	53	7	7	1	2	2	10	7	16	dvcao	2026-05-19 15:24:29	2026-05-19 15:24:29	FLS314	Tiếng Anh B1.1	TAB1103	Lê Hoàng Duy Thuần	34	40	LAB.TA1	03
83	29	89	7	5	2	2	3	1	7	7	dvcao	2026-05-19 15:52:23	2026-05-19 15:52:23	FLS314	Tiếng Anh B1.1	TAB1104	Bùi Thị Ngọc Oanh	36	40	G3.202	04
84	29	89	7	5	2	2	3	10	7	16	dvcao	2026-05-19 15:52:23	2026-05-19 15:52:23	FLS314	Tiếng Anh B1.1	TAB1104	Bùi Thị Ngọc Oanh	36	40	G3.202	04
85	29	55	7	6	4	2	5	1	7	7	dvcao	2026-05-19 15:52:24	2026-05-19 15:52:24	FLS314	Tiếng Anh B1.1	TAB1104	Bùi Thị Ngọc Oanh	36	40	LAB.TA3	04
86	29	55	7	6	4	2	5	10	7	16	dvcao	2026-05-19 15:52:24	2026-05-19 15:52:24	FLS314	Tiếng Anh B1.1	TAB1104	Bùi Thị Ngọc Oanh	36	40	LAB.TA3	04
87	30	74	7	2	1	2	2	1	7	7	dvcao	2026-05-19 17:09:18	2026-05-19 17:09:18	POL308	Chủ nghĩa xã hội khoa học	CNXHKH01	Trần Thị Tân	47	80	G2.501	01
88	30	74	7	4	1	2	2	1	7	7	dvcao	2026-05-19 17:09:18	2026-05-19 17:09:18	POL308	Chủ nghĩa xã hội khoa học	CNXHKH01	Trần Thị Tân	47	80	G2.501	01
91	32	21	7	2	4	2	5	1	7	7	dvcao	2026-05-19 18:10:55	2026-05-19 18:10:55	POL308	Chủ nghĩa xã hội khoa học	CNXHKH02	Nguyễn Văn Hạnh	48	60	G7.301	02
92	32	26	7	4	1	2	2	1	7	7	dvcao	2026-05-19 18:10:56	2026-05-19 18:10:56	POL308	Chủ nghĩa xã hội khoa học	CNXHKH02	Nguyễn Văn Hạnh	48	60	G7.401	02
93	33	30	7	5	4	2	5	1	7	7	dvcao	2026-05-19 18:12:52	2026-05-19 18:12:52	POL308	Chủ nghĩa xã hội khoa học	CNXHKH03	Trịnh Công Tráng	51	50	G7.405	03
94	33	18	7	7	4	2	5	1	7	7	dvcao	2026-05-19 18:12:52	2026-05-19 18:12:52	POL308	Chủ nghĩa xã hội khoa học	CNXHKH03	Trịnh Công Tráng	51	50	G7.203	03
95	34	58	7	3	9	3	11	10	7	16	dvcao	2026-05-19 18:13:46	2026-05-19 18:13:46	POL308	Chủ nghĩa xã hội khoa học	CNXHKH04	Trần Thị Tân	47	40	G2.102	04
96	34	58	7	5	9	3	11	10	7	16	dvcao	2026-05-19 18:13:46	2026-05-19 18:13:46	POL308	Chủ nghĩa xã hội khoa học	CNXHKH04	Trần Thị Tân	47	40	G2.102	04
97	35	9	7	4	1	2	2	1	7	7	dvcao	2026-05-19 18:15:16	2026-05-19 18:15:16	POL310	Lịch sử Đảng Cộng sản Việt Nam	LSD01	Trương Thị Xuân	49	40	G6.204	01
98	35	9	7	4	1	2	2	10	7	16	dvcao	2026-05-19 18:15:17	2026-05-19 18:15:17	POL310	Lịch sử Đảng Cộng sản Việt Nam	LSD01	Trương Thị Xuân	49	40	G6.204	01
99	35	10	7	5	1	2	2	1	7	7	dvcao	2026-05-19 18:15:17	2026-05-19 18:15:17	POL310	Lịch sử Đảng Cộng sản Việt Nam	LSD01	Trương Thị Xuân	49	40	G6.301	01
100	35	10	7	5	1	2	2	10	7	16	dvcao	2026-05-19 18:15:18	2026-05-19 18:15:18	POL310	Lịch sử Đảng Cộng sản Việt Nam	LSD01	Trương Thị Xuân	49	40	G6.301	01
101	10	53	7	2	6	2	7	1	7	7	dvcao	2026-05-21 13:34:33	2026-05-21 13:34:33	FLS315	Tiếng Anh B1.2	TAB1201	Trần Thị Minh Khánh	35	40	LAB.TA1	01
102	10	53	7	2	6	2	7	10	7	16	dvcao	2026-05-21 13:34:34	2026-05-21 13:34:34	FLS315	Tiếng Anh B1.2	TAB1201	Trần Thị Minh Khánh	35	40	LAB.TA1	01
103	10	53	7	5	8	2	9	1	7	7	dvcao	2026-05-21 13:34:34	2026-05-21 13:34:34	FLS315	Tiếng Anh B1.2	TAB1201	Trần Thị Minh Khánh	35	40	LAB.TA1	01
104	10	53	7	5	8	2	9	10	7	16	dvcao	2026-05-21 13:34:34	2026-05-21 13:34:34	FLS315	Tiếng Anh B1.2	TAB1201	Trần Thị Minh Khánh	35	40	LAB.TA1	01
105	36	91	7	3	1	2	2	1	7	7	dvcao	2026-05-21 13:35:33	2026-05-21 13:35:33	FLS315	Tiếng Anh B1.2	TAB1202	Trần Thị Minh Khánh	35	40	G3.204	02
106	36	91	7	3	1	2	2	10	7	16	dvcao	2026-05-21 13:35:33	2026-05-21 13:35:33	FLS315	Tiếng Anh B1.2	TAB1202	Trần Thị Minh Khánh	35	40	G3.204	02
107	36	91	7	6	4	2	5	1	7	7	dvcao	2026-05-21 13:35:34	2026-05-21 13:35:34	FLS315	Tiếng Anh B1.2	TAB1202	Trần Thị Minh Khánh	35	40	G3.204	02
108	36	91	7	6	4	2	5	10	7	16	dvcao	2026-05-21 13:35:34	2026-05-21 13:35:34	FLS315	Tiếng Anh B1.2	TAB1202	Trần Thị Minh Khánh	35	40	G3.204	02
113	37	53	7	5	6	2	7	1	7	7	dvcao	2026-05-21 13:37:44	2026-05-21 13:37:44	FLS315	Tiếng Anh B1.2	TAB1203	Trần Thị Minh Khánh	35	40	LAB.TA1	03
114	37	53	7	5	6	2	7	10	7	16	dvcao	2026-05-21 13:37:44	2026-05-21 13:37:44	FLS315	Tiếng Anh B1.2	TAB1203	Trần Thị Minh Khánh	35	40	LAB.TA1	03
115	37	54	7	7	1	2	2	1	7	7	dvcao	2026-05-21 13:37:55	2026-05-21 13:37:55	FLS315	Tiếng Anh B1.2	TAB1203	Trần Thị Minh Khánh	35	40	LAB.TA2	03
116	37	54	7	7	1	2	2	10	7	16	dvcao	2026-05-21 13:37:55	2026-05-21 13:37:55	FLS315	Tiếng Anh B1.2	TAB1203	Trần Thị Minh Khánh	35	40	LAB.TA2	03
117	38	55	7	2	6	2	7	1	7	7	dvcao	2026-05-21 13:38:35	2026-05-21 13:38:35	FLS315	Tiếng Anh B1.2	TAB1204	Võ Hoàng Như Nhu	39	40	LAB.TA3	04
118	38	55	7	2	6	2	7	10	7	16	dvcao	2026-05-21 13:38:35	2026-05-21 13:38:35	FLS315	Tiếng Anh B1.2	TAB1204	Võ Hoàng Như Nhu	39	40	LAB.TA3	04
119	38	55	7	6	9	2	10	1	7	7	dvcao	2026-05-21 13:38:36	2026-05-21 13:38:36	FLS315	Tiếng Anh B1.2	TAB1204	Võ Hoàng Như Nhu	39	40	LAB.TA3	04
120	38	55	7	6	9	2	10	10	7	16	dvcao	2026-05-21 13:38:36	2026-05-21 13:38:36	FLS315	Tiếng Anh B1.2	TAB1204	Võ Hoàng Như Nhu	39	40	LAB.TA3	04
121	39	55	7	5	9	2	10	1	7	7	dvcao	2026-05-21 13:39:37	2026-05-21 13:39:37	FLS315	Tiếng Anh B1.2	TAB1205	Võ Hoàng Như Nhu	39	40	LAB.TA3	05
122	39	55	7	5	9	2	10	10	7	16	dvcao	2026-05-21 13:39:37	2026-05-21 13:39:37	FLS315	Tiếng Anh B1.2	TAB1205	Võ Hoàng Như Nhu	39	40	LAB.TA3	05
123	39	93	7	7	6	2	7	1	7	7	dvcao	2026-05-21 13:39:38	2026-05-21 13:39:38	FLS315	Tiếng Anh B1.2	TAB1205	Võ Hoàng Như Nhu	39	40	G3.206	05
124	39	93	7	7	6	2	7	10	7	16	dvcao	2026-05-21 13:39:38	2026-05-21 13:39:38	FLS315	Tiếng Anh B1.2	TAB1205	Võ Hoàng Như Nhu	39	40	G3.206	05
125	40	92	7	4	1	2	2	1	7	7	dvcao	2026-05-21 13:41:34	2026-05-21 13:41:34	FLS310	Tiếng Anh A1	TA101	Đặng Hoàng Thi	40	40	G3.205	01
126	40	92	7	4	1	2	2	10	7	16	dvcao	2026-05-21 13:41:34	2026-05-21 13:41:34	FLS310	Tiếng Anh A1	TA101	Đặng Hoàng Thi	40	40	G3.205	01
127	40	92	7	6	1	2	2	1	7	7	dvcao	2026-05-21 13:41:35	2026-05-21 13:41:35	FLS310	Tiếng Anh A1	TA101	Đặng Hoàng Thi	40	40	G3.205	01
128	40	92	7	6	1	2	2	10	7	16	dvcao	2026-05-21 13:41:35	2026-05-21 13:41:35	FLS310	Tiếng Anh A1	TA101	Đặng Hoàng Thi	40	40	G3.205	01
129	41	2	7	3	3	3	5	1	7	7	dvcao	2026-05-23 17:16:25	2026-05-23 17:16:25	INS330	Cơ sở dữ liệu	66.CNTT-1	Phạm Thị Thu Thúy	5	40	G6.101	01
130	41	2	7	3	3	3	5	10	7	16	dvcao	2026-05-23 17:16:26	2026-05-23 17:16:26	INS330	Cơ sở dữ liệu	66.CNTT-1	Phạm Thị Thu Thúy	5	40	G6.101	01
131	42	3	7	5	6	3	8	1	7	7	dvcao	2026-05-23 17:17:19	2026-05-23 17:17:19	INS330	Cơ sở dữ liệu	66.CNTT-2	Phạm Thị Thu Thúy	5	40	G6.102	02
132	42	3	7	5	6	3	8	10	7	16	dvcao	2026-05-23 17:17:20	2026-05-23 17:17:20	INS330	Cơ sở dữ liệu	66.CNTT-2	Phạm Thị Thu Thúy	5	40	G6.102	02
135	44	129	7	3	6	3	8	1	7	7	dvcao	2026-05-23 17:22:01	2026-05-23 17:22:01	SOT366	Phát triển phần mềm mã nguồn mở	64.CNTT-2	Nguyễn Hải Triều	24	40	C2	02
136	44	129	7	3	6	3	8	10	7	16	dvcao	2026-05-23 17:22:01	2026-05-23 17:22:01	SOT366	Phát triển phần mềm mã nguồn mở	64.CNTT-2	Nguyễn Hải Triều	24	40	C2	02
137	45	130	7	3	1	3	3	1	7	7	dvcao	2026-05-23 17:22:28	2026-05-23 17:22:28	SOT366	Phát triển phần mềm mã nguồn mở	64.CNTT-3	Nguyễn Hải Triều	24	40	C3	03
138	45	130	7	3	1	3	3	10	7	16	dvcao	2026-05-23 17:22:28	2026-05-23 17:22:28	SOT366	Phát triển phần mềm mã nguồn mở	64.CNTT-3	Nguyễn Hải Triều	24	40	C3	03
139	43	5	7	2	1	3	3	1	7	7	dvcao	2026-05-23 17:22:58	2026-05-23 17:22:58	SOT366	Phát triển phần mềm mã nguồn mở	64.CNTT-1	Lê Thị Bích Hằng	12	40	G6.104	01
140	43	5	7	2	1	3	3	10	7	16	dvcao	2026-05-23 17:22:58	2026-05-23 17:22:58	SOT366	Phát triển phần mềm mã nguồn mở	64.CNTT-1	Lê Thị Bích Hằng	12	40	G6.104	01
141	46	9	7	8	1	3	3	1	7	7	dvcao	2026-05-23 17:23:49	2026-05-23 17:23:49	SOT332	Toán rời rạc	TOANRR	Nguyễn Hải Triều	24	50	G6.204	01
142	46	9	7	8	1	3	3	10	7	16	dvcao	2026-05-23 17:23:49	2026-05-23 17:23:49	SOT332	Toán rời rạc	TOANRR	Nguyễn Hải Triều	24	50	G6.204	01
143	47	6	7	4	3	3	5	1	7	7	dvcao	2026-05-23 17:25:06	2026-05-23 17:25:06	SOT320	Kỹ thuật lập trình (2LT + 1LT)	66.CNTT-1	Phạm Thị Kim Ngoan	13	40	G6.201	01
144	47	6	7	4	3	3	5	10	7	16	dvcao	2026-05-23 17:25:06	2026-05-23 17:25:06	SOT320	Kỹ thuật lập trình (2LT + 1LT)	66.CNTT-1	Phạm Thị Kim Ngoan	13	40	G6.201	01
145	48	3	7	5	1	3	3	1	7	7	dvcao	2026-05-23 17:25:32	2026-05-23 17:25:32	SOT320	Kỹ thuật lập trình (2LT + 1LT)	66.CNTT-2	Nguyễn Đình Hưng	7	40	G6.102	02
146	48	3	7	5	1	3	3	10	7	16	dvcao	2026-05-23 17:25:32	2026-05-23 17:25:32	SOT320	Kỹ thuật lập trình (2LT + 1LT)	66.CNTT-2	Nguyễn Đình Hưng	7	40	G6.102	02
147	49	9	7	6	6	3	8	1	7	7	dvcao	2026-05-23 17:26:13	2026-05-23 17:26:13	SOT320	Kỹ thuật lập trình (2LT + 1LT)	66.CNTT-3	Phạm Thị Kim Ngoan	13	40	G6.204	03
148	49	9	7	6	6	3	8	10	7	16	dvcao	2026-05-23 17:26:13	2026-05-23 17:26:13	SOT320	Kỹ thuật lập trình (2LT + 1LT)	66.CNTT-3	Phạm Thị Kim Ngoan	13	40	G6.204	03
149	50	13	7	3	6	3	8	1	7	7	dvcao	2026-05-23 17:26:48	2026-05-23 17:26:48	INS326	Cấu trúc dữ liệu và giải thuật	66.CNTT-1	Nguyễn Đình Hoàng Sơn	20	40	G6.304	01
150	50	13	7	3	6	3	8	10	7	16	dvcao	2026-05-23 17:26:48	2026-05-23 17:26:48	INS326	Cấu trúc dữ liệu và giải thuật	66.CNTT-1	Nguyễn Đình Hoàng Sơn	20	40	G6.304	01
151	51	9	7	2	1	3	3	1	7	7	dvcao	2026-05-23 17:27:15	2026-05-23 17:27:15	INS326	Cấu trúc dữ liệu và giải thuật	66.CNTT-2	Trần Minh Văn	22	40	G6.204	02
152	51	9	7	2	1	3	3	10	7	16	dvcao	2026-05-23 17:27:15	2026-05-23 17:27:15	INS326	Cấu trúc dữ liệu và giải thuật	66.CNTT-2	Trần Minh Văn	22	40	G6.204	02
153	52	10	7	2	6	3	8	1	7	7	dvcao	2026-05-23 17:27:42	2026-05-23 17:27:42	INS326	Cấu trúc dữ liệu và giải thuật	66.CNTT-3	Nguyễn Đình Hoàng Sơn	20	40	G6.301	03
154	52	10	7	2	6	3	8	10	7	16	dvcao	2026-05-23 17:27:43	2026-05-23 17:27:43	INS326	Cấu trúc dữ liệu và giải thuật	66.CNTT-3	Nguyễn Đình Hoàng Sơn	20	40	G6.301	03
155	53	43	7	5	1	3	3	1	7	7	dvcao	2026-05-23 17:34:30	2026-05-23 17:34:30	MAT327	Toán 1	66.KHHH-1	Nguyễn Quang Tuấn	74	40	G5.202	01
156	53	43	7	5	1	3	3	10	7	16	dvcao	2026-05-23 17:34:31	2026-05-23 17:34:31	MAT327	Toán 1	66.KHHH-1	Nguyễn Quang Tuấn	74	40	G5.202	01
157	54	66	7	3	6	3	8	1	7	7	dvcao	2026-05-23 17:35:13	2026-05-23 17:35:13	MAT327	Toán 1	65.DDT-2	Nguyễn Thị Hà	73	40	G2.204	02
158	54	66	7	3	6	3	8	10	7	16	dvcao	2026-05-23 17:35:13	2026-05-23 17:35:13	MAT327	Toán 1	65.DDT-2	Nguyễn Thị Hà	73	40	G2.204	02
159	55	66	7	6	3	3	5	1	7	7	dvcao	2026-05-23 17:36:26	2026-05-23 17:36:26	MAT327	Toán 1	66.KHHH-2	Nguyễn Quang Tuấn	74	40	G2.204	03
160	55	66	7	6	3	3	5	10	7	16	dvcao	2026-05-23 17:36:27	2026-05-23 17:36:27	MAT327	Toán 1	66.KHHH-2	Nguyễn Quang Tuấn	74	40	G2.204	03
161	57	5	7	5	1	3	3	1	7	7	dvcao	2026-05-25 00:25:44	2026-05-25 00:25:44	INT6208	Phát triển phần mềm hướng đối tượng	65.CNTT-1	Lê Thị Bích Hằng	12	40	G6.104	01
162	57	5	7	5	1	3	3	10	7	16	dvcao	2026-05-25 00:25:44	2026-05-25 00:25:44	INT6208	Phát triển phần mềm hướng đối tượng	65.CNTT-1	Lê Thị Bích Hằng	12	40	G6.104	01
163	60	58	8	2	6	3	8	1	3	3	dvcao	2026-05-26 12:14:42	2026-05-26 12:14:42	SOT349	Công nghệ phần mềm	65.CNTT-1	Bùi Chí Thành	6	70	G2.102	01
164	60	58	8	2	6	3	8	7	7	13	dvcao	2026-05-26 12:14:42	2026-05-26 12:14:42	SOT349	Công nghệ phần mềm	65.CNTT-1	Bùi Chí Thành	6	70	G2.102	01
165	60	58	8	2	6	3	8	16	4	19	dvcao	2026-05-26 12:14:42	2026-05-26 12:14:42	SOT349	Công nghệ phần mềm	65.CNTT-1	Bùi Chí Thành	6	70	G2.102	01
166	60	87	8	3	1	3	3	1	3	3	dvcao	2026-05-26 12:15:37	2026-05-26 12:15:37	SOT349	Công nghệ phần mềm	65.CNTT-1	Bùi Chí Thành	6	70	G3.303	01
167	60	87	8	3	1	3	3	7	7	13	dvcao	2026-05-26 12:15:37	2026-05-26 12:15:37	SOT349	Công nghệ phần mềm	65.CNTT-1	Bùi Chí Thành	6	70	G3.303	01
168	60	87	8	3	1	3	3	16	4	19	dvcao	2026-05-26 12:15:38	2026-05-26 12:15:38	SOT349	Công nghệ phần mềm	65.CNTT-1	Bùi Chí Thành	6	70	G3.303	01
172	62	65	8	6	4	2	5	1	3	3	dvcao	2026-05-26 12:21:19	2026-05-26 12:21:19	POL333	Tư tưởng Hồ Chí Minh	TTHCM	Nguyễn Hữu Tâm	45	40	G2.203	01
173	62	65	8	6	4	2	5	7	4	10	dvcao	2026-05-26 12:21:20	2026-05-26 12:21:20	POL333	Tư tưởng Hồ Chí Minh	TTHCM	Nguyễn Hữu Tâm	45	40	G2.203	01
174	62	68	8	7	1	2	2	1	3	3	dvcao	2026-05-26 12:21:20	2026-05-26 12:21:20	POL333	Tư tưởng Hồ Chí Minh	TTHCM	Nguyễn Hữu Tâm	45	40	G2.302	01
175	62	68	8	7	1	2	2	7	4	10	dvcao	2026-05-26 12:21:21	2026-05-26 12:21:21	POL333	Tư tưởng Hồ Chí Minh	TTHCM	Nguyễn Hữu Tâm	45	40	G2.302	01
179	64	78	8	3	6	2	7	1	3	3	dvcao	2026-05-28 11:48:25	2026-05-28 17:01:33	SOT380	Kiến trúc và thiết kế phần mềm	65.CNTT-1	Huỳnh Tuấn Anh	10	70	G3.101	01
180	64	78	8	3	6	2	7	7	7	13	dvcao	2026-05-28 11:48:25	2026-05-28 17:01:33	SOT380	Kiến trúc và thiết kế phần mềm	65.CNTT-1	Huỳnh Tuấn Anh	10	70	G3.101	01
183	65	74	8	3	1	3	3	1	3	3	dvcao	2026-05-28 11:53:10	2026-05-28 11:53:10	SOT380	Kiến trúc và thiết kế phần mềm	65.CNTT-2	Huỳnh Tuấn Anh	10	70	G2.501	02
184	65	74	8	3	1	3	3	7	7	13	dvcao	2026-05-28 11:53:10	2026-05-28 11:53:10	SOT380	Kiến trúc và thiết kế phần mềm	65.CNTT-2	Huỳnh Tuấn Anh	10	70	G2.501	02
185	65	74	8	3	1	3	3	16	4	19	dvcao	2026-05-28 11:53:11	2026-05-28 11:53:11	SOT380	Kiến trúc và thiết kế phần mềm	65.CNTT-2	Huỳnh Tuấn Anh	10	70	G2.501	02
186	66	78	8	3	8	3	10	1	3	3	dvcao	2026-05-28 11:54:16	2026-05-28 11:54:16	SOT379	Lập trình thiết bị di động	65.CNTT-1	Huỳnh Tuấn Anh	10	80	G3.101	01
187	66	78	8	3	8	3	10	7	7	13	dvcao	2026-05-28 11:54:16	2026-05-28 11:54:16	SOT379	Lập trình thiết bị di động	65.CNTT-1	Huỳnh Tuấn Anh	10	80	G3.101	01
188	66	78	8	3	8	3	10	16	4	19	dvcao	2026-05-28 11:54:17	2026-05-28 11:54:17	SOT379	Lập trình thiết bị di động	65.CNTT-1	Huỳnh Tuấn Anh	10	80	G3.101	01
189	67	74	8	2	1	3	3	1	3	3	dvcao	2026-05-28 11:56:50	2026-05-28 11:56:50	SOT379	Lập trình thiết bị di động	65.CNTT-2	Mai Cường Thọ	18	80	G2.501	02
190	67	74	8	2	1	3	3	7	8	14	dvcao	2026-05-28 11:56:50	2026-05-28 11:56:50	SOT379	Lập trình thiết bị di động	65.CNTT-2	Mai Cường Thọ	18	80	G2.501	02
191	67	74	8	2	1	3	3	16	4	19	dvcao	2026-05-28 11:56:51	2026-05-28 11:56:51	SOT379	Lập trình thiết bị di động	65.CNTT-2	Mai Cường Thọ	18	80	G2.501	02
192	68	63	8	4	3	3	5	1	3	3	dvcao	2026-05-28 12:00:02	2026-05-28 12:00:02	SOT352	Quản lý dự án phần mềm	65.CNTT-2	Bùi Chí Thành	6	60	G2.201	01
193	68	63	8	4	3	3	5	7	8	14	dvcao	2026-05-28 12:00:02	2026-05-28 12:00:02	SOT352	Quản lý dự án phần mềm	65.CNTT-2	Bùi Chí Thành	6	60	G2.201	01
194	68	63	8	4	3	3	5	16	4	19	dvcao	2026-05-28 12:00:03	2026-05-28 12:00:03	SOT352	Quản lý dự án phần mềm	65.CNTT-2	Bùi Chí Thành	6	60	G2.201	01
195	61	65	8	6	1	3	3	1	3	3	dvcao	2026-05-28 12:00:39	2026-05-28 12:00:39	SOT349	Công nghệ phần mềm	65.CNTT-2	Bùi Chí Thành	6	80	G2.203	02
196	61	65	8	6	1	3	3	7	8	14	dvcao	2026-05-28 12:00:39	2026-05-28 12:00:39	SOT349	Công nghệ phần mềm	65.CNTT-2	Bùi Chí Thành	6	80	G2.203	02
197	61	65	8	6	1	3	3	16	4	19	dvcao	2026-05-28 12:00:40	2026-05-28 12:00:40	SOT349	Công nghệ phần mềm	65.CNTT-2	Bùi Chí Thành	6	80	G2.203	02
201	69	6	8	5	1	3	3	1	3	3	dvcao	2026-05-28 15:56:08	2026-05-28 15:56:08	SOT332	Toán rời rạc	65.CNTT-1	Nguyễn Hải Triều	24	40	G6.201	01
202	69	6	8	5	1	3	3	7	7	13	dvcao	2026-05-28 15:56:08	2026-05-28 15:56:08	SOT332	Toán rời rạc	65.CNTT-1	Nguyễn Hải Triều	24	40	G6.201	01
203	69	6	8	5	1	3	3	16	4	19	dvcao	2026-05-28 15:56:09	2026-05-28 15:56:09	SOT332	Toán rời rạc	65.CNTT-1	Nguyễn Hải Triều	24	40	G6.201	01
204	70	9	8	7	6	3	8	1	3	3	dvcao	2026-05-28 15:56:41	2026-05-28 15:56:41	SOT332	Toán rời rạc	65.CNTT-2	Nguyễn Hải Triều	24	40	G6.204	02
205	70	9	8	7	6	3	8	7	7	13	dvcao	2026-05-28 15:56:41	2026-05-28 15:56:41	SOT332	Toán rời rạc	65.CNTT-2	Nguyễn Hải Triều	24	40	G6.204	02
206	70	9	8	7	6	3	8	16	4	19	dvcao	2026-05-28 15:56:42	2026-05-28 15:56:42	SOT332	Toán rời rạc	65.CNTT-2	Nguyễn Hải Triều	24	40	G6.204	02
207	71	8	8	4	3	3	5	1	3	3	dvcao	2026-05-28 15:57:22	2026-05-28 15:57:22	SOT331	Lập trình hướng đối tượng	66.CNTT-1	Phạm Thị Kim Ngoan	13	60	G6.203	01
208	71	8	8	4	3	3	5	7	7	13	dvcao	2026-05-28 15:57:23	2026-05-28 15:57:23	SOT331	Lập trình hướng đối tượng	66.CNTT-1	Phạm Thị Kim Ngoan	13	60	G6.203	01
209	71	8	8	4	3	3	5	16	4	19	dvcao	2026-05-28 15:57:23	2026-05-28 15:57:23	SOT331	Lập trình hướng đối tượng	66.CNTT-1	Phạm Thị Kim Ngoan	13	60	G6.203	01
210	72	3	8	2	8	3	10	1	3	3	dvcao	2026-05-28 15:58:20	2026-05-28 15:58:20	SOT331	Lập trình hướng đối tượng	65.CNTT-2	Nguyễn Đình Hưng	7	60	G6.102	02
211	72	3	8	2	8	3	10	7	7	13	dvcao	2026-05-28 15:58:20	2026-05-28 15:58:20	SOT331	Lập trình hướng đối tượng	65.CNTT-2	Nguyễn Đình Hưng	7	60	G6.102	02
212	72	3	8	2	8	3	10	16	4	19	dvcao	2026-05-28 15:58:20	2026-05-28 15:58:20	SOT331	Lập trình hướng đối tượng	65.CNTT-2	Nguyễn Đình Hưng	7	60	G6.102	02
181	64	78	8	3	6	2	7	16	4	19	dvcao	2026-05-28 11:48:26	2026-05-28 17:01:33	SOT380	Kiến trúc và thiết kế phần mềm	65.CNTT-1	Huỳnh Tuấn Anh	10	70	G3.101	01
198	64	73	8	2	9	2	10	1	3	3	dvcao	2026-05-28 15:54:54	2026-05-28 17:01:33	SOT380	Kiến trúc và thiết kế phần mềm	65.CNTT-1	Huỳnh Tuấn Anh	10	70	G2.404	01
199	64	73	8	2	9	2	10	7	7	13	dvcao	2026-05-28 15:54:55	2026-05-28 17:01:33	SOT380	Kiến trúc và thiết kế phần mềm	65.CNTT-1	Huỳnh Tuấn Anh	10	70	G2.404	01
200	64	73	8	2	9	2	10	16	4	19	dvcao	2026-05-28 15:54:55	2026-05-28 17:01:33	SOT380	Kiến trúc và thiết kế phần mềm	65.CNTT-1	Huỳnh Tuấn Anh	10	70	G2.404	01
\.


--
-- Data for Name: ton_giaos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ton_giaos (id, ten_ton_giao, thu_tu, created_at, updated_at) FROM stdin;
1	Không	1	2026-05-04 11:07:20	2026-05-04 11:07:20
2	Phật giáo	2	2026-05-04 11:07:20	2026-05-04 11:07:20
3	Công giáo	3	2026-05-04 11:07:20	2026-05-04 11:07:20
4	Tin lành	4	2026-05-04 11:07:20	2026-05-04 11:07:20
5	Cao đài	5	2026-05-04 11:07:20	2026-05-04 11:07:20
6	Phật giáo Hòa Hảo	6	2026-05-04 11:07:20	2026-05-04 11:07:20
7	Hồi giáo	7	2026-05-04 11:07:20	2026-05-04 11:07:20
8	Tôn giáo Baha'i	8	2026-05-04 11:07:20	2026-05-04 11:07:20
9	Tịnh độ Cư sỹ Phật hội	9	2026-05-04 11:07:20	2026-05-04 11:07:20
10	Cơ đốc Phục lâm	10	2026-05-04 11:07:20	2026-05-04 11:07:20
11	Phật giáo Tứ Ân Hiếu nghĩa	11	2026-05-04 11:07:20	2026-05-04 11:07:20
12	Minh Sư đạo	12	2026-05-04 11:07:20	2026-05-04 11:07:20
13	Minh lý đạo - Tam Tông Miếu	13	2026-05-04 11:07:20	2026-05-04 11:07:20
14	Bà-la-môn giáo	14	2026-05-04 11:07:20	2026-05-04 11:07:20
15	Mặc môn	15	2026-05-04 11:07:20	2026-05-04 11:07:20
16	Phật giáo Hiếu Nghĩa Tà Lơn	16	2026-05-04 11:07:20	2026-05-04 11:07:20
17	Bửu Sơn Kỳ hương	17	2026-05-04 11:07:20	2026-05-04 11:07:20
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, username, password, role_id, status, last_login_at, remember_token, created_at, updated_at, profile_id, profile_type) FROM stdin;
53	2026030	$2y$08$5H54Xzf0z3VtyTm6uhcLHOvD5Oaz4PHXbKruOenHivjJ5DwSWBJkK	2	t	\N	\N	2026-05-17 16:33:11	2026-05-17 16:33:11	37	App\\Models\\CanBo
156	65134313	$2y$08$xtz./ninaQKVm7/cIIFaPOWOzJgNtjW2m2UiuIAMK5YsaO9Q24VyC	1	t	2026-05-26 12:04:57	\N	2026-05-22 17:59:28	2026-05-26 12:04:57	44	App\\Models\\SinhVien
49	2026026	$2y$08$/famm.peC0rJYrPk9dVeKepb2Bx2A5A1Pwe9S7nGaM92elAG5AiLC	2	t	\N	\N	2026-05-17 16:09:30	2026-05-17 16:09:30	33	App\\Models\\CanBo
21	2026001	$2y$08$Ur70AzQ5iAmYnK/VLBa20OPMhUnbwRgHzx/y8eSkoV.OVOutqaZSm	2	t	2026-05-22 17:44:00	\N	2026-05-17 15:08:49	2026-05-22 17:44:00	5	App\\Models\\CanBo
23	2026003	$2y$08$C1B1zNi6DpZcB1BjYOIzG.GfzwgiTGhznYWch3z2Xt2RUMn0Uzf5y	2	t	\N	\N	2026-05-17 15:09:35	2026-05-17 15:09:35	7	App\\Models\\CanBo
50	2026027	$2y$08$YRF5ksXX5q18cyBfwNkK/eBjYfZDkFL3eABUm5kz7Jzj1pyKFTtEm	2	t	\N	\N	2026-05-17 16:10:38	2026-05-17 16:10:38	34	App\\Models\\CanBo
158	65130002	$2y$08$CPD2ARQSyRsPCT9P.I2vmuzAn9Ocq6Dh5CajFFIc4BmLgN/7fLTJu	1	t	2026-05-23 17:51:51	\N	2026-05-22 18:03:10	2026-05-23 17:51:51	46	App\\Models\\SinhVien
51	2026028	$2y$08$BBxB32iPKFv1Qrr5GN3Hf.GMpKmJauFHGY/RPBN5tK7CfY6jfclJy	2	t	\N	\N	2026-05-17 16:11:12	2026-05-17 16:11:12	35	App\\Models\\CanBo
25	2026004	$2y$08$jkcGkp8f8iVKFz4hoRfNwOYA6wR2rPAJl5ogzaxTjHchCPtiR.suK	2	t	\N	\N	2026-05-17 15:10:35	2026-05-17 15:10:35	9	App\\Models\\CanBo
26	2026005	$2y$08$l9krDTP28Ak/F4KwtA.zXOpN9grHlHQqKT9LOVzT2zPaokUtpxBSu	2	t	\N	\N	2026-05-17 15:10:58	2026-05-17 15:10:58	10	App\\Models\\CanBo
52	2026029	$2y$08$rqOCj2IDIFke90qd/bjGu.KUvE8tmOqAwOqQnIIAxTp/CsN4szw3K	2	t	\N	\N	2026-05-17 16:11:53	2026-05-17 16:11:53	36	App\\Models\\CanBo
33	2026010	$2y$08$c3E1mYH0QhBMdFIXXPrq1.gQ9mjsj.uW7K6xIlc9xNOgR7R0gw5c.	2	t	2026-05-26 10:38:09	\N	2026-05-17 15:32:15	2026-05-26 10:38:09	17	App\\Models\\CanBo
160	65130004	$2y$08$EeMvaaIlXKWhL/ObgHZnkOwlSMDCIQYEgFeHFr/DgshDcw1dQO3vu	1	t	2026-05-23 17:54:45	\N	2026-05-22 18:08:57	2026-05-23 17:54:45	48	App\\Models\\SinhVien
154	65133141	$2y$08$dlVpOmsJLFO4YQvQ3ooa4e6Na5egaTSsUHb0023V8yAm0GgdApmy.	1	t	2026-05-29 16:33:37	\N	2026-05-22 17:54:21	2026-06-01 15:26:43	42	App\\Models\\SinhVien
22	2026002	$2y$08$5i0wGynKp4lJ71FkKGwhM.8zaVuP0j5IJSs37OKLoXqr1RBw0/E4O	2	t	2026-05-29 16:19:29	\N	2026-05-17 15:09:10	2026-05-29 16:19:29	6	App\\Models\\CanBo
28	2026007	$2y$08$Xt6/i6UHeZxD3TUxA/hcsualtP35JgCF.h0XTayKOL.qUjETtuS92	2	t	\N	\N	2026-05-17 15:12:40	2026-05-17 15:12:40	12	App\\Models\\CanBo
14	Admin	$2y$12$iRqYkoc7ufQMmYJjQ2d2zOWBbDBrSQlE8HWiN1p7OfukXiEwShcgi	5	t	2026-05-29 16:18:51	\N	2026-05-04 11:07:14	2026-05-29 16:18:51	\N	\N
54	2026031	$2y$08$1q1tc.S8m8GoffUEJGc0vuKXkSVyxa0FUc4/oafYtcAIFXeey5AyS	2	t	\N	\N	2026-05-17 16:34:11	2026-05-17 16:34:11	38	App\\Models\\CanBo
29	2026006	$2y$08$Us/wdov3Lkp7Z7Qm3sjvVOW1967XvL1UbVmL.68zYyo6zqC7Cm7Di	2	t	\N	\N	2026-05-17 15:13:08	2026-05-17 15:13:08	13	App\\Models\\CanBo
55	2026032	$2y$08$G5Fj3x7.P3jULFc/5529/.sfn4.SLCD6UmNXs1K66z2/TnXhV6MU6	2	t	\N	\N	2026-05-17 16:34:46	2026-05-17 16:34:46	39	App\\Models\\CanBo
162	2026089	$2y$08$fSdEaXTEu0yJmqJIWLNcruuAm9UOA1z2Y2WlqKfT4mt81OM9IHe46	2	t	\N	\N	2026-05-22 18:15:39	2026-05-22 18:15:39	99	App\\Models\\CanBo
10	admin	$2y$10$N9t7d2SFjYySg14zzfbyw.I8MuaFd0d0fa7xHgXkUYdNgBzRIOoPO	5	t	2026-03-31 15:19:36	\N	2026-03-30 18:04:00	2026-03-31 15:19:36	\N	\N
56	2026033	$2y$08$bxs2246qirr8F9rVkQS4VO/zVD6ugAVyNyPzQfldq7yyPuFO2LWTy	2	t	\N	\N	2026-05-17 16:35:14	2026-05-17 16:35:14	40	App\\Models\\CanBo
57	2026034	$2y$08$Y8ZcFv.xlaeyfpwejBSfE.c7/rnuKhzK/cr.vJgE2QtUi0STb7F32	2	t	\N	\N	2026-05-17 16:35:39	2026-05-17 16:35:39	41	App\\Models\\CanBo
58	2026035	$2y$08$DGjwKM3CnwEtWVJIqXjrxOYzZyX.qVnsuePKR9/Gmrwp7J6FcdzNq	2	t	\N	\N	2026-05-17 16:36:14	2026-05-17 16:36:14	42	App\\Models\\CanBo
35	2026012	$2y$08$EDV3Vb0cCklzqvGQlcSiJOYoFTx4FuHUhxuMRAiDo4LhaTZ4CdPHa	2	t	2026-05-19 19:17:12	\N	2026-05-17 15:33:33	2026-05-19 19:17:12	19	App\\Models\\CanBo
31	2026008	$2y$08$CTgAai3d6yhyRjA73ZkF1u6q9DVIqdHuDET8I/g7ZRqRrpqQsmT6i	2	t	\N	\N	2026-05-17 15:31:15	2026-05-17 15:31:15	15	App\\Models\\CanBo
32	2026009	$2y$08$ES06hAIYECtiA2vCHZfnpuIH5MG7XhAXiyPo6.ZfH/r9gSOAOfqCK	2	t	\N	\N	2026-05-17 15:31:50	2026-05-17 15:31:50	16	App\\Models\\CanBo
34	2026011	$2y$08$Xz1nLqTDYlXkOqKa0w.LRuf10tXONMp2dIHKz8rylxemPtxT5e9ke	2	t	\N	\N	2026-05-17 15:32:57	2026-05-17 15:32:57	18	App\\Models\\CanBo
36	2026013	$2y$08$Qu06p/.R0c.zeYnJl9d3Zu0jpOnAyCTAYOyv0azpQBk5Qrvay4Z/6	2	t	\N	\N	2026-05-17 15:34:00	2026-05-17 15:34:00	20	App\\Models\\CanBo
37	2026014	$2y$08$8okQMmIuO148mSPMm30VQ.QXhq37CioAN8gRfE6c73ERQuNkd7MYK	2	t	\N	\N	2026-05-17 15:34:40	2026-05-17 15:34:40	21	App\\Models\\CanBo
38	2026015	$2y$08$qenfBWTS2r4nOTKRiycrYeh/YlB2vGw37BBnvbB3T80jlwLF51OfK	2	t	\N	\N	2026-05-17 15:35:24	2026-05-17 15:35:24	22	App\\Models\\CanBo
39	2026016	$2y$08$zCd2UoKEhdACuacJ1HI6a.xScTraNycBwHYSqLjmyZ2GSxpZZpW8G	2	t	\N	\N	2026-05-17 15:36:05	2026-05-17 15:36:05	23	App\\Models\\CanBo
40	2026017	$2y$08$H5pNCls.D68vD0.iIArPeuUCDTSrCuJUo7OeuuRkLxgZK30B1vYXy	2	t	\N	\N	2026-05-17 15:36:47	2026-05-17 15:36:47	24	App\\Models\\CanBo
41	2026018	$2y$08$ZfF2y/0RvGDiZRvXjNHoReJrwyvqvjTsZxM3nodDc685GHJLqHhBa	2	t	\N	\N	2026-05-17 15:37:06	2026-05-17 15:37:06	25	App\\Models\\CanBo
42	2026019	$2y$08$Vb.Csr1gJQnF4kVrD2ySl.Ce40swba3Aazk65NtdHrEN32P42D2Qe	2	t	\N	\N	2026-05-17 15:37:27	2026-05-17 15:37:27	26	App\\Models\\CanBo
43	2026020	$2y$08$1cZ0TuCXvMjS1nHzchkQ1u/KD49FG/yCFF/G4zOKfoZO6a2lWYDjm	2	t	\N	\N	2026-05-17 15:38:10	2026-05-17 15:38:10	27	App\\Models\\CanBo
44	2026021	$2y$08$PZ8Aq98Q7yJx7i5c5deoBeejxmN039448MUaCMdqP.HQ7yjXJYP5O	2	t	\N	\N	2026-05-17 15:39:04	2026-05-17 15:39:04	28	App\\Models\\CanBo
45	2026022	$2y$08$GVHb0BEnCllu/uSFQdK5Culz4B4JO.lwx8n8zRRMYSa7RYDJLFyiC	2	t	\N	\N	2026-05-17 15:39:32	2026-05-17 15:39:32	29	App\\Models\\CanBo
46	2026023	$2y$08$Tjl7xdBEplenvAXRQnybYuCSY8mhiDrYACRGYNoB8f5E2eKbdSpd2	2	t	\N	\N	2026-05-17 15:40:16	2026-05-17 15:40:16	30	App\\Models\\CanBo
47	2026024	$2y$08$Hh0gy4WBgh65mcW28myAkeM90N4m4bMbqHSiC.paQqRgzvE4Wk38a	2	t	\N	\N	2026-05-17 15:40:47	2026-05-17 15:40:47	31	App\\Models\\CanBo
48	2026025	$2y$08$lsuo1E5gw/eORQG/pGs4Bu4PHS56H24qH4D9ZyaPsMPyE348.V2k.	2	t	\N	\N	2026-05-17 15:42:20	2026-05-17 15:42:20	32	App\\Models\\CanBo
59	2026036	$2y$08$KTjRhqAWeEXktwUdfa5ubOOnn7fi5570gvkFHaThE8Xd6TlgiAMte	2	t	\N	\N	2026-05-17 16:36:43	2026-05-17 16:36:43	43	App\\Models\\CanBo
60	2026037	$2y$08$l47OXc8FRKhir1ox8c5XmegerDqqH9A436gycNiY38W3gm2W4KCH6	2	t	\N	\N	2026-05-17 16:37:13	2026-05-17 16:37:13	44	App\\Models\\CanBo
61	2026038	$2y$08$suww.cWinY7zLfaZby53U.SI51pxhqxUkYfPWnZ202f6/77Vw9izy	2	t	\N	\N	2026-05-17 16:37:48	2026-05-17 16:37:48	45	App\\Models\\CanBo
63	2026040	$2y$08$ogzdhmcIKPR0bL2DOOY4Quy60nrwP23jwEjDD3/E6mXXmpaD5RyDK	2	t	2026-05-24 13:05:26	\N	2026-05-17 16:38:44	2026-05-24 13:05:26	47	App\\Models\\CanBo
62	2026039	$2y$08$1yLZ0Olw1j9Ah0lstD431ewE4AR3aC2TPUlh2fujdM94nRXuquOKS	2	t	\N	\N	2026-05-17 16:38:17	2026-05-17 16:38:17	46	App\\Models\\CanBo
64	2026041	$2y$08$4ih.owMsSrYjjfsazVNvQO720Vt1hHsLRvit9uhuAlx1RggGrWc6m	2	t	\N	\N	2026-05-17 16:39:14	2026-05-17 16:39:14	48	App\\Models\\CanBo
65	2026042	$2y$08$/IzOT2/sjnXOztulSg4VouRgg0yletua7cOtIrF9GHl7lJUOEpf8G	2	t	\N	\N	2026-05-17 16:39:43	2026-05-17 16:39:43	49	App\\Models\\CanBo
66	2026043	$2y$08$4FTeXMYpnCDJWgtfvd7Vjucqtt0rPIHeFMktRaB8oIDiULZ03J60e	2	t	\N	\N	2026-05-17 16:40:15	2026-05-17 16:40:15	50	App\\Models\\CanBo
67	2026044	$2y$08$pFEEnGgeJ2BhULTr7aRTuuMfXiJsxO0gKY5qd33be7E6HPqY0g2Wy	2	t	\N	\N	2026-05-17 16:40:55	2026-05-17 16:40:55	51	App\\Models\\CanBo
68	2026045	$2y$08$e5bUVgTWamgkXC76zoFD1..3hjVhLdeSR0wdrvAgK8R0MTsT5D72G	2	t	\N	\N	2026-05-17 16:41:14	2026-05-17 16:41:14	52	App\\Models\\CanBo
69	2026046	$2y$08$xDhB1CfHKlHln9PJendyPuzhwAz3CJJ0dsWiqMHmIFXjfj4QwJ3RO	2	t	\N	\N	2026-05-17 16:41:44	2026-05-17 16:41:44	53	App\\Models\\CanBo
70	2026047	$2y$08$Xp8gKiuUgB.F./AyYipyvuQarhgML6uTqaytYPfc1ygCXnEaffSJq	2	t	\N	\N	2026-05-17 16:42:27	2026-05-17 16:42:27	54	App\\Models\\CanBo
71	2026048	$2y$08$5E9Ue4zA7D97GK4FQ8jwSulSQOzh9Dl3XmGNSpHsFEfUr8Gbdv74u	2	t	\N	\N	2026-05-17 16:44:57	2026-05-17 16:44:57	55	App\\Models\\CanBo
72	2026049	$2y$08$62wK08zIGNSFpfpgCqynvuqumU/MwtuDCevTG0PkhzCm7OVLy2U.G	2	t	\N	\N	2026-05-17 16:45:17	2026-05-17 16:45:17	56	App\\Models\\CanBo
73	2026050	$2y$08$RZEYEw9AdwZdFxZrX1cSduovZxKlder732870roHJBK1VdHc6uURK	2	t	\N	\N	2026-05-17 16:45:49	2026-05-17 16:45:49	57	App\\Models\\CanBo
74	2026051	$2y$08$bMu1BoNmDeOJWT1.81vwHOn8tGQZcLFEBtIciNs4gZXmXxHpG1q1i	2	t	\N	\N	2026-05-17 16:46:31	2026-05-17 16:46:31	58	App\\Models\\CanBo
75	2026052	$2y$08$K8Z9aBpVgrKAqqiKEns5o.ymOCcLPrvmCD2bM4mrPLXD.ggcf1vCS	2	t	\N	\N	2026-05-17 16:46:57	2026-05-17 16:46:57	59	App\\Models\\CanBo
76	2026053	$2y$08$5Hf6YFY.MQHqWzYzdg.2ReyV523vESDTXC1NXJhlL6aViQxCv3Tj2	2	t	\N	\N	2026-05-17 16:48:23	2026-05-17 16:48:23	60	App\\Models\\CanBo
77	2026054	$2y$08$Mjl1FLWF19CKLD2wSCXR7eQq2T9atPwDRJUKAmNMwrSj6LsyofH32	2	t	\N	\N	2026-05-17 16:48:52	2026-05-17 16:48:52	61	App\\Models\\CanBo
78	2026055	$2y$08$Fl8eyPZSlAnKzRSrz6eFy.3IUCSiSBldi.PA4SSetdGIrN7VNtR4e	2	t	\N	\N	2026-05-17 16:49:32	2026-05-17 16:49:32	62	App\\Models\\CanBo
79	2026056	$2y$08$1o0nf6/Jyu8svymGgJdvbeqRkq/qhpaV43pprywhKYHMMQnFQScru	2	t	\N	\N	2026-05-17 16:49:54	2026-05-17 16:49:54	63	App\\Models\\CanBo
80	2026057	$2y$08$9bGeF.jFsNRnUML/bfd7h.WwR4mEu/kuwH3sFB2X18J46mKWN9jmC	2	t	\N	\N	2026-05-17 16:50:35	2026-05-17 16:50:35	64	App\\Models\\CanBo
81	2026058	$2y$08$rREkVHMs6FLncGQqLcRO1O73U0Jyu32CGEWvdLWe.mVhirl29XT6.	2	t	\N	\N	2026-05-17 16:53:05	2026-05-17 16:53:05	65	App\\Models\\CanBo
82	2026059	$2y$08$3o5u4aclCOQA6lDoQpadau1KlCYUkKiqsqvzdk3wqTXJNICkeeRa6	2	t	\N	\N	2026-05-17 16:53:39	2026-05-17 16:53:39	66	App\\Models\\CanBo
83	2026060	$2y$08$M7aChvNqChVYiFrCwMy4ge4YC843Q2s6NrxGLg7Gq7agmJV0Asgiy	2	t	\N	\N	2026-05-17 16:56:01	2026-05-17 16:56:01	67	App\\Models\\CanBo
84	2026061	$2y$08$zHhKVMxB0A./Ksyt2X/5aO406uzaQjs2dYmoZh/3JHLGdO48JgRLK	2	t	\N	\N	2026-05-17 16:56:28	2026-05-17 16:56:28	68	App\\Models\\CanBo
85	2026062	$2y$08$ihwgt8B2qeRCh7ttRbDFyeR39BK.GnFhflcN5m3oBMZoNr5AXg4P6	2	t	\N	\N	2026-05-17 16:56:52	2026-05-17 16:56:52	69	App\\Models\\CanBo
86	2026063	$2y$08$MZRVCAa01QK9vsl3txSpn.gfdB7r.xxQbM7w5Vg9VwLVN2Pca4thu	2	t	\N	\N	2026-05-17 16:57:09	2026-05-17 16:57:09	70	App\\Models\\CanBo
87	2026064	$2y$08$vKNqW5Mxi4rjwUA17ZESw.itO8cSaXmAsx4YWTRt3BwH.Uevq0HAq	2	t	\N	\N	2026-05-17 16:57:35	2026-05-17 16:57:35	71	App\\Models\\CanBo
88	2026065	$2y$08$8HTCfow3XPdvo/vYODSZROSY.EcGp918sSe4nqzlWuS0shDBLmERC	2	t	\N	\N	2026-05-17 16:58:39	2026-05-17 16:58:39	72	App\\Models\\CanBo
89	2026066	$2y$08$u9ynADLm6CTdbD3jFFnnOOfJPFIZVgQGLxouum0nt5yybxaU54OW2	2	t	\N	\N	2026-05-17 16:59:02	2026-05-17 16:59:02	73	App\\Models\\CanBo
90	2026067	$2y$08$Gtn3GuSzkSzd53ExIIb0wuKLxIXGNV7KTQ.Y60GjDvi6rzQN7O14W	2	t	\N	\N	2026-05-17 16:59:27	2026-05-17 16:59:27	74	App\\Models\\CanBo
91	2026068	$2y$08$H3fgxsdfbmywDSCqyTmfnuBKS.B6yYkXHZgWSl/7r/Az.f6CuOOkq	2	t	\N	\N	2026-05-17 16:59:54	2026-05-17 16:59:54	75	App\\Models\\CanBo
92	2026069	$2y$08$2Rcs2g8zjMJEanJ3y3BP7eFbUyhdFch8aqEh4xnROBhYGAIie6dbO	2	t	\N	\N	2026-05-17 17:00:19	2026-05-17 17:00:19	76	App\\Models\\CanBo
93	2026070	$2y$08$qK3GMhPEPHhz0WCve26Czu8fnPwkzkIfAVg1B2B0k/hhCbHLVXDFy	2	t	\N	\N	2026-05-17 17:00:38	2026-05-17 17:00:38	77	App\\Models\\CanBo
94	2026071	$2y$08$GerKSEhXuJVcYuS5iUEQrek5eXKoj7OWTTjnb0cCkuT9/1DMN6Xom	2	t	\N	\N	2026-05-17 17:01:08	2026-05-17 17:01:08	78	App\\Models\\CanBo
95	2026072	$2y$08$6ksyjD5URW9zB.FFGHSqN.zpn5//FKAb8/4UdmxQr4fS/qShmPFQq	2	t	\N	\N	2026-05-17 17:01:48	2026-05-17 17:01:48	79	App\\Models\\CanBo
96	2026073	$2y$08$FGsVy5AKyeaPqja5S/U7CuBh5AOZauFQ4SqZgrd87BIGJ3te7VXEG	2	t	\N	\N	2026-05-17 17:02:50	2026-05-17 17:02:50	80	App\\Models\\CanBo
97	2026074	$2y$08$jna7Gs/7ODUYmQ6jotfj/.NerjBxH/TIrrl/SNeZkUt6HQwLGmIwS	2	t	\N	\N	2026-05-17 17:03:12	2026-05-17 17:03:12	81	App\\Models\\CanBo
98	2026075	$2y$08$P/Mox4r6mQ2MKJ75GVqYJe1gw8GiTNIrTvjLflAG4HdTAm0VjKGmm	2	t	\N	\N	2026-05-17 17:04:03	2026-05-17 17:04:03	82	App\\Models\\CanBo
99	2026076	$2y$08$pNKG/SW7d.1fbqV5BsyEzu3GTD.ELkL98Gr.DdWf3SrvizChbZeZO	2	t	\N	\N	2026-05-17 17:04:26	2026-05-17 17:04:26	83	App\\Models\\CanBo
100	2026077	$2y$08$hfSGCO14cw8oEmzjRGx9t.f97VycBBqD/5LGLIusDKzx6vL0WBbni	2	t	\N	\N	2026-05-17 17:04:49	2026-05-17 17:04:49	84	App\\Models\\CanBo
101	2026078	$2y$08$bQXPCQprk6RYV7UxOjTl1eemEydsZsvrGaTSCvSJLiTmSy2z8qJh2	2	t	\N	\N	2026-05-17 17:12:10	2026-05-17 17:12:10	85	App\\Models\\CanBo
103	2026080	$2y$08$sjUTcwOCY43d7bGTMTpKUOm0FuaImTW7vylwnBbIkoIzUjn8/1v3C	2	t	\N	\N	2026-05-17 22:20:46	2026-05-17 22:20:46	87	App\\Models\\CanBo
165	2026092	$2y$08$W/nSttHZye909JQkx9Zhvejn.FwPbngu/MoG6if3ZGA.VpiV8N/J6	2	t	\N	\N	2026-05-22 18:17:31	2026-05-22 18:17:31	102	App\\Models\\CanBo
104	2026081	$2y$08$Qa9KXPF1U89IW2SlyoaClueGOvW5R39txpwpuMpqgOHFTDtNemZOm	2	t	\N	\N	2026-05-17 22:21:04	2026-05-17 22:21:04	88	App\\Models\\CanBo
105	2026082	$2y$08$O663lPyk86FI.LpsBzqncuoXHPaX3qnvsAXwyojDQLRzo/wKsysFu	2	t	\N	\N	2026-05-17 22:21:36	2026-05-17 22:21:36	89	App\\Models\\CanBo
166	2026093	$2y$08$7TrZJPS2Ammw1.3NcS.Ws.jB/CUdfN0dRiiLoWl6/X/0zDuYxntZK	2	t	\N	\N	2026-05-22 18:18:02	2026-05-22 18:18:02	103	App\\Models\\CanBo
106	2026083	$2y$08$MIURipup40wSSuMcHAA1yeshOH0Q2IWxqPYzkb5XWFIRvibXJF93C	2	t	\N	\N	2026-05-17 22:23:15	2026-05-17 22:23:15	90	App\\Models\\CanBo
150	dvcao	$2y$08$l07nSmYwm38n7nHQDlLx5uE8nOXffxIYR4iKNq4zmAXNfzLOKiwqK	3	t	2026-05-29 17:31:31	\N	2026-05-19 09:35:56	2026-05-29 17:31:31	2	App\\Models\\ChuyenVien
107	2026084	$2y$08$atENPDPfBb.tfSWubAYGcuIGAICOu5Sqv.f/WMyQoYYKCmP2Uz0XG	2	t	\N	\N	2026-05-17 22:23:37	2026-05-17 22:23:37	91	App\\Models\\CanBo
167	2026094	$2y$08$meVnCQM.YDWCeiVma9.iwuUd/4fEgI2feCjC/UkmPijyBstKFDky2	2	t	\N	\N	2026-05-22 18:18:41	2026-05-22 18:18:41	104	App\\Models\\CanBo
108	2026085	$2y$08$5HPm8Rw66yio2XOrfcp8qeGef6HwBcUjEeDaMdEedjrdQvfxO4F7a	2	t	\N	\N	2026-05-17 22:24:12	2026-05-17 22:24:12	92	App\\Models\\CanBo
466	bcthanh	$2y$08$VHbGzlT2HSMH6aKVAMCR7OS51JdxeghhHmdnVgfwTdRvGIcuNeOCy	4	t	\N	\N	2026-05-29 16:19:20	2026-06-01 15:26:43	6	App\\Models\\QuanLy
109	2026086	$2y$08$wWxfh8v5T28bILp17moOAupSHGrs/j.TJUmfSul2JF6e/cjumi4qS	2	t	\N	\N	2026-05-17 22:24:49	2026-05-17 22:24:49	93	App\\Models\\CanBo
168	2026095	$2y$08$l0khSHhaNSyJckyvWEbhK.3okplT9cwlVXL8/T5dGOol8y8LRhiE.	2	t	\N	\N	2026-05-22 18:19:20	2026-05-22 18:19:20	105	App\\Models\\CanBo
110	2026087	$2y$08$HiWF0vC5J/uHI303L/gEuuMcmiwoeWnWXT14TNDbogtg5PlYYJh.S	2	t	\N	\N	2026-05-17 22:25:26	2026-05-17 22:25:26	94	App\\Models\\CanBo
111	2026088	$2y$08$PgSfczQB0yNqQqvZFPZUZ.HhQ2uDVyGcL0yb//39YD2kajEeKJgdG	2	t	\N	\N	2026-05-17 22:25:55	2026-05-17 22:25:55	95	App\\Models\\CanBo
169	2026096	$2y$08$kl/3/x3o6ik.xKnSDn7cfO/e1/ZBHKQuZHvfBfV8aDcfoEsWO0HWy	2	t	\N	\N	2026-05-22 18:19:55	2026-05-22 18:19:55	106	App\\Models\\CanBo
188	65130007	$2y$08$6SLVDqs7sMxIJiAo14OO/./vlSM11stAOSwyh1.sQtY56JRUcsTXi	1	t	2026-05-23 17:59:41	\N	2026-05-22 18:46:54	2026-05-23 17:59:41	52	App\\Models\\SinhVien
170	2026097	$2y$08$DLgasXrX1zSoCcriW6SdJO7r8nduthDAg5ItQtwFMgUIYkzWTUVYi	2	t	\N	\N	2026-05-22 18:20:35	2026-05-22 18:20:35	107	App\\Models\\CanBo
186	65130005	$2y$08$gpPFlPSWmw0hCheQWinFCOjHWa1PnK4HJw8aNBnNdpP2gunwZldMC	1	t	2026-05-23 17:56:22	\N	2026-05-22 18:46:53	2026-05-23 17:56:22	50	App\\Models\\SinhVien
159	65130003	$2y$08$M0c9m7B.EBaoGWXigAGNEOxNjJm3L4pRLVIqVvxhaIqZe8LaWvHw6	1	t	2026-05-23 17:53:54	\N	2026-05-22 18:04:54	2026-05-23 17:53:54	47	App\\Models\\SinhVien
187	65130006	$2y$08$qjUSwuO..GgOwzCTIqZyCuT7YJtMuYOYeFmdSwhluf0ya9GGPMuK2	1	t	2026-05-23 17:58:55	\N	2026-05-22 18:46:54	2026-05-23 17:58:55	51	App\\Models\\SinhVien
171	2026098	$2y$08$umfmkKSmMqOx25O/cKBiiecr58cq6m6nHcfuKYJIfOxWlimnDBhDO	2	t	\N	\N	2026-05-22 18:21:32	2026-05-22 18:21:32	108	App\\Models\\CanBo
172	2026099	$2y$08$ur66OL.lHGBZcTchN5.dNOgXQzFWpSOfH8sunqToWkKj4O6Dvoxn2	2	t	\N	\N	2026-05-22 18:22:08	2026-05-22 18:22:08	109	App\\Models\\CanBo
152	65134542	$2y$08$CqSOvk9fKTX6qR8LuGdVguZFKGXX7FBtKPwV4vluQO1ZdWimBebWu	1	t	2026-05-25 16:42:40	\N	2026-05-21 14:30:14	2026-05-25 16:42:40	41	App\\Models\\SinhVien
462	pttthuy	$2y$08$bz4enTd8hcqC6SWAcqZHhejnzbEv5wZxust/gnseyqguzqD8JDna.	4	t	\N	\N	2026-05-25 16:58:10	2026-05-25 16:58:10	4	App\\Models\\QuanLy
163	2026090	$2y$08$nzoZEnbtrb5K5LhaPifuoO3bkycN4Y1sp9sT1.nradoM.tkWtzol6	2	t	\N	\N	2026-05-22 18:16:04	2026-05-22 18:16:04	100	App\\Models\\CanBo
164	2026091	$2y$08$t8sQROXk15bGL.IByPUPy.FnOaAstidYhXgQrQSlFdHy1zsOPCnnK	2	t	\N	\N	2026-05-22 18:16:30	2026-05-22 18:16:30	101	App\\Models\\CanBo
173	2026100	$2y$08$sLHOrsgPfDNr/2acVsckzetQEZwqjAkN77fHsiLpcnLmsn/Dk1SPS	2	t	\N	\N	2026-05-22 18:23:07	2026-05-22 18:23:07	110	App\\Models\\CanBo
465	ntthuong	$2y$08$px1EeDUJFisYs79Z1XH4Keqx7NBN/YUJimEX1L5W3U4YBlvNODHxi	3	t	\N	\N	2026-05-28 10:15:09	2026-06-01 15:26:43	4	App\\Models\\ChuyenVien
174	2026101	$2y$08$dlKJVTQzjDsx6GQAQ.YrfekUisIwlA1NAaWbIRg/pWUSKya2GVYfy	2	t	\N	\N	2026-05-22 18:23:38	2026-05-22 18:23:38	111	App\\Models\\CanBo
175	2026102	$2y$08$b0cNIQLgH840o4okVo3rV.KNMFfpQwbzDFFGgpA325GCq5SKsdHha	2	t	\N	\N	2026-05-22 18:23:56	2026-05-22 18:23:56	112	App\\Models\\CanBo
464	2025001	$2y$08$AUiHCVB/xVojtO.zZUTX9O344tz.QlZDpamDrQgdKdg68ZCIDK9RC	2	t	\N	\N	2026-05-28 10:15:09	2026-06-01 15:26:43	124	App\\Models\\CanBo
176	2026103	$2y$08$AMKVZdgdRvgn2gsahES7aecBAn8619AyW1oRkjJen.86OTtWOcvua	2	t	\N	\N	2026-05-22 18:24:57	2026-05-22 18:24:57	113	App\\Models\\CanBo
155	65131708	$2y$08$Fv3YkWWrbOo.rMOvY24W9uWg0xfYkcRWqKBOUeQq6zIOZDtbIXhva	1	t	2026-05-23 17:50:27	\N	2026-05-22 17:56:59	2026-06-01 15:26:43	43	App\\Models\\SinhVien
177	2026104	$2y$08$fubPPm0p89WtBGqKrypC/ulX.E/TVjuUpYbczhGkWW1.grm046k2G	2	t	\N	\N	2026-05-22 18:25:24	2026-05-22 18:25:24	114	App\\Models\\CanBo
178	2026105	$2y$08$aJkXJiLhcgBIp3a.rvhwfOPn/ch75R7ZKfV4o2mCLiyyZqkh35RTq	2	t	\N	\N	2026-05-22 18:26:03	2026-05-22 18:26:03	115	App\\Models\\CanBo
179	2026106	$2y$08$Pxi/8/VVunHjz.DMvieHBemVvHdstr8JtYplZ6lFJ94FeUrWZhnIW	2	t	\N	\N	2026-05-22 18:27:11	2026-05-22 18:27:11	116	App\\Models\\CanBo
180	2026107	$2y$08$3vNp3WmhOI8fMzHLwIbtOepoSxycoGGeTydt1xltv/8mrCG6A7kAC	2	t	\N	\N	2026-05-22 18:27:58	2026-05-22 18:27:58	117	App\\Models\\CanBo
181	2026108	$2y$08$tzNwEzSvo1BjV/M5Ffz32OMpbahokCuNqFkQiWlqF8bANAMpFr3Pa	2	t	\N	\N	2026-05-22 18:28:24	2026-05-22 18:28:24	118	App\\Models\\CanBo
182	2026109	$2y$08$dGM4A6ONJ2FF4tb8pdO2yexO914prcLaGSxUf45dH9c/ClEjSwLc.	2	t	\N	\N	2026-05-22 18:28:49	2026-05-22 18:28:49	119	App\\Models\\CanBo
183	2026110	$2y$08$nhjWiSAzAvkyEpec7BdwHOZWcMVL3EPaMXyXe5xw.M67acXOOAvym	2	t	\N	\N	2026-05-22 18:29:10	2026-05-22 18:29:10	120	App\\Models\\CanBo
184	2026111	$2y$08$cmXPW.l4XMfpKmYepjpkX.mrQ1uZ03Bo1i/h3TCI8R0tbgyCIzAfi	2	t	\N	\N	2026-05-22 18:30:12	2026-05-22 18:30:12	121	App\\Models\\CanBo
185	2026112	$2y$08$JHn3gz.irWdxmPUCIEqSYeKKRdis0FCAsDO7WW.zvyZtRpyxq0FE2	2	t	\N	\N	2026-05-22 18:31:18	2026-05-22 18:31:18	122	App\\Models\\CanBo
189	65130008	$2y$08$uw9aMub2sS1JtxxN2iSjwuUH7s3Z0kFQUzAc69HFwBc2mLlL.io8e	1	t	2026-05-23 18:00:24	\N	2026-05-22 18:46:54	2026-05-23 18:00:24	53	App\\Models\\SinhVien
190	65130009	$2y$08$loDddkolIASmNnTCpdQlk.Ee0nZ08ftSZMFWAJBjzTw56CDB5fUqC	1	t	2026-05-23 18:00:56	\N	2026-05-22 18:46:54	2026-05-23 18:00:56	54	App\\Models\\SinhVien
192	65130011	$2y$08$NrlprRK4cZgo6kPbKTA41uyLHeHAy2eNnLZ1uVL7fLVUMjTEPjEBy	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	56	App\\Models\\SinhVien
191	65130010	$2y$08$a.Ol1TM21yRFCExnlGWYN.fOU3AZ7IDwMwumRdkcEUkLqy5wjjozW	1	t	2026-05-23 18:01:51	\N	2026-05-22 18:46:54	2026-05-23 18:01:51	55	App\\Models\\SinhVien
193	65130012	$2y$08$a9vP3V67n613YxBjYbf9BuUYZx15ckYDxzeqGXhXP/6IvfotBc7j6	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	57	App\\Models\\SinhVien
194	65130013	$2y$08$MN3YeTi4otAxUZfV1JBekeNojNJYXh03Xen6Y4omKknYm4yVGUqJ.	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	58	App\\Models\\SinhVien
195	65130014	$2y$08$HLJ76em.zBJq.lEliqePiOES9HD6qUw0drs9KnaSBPS4pmxTrEk/y	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	59	App\\Models\\SinhVien
196	65130015	$2y$08$ydNeXNkQDswtr4hn9dxuYuElxQres.bKGz7ymXpLuk6zcgN.ar0oO	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	60	App\\Models\\SinhVien
197	65130016	$2y$08$Kh9RfZm4BnwCv/8m1.kGEeeiXi52oBlGkZjIqea8A7Vb8HkAUeX6a	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	61	App\\Models\\SinhVien
198	65130017	$2y$08$KurtBp1dLixD4Rak4klHH.Bt1tyBcE6Pp/23PdbrN42J.v86w90ie	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	62	App\\Models\\SinhVien
199	65130018	$2y$08$j2AbgyXQ806wnqb8Jh.beuYJ.nNzwpnL2SynqZ4Lrf.kVYmIxZdJ.	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	63	App\\Models\\SinhVien
200	65130019	$2y$08$Biz1gyFl/No.U631L2RQA.UMI24FghKcGPvPtutPoqDa6wWCqYmu6	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	64	App\\Models\\SinhVien
201	65130020	$2y$08$2rfVNenl23EJ91rjgL.N4Ol.Ci9J0PzufZM09h0nJBVIa0lfG8oKi	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	65	App\\Models\\SinhVien
202	65130021	$2y$08$dR1R0yzMxCkHukcVUWe6uu8bD5JJu1V2BgqE9bg315I1A.RdBVnfC	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	66	App\\Models\\SinhVien
203	65130022	$2y$08$XOT1S75KCrIZ.7vmL2bZNuj4IwvYkZnvGxO93IHYkQoZ6x48I.ney	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	67	App\\Models\\SinhVien
204	65130023	$2y$08$myDhOCksQJmRlc3YY2Y9PO6MLsQVSuemSHqlgHVjUiNwLw2eLUkBW	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	68	App\\Models\\SinhVien
205	65130024	$2y$08$arxwGmOeZSSIH1ZrDZiNGeHR5T0cJeF.mm.vePIPDDJhFW0c08S8i	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	69	App\\Models\\SinhVien
206	65130025	$2y$08$bvwmSAQjOtD8U4DMaIVqNuZC/k53oGxdyC.dCXVAbvHIXwDC2XdNy	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	70	App\\Models\\SinhVien
207	65130026	$2y$08$g.V0FYeKwWJrL4II/xu7uuX7OLzNjFZgLHCt6.pNERtuNRsyFDioy	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	71	App\\Models\\SinhVien
208	65130027	$2y$08$Q2wN4pZhqVQAHQUmDOpfJu2.4c3lOc4u6bCUHJPSYCDjyfTgO..e6	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	72	App\\Models\\SinhVien
209	65130028	$2y$08$XV0LjmOCOm3OPZQOyKzab.RxudimHEx4fqU2AzxBo2TTYiWa2EN1q	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	73	App\\Models\\SinhVien
210	65130029	$2y$08$BmGK4qxfT9E8r1ZzTEBz/.4ndPMvcCFIuz1cRYb4C.KNDD3YB0SQu	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	74	App\\Models\\SinhVien
211	65130030	$2y$08$l1yig3gQz7.oHGUTTUp5L.hv9pN4FjEfmDWU1Gnzkc7k3OEmrke9y	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	75	App\\Models\\SinhVien
212	65130031	$2y$08$TNak4wnyA1DqHFBWHxVnRurBcHaUx2r/O4Z558PLK/UZRvKC/ir62	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	76	App\\Models\\SinhVien
213	65130032	$2y$08$qAziJlZSf9Y2ExnO39XF6.z.g1Almvpi4AE4AG9YSVyHIcofn.74W	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	77	App\\Models\\SinhVien
214	65130033	$2y$08$XfDZklQ46Al8/S56k41p9.R7BJizoeoF8dg6H7o8FNcVFWGBSCKYq	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	78	App\\Models\\SinhVien
215	65130034	$2y$08$r8.aSq8ZmuKIWyjw0sqchuCsATirSQ.EoOokrhOnm9s/RfmblRbma	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	79	App\\Models\\SinhVien
216	65130035	$2y$08$OJ0U0EfF5X/F3Ms1o3axW.td5B5FAZLQtFEoKIK6.WPGH/J6FIxU6	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	80	App\\Models\\SinhVien
217	65130036	$2y$08$hR1e995yGwwQtXUfU2vE.e5BuNc8cAzNTHY1Le0kZgkFrBSFpf27K	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	81	App\\Models\\SinhVien
218	65130037	$2y$08$jQqTFGfkWTjmGI3ZQ380V.Ck7/VBsio/75ypxLm.nS.XF.qJ09VDa	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	82	App\\Models\\SinhVien
219	65130038	$2y$08$5YK6Q1oGIwN19ISmrPNeI.L/0MZDZksbjdjl6u9bw0k/JDv.nCfGm	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	83	App\\Models\\SinhVien
220	65130039	$2y$08$koBMYoC5sQ7W.HazRD2j/ePdOhIgGiHFs/ikkrfHH/px2DcjGxLTe	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	84	App\\Models\\SinhVien
221	65130040	$2y$08$c8pD9f.mQ39T3rdQWsoWYeyGESU6gsCqVnmp79r.Ko5TZ5lZbo7qK	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	85	App\\Models\\SinhVien
222	65130041	$2y$08$C7i43xkIm95iZKVX4N8Z2utAKustIAmXgE6QCJxS5mGiRLmOmc8Wu	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	86	App\\Models\\SinhVien
223	65130042	$2y$08$DCviWXUZBuLR4e.dGxILuuaEaIsQHXQPMVDt1oKltCXc/.RdY24C6	1	t	\N	\N	2026-05-22 18:46:54	2026-05-22 18:46:54	87	App\\Models\\SinhVien
224	65130043	$2y$08$z3/R2r82mDABUnoiCK9W8.jcEuZ9D2B06dPcD/sOq9XzL4bxMlMxq	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	88	App\\Models\\SinhVien
225	65130044	$2y$08$VPlyXOzdvcu9GSQQ592NBOl5vSVbs5dxj.RDegUmrNlOikizuDrqG	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	89	App\\Models\\SinhVien
226	65130045	$2y$08$1cgJ.oonR8WtoXPcWpCIEeWXMT2MsKB4uYIJaxY9MheN7HCwZ/JeO	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	90	App\\Models\\SinhVien
227	65130046	$2y$08$83eqtgcoa7dx1uePJGeY8.RQglgxR4i7uYuYLmwW0I/UUEpbrhpfW	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	91	App\\Models\\SinhVien
228	65130047	$2y$08$5oKa6w5UjyktCnV5UVmS3uUr.l06UP6KTyBmOSEe51ovTYg9WWM4m	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	92	App\\Models\\SinhVien
229	65130048	$2y$08$gVtro0UTS/1gqdv7lwWa3ej8P6V8Tqm8ePAGrhza3Yin5sVyY/Sue	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	93	App\\Models\\SinhVien
230	65130049	$2y$08$q/ZBs/QM9aiwuyj9Hhrh1edvinRohs4S813qXk2r8ejPp209Xc5ua	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	94	App\\Models\\SinhVien
231	65130050	$2y$08$FRb1GwsALMvPr7DPEChgmeY/T97Mi72KUxrXr.KI7MsK5d1mgO1J6	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	95	App\\Models\\SinhVien
232	65130051	$2y$08$8ahhgvZr5NRKX./gVohKb.Aza.s0qOjfgS.BG.GzgUXa6fFq3FB5W	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	96	App\\Models\\SinhVien
233	65130052	$2y$08$myKQboup3bB4IGC6KlcU3uRwHuY6kIMuvismN/AHlLfPDY2LpKH4a	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	97	App\\Models\\SinhVien
234	65130053	$2y$08$w8ED1m6wYgX2tSVq34FLm.1KEhAdxjWsEz6Z/J6iE6lUNOukRhRd.	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	98	App\\Models\\SinhVien
235	65130054	$2y$08$9.rvn4tyPoHIk5OxsiBl6e4gSMLQLgcpkoBlEiQFfcxX6ODwMUFta	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	99	App\\Models\\SinhVien
236	65130055	$2y$08$F8mGCXawrCfQncxCzu.Aze8H2Mw5b5TNrlx4PCrJxOwK3D7QQwsqe	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	100	App\\Models\\SinhVien
237	65130056	$2y$08$Llx4iOs7470sTLBaUns1jOlJbYd0kjZdVE9Nuris2ft/83dSOrIoq	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	101	App\\Models\\SinhVien
238	65130057	$2y$08$B7vBtZQli5YsqH3VzQ6FP.evb.JaaCinTFlQp038jTMEpB5w8me1y	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	102	App\\Models\\SinhVien
253	65130072	$2y$08$yMYfkYy45LtKNeWxZaJbnOECBKdqXzJVDtykaNjbhJglfzYaHnSky	1	t	2026-05-22 18:54:19	\N	2026-05-22 18:46:55	2026-05-22 18:54:19	117	App\\Models\\SinhVien
239	65130058	$2y$08$Qx0/ZTT2ajkWq2xuwd2hd.Jlx96QJIk4fEYE.ELsXU6aJEp0tZFe2	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	103	App\\Models\\SinhVien
240	65130059	$2y$08$AJ/LEjwMIOCLDNDJHhuItewTT/KF/ZAG8zhvvnEfE1fG4UiicXtIy	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	104	App\\Models\\SinhVien
241	65130060	$2y$08$CAO9SSmiQU9nKppJMrdk2ugyrs.BkaPzPdo7yyBAfw.DbIFUJe.uy	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	105	App\\Models\\SinhVien
242	65130061	$2y$08$QWC1juYdxGx6Gge7ft7RqegIGFFMglyExZe/Bv1NOgC7/NklQHd4y	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	106	App\\Models\\SinhVien
243	65130062	$2y$08$/ufOL2uMZl3CPOVGA3aeYeGLFzQD1FLeiiUwGR/6sv1oIA1tzfs12	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	107	App\\Models\\SinhVien
244	65130063	$2y$08$6S9ZjK6TzdPD9xNe7U.Em.af38fUG6H98zjXXd4YpGP8P6a8nMifu	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	108	App\\Models\\SinhVien
245	65130064	$2y$08$aPtZ5eeleCaqIBexIpTM0e6nh6qZ5RmfStqIaO02eGgLOE2gJAFF6	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	109	App\\Models\\SinhVien
246	65130065	$2y$08$ioXIlfFA0ZjR.v.rKr4QouhrHKMjQzfs7fHiS5B5h6K8Af/sFDTUi	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	110	App\\Models\\SinhVien
247	65130066	$2y$08$hB0D6yP2c0kw9ergt2uYA.nqxvmGTeBqnUWXzn2XI/T97sgajYofi	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	111	App\\Models\\SinhVien
248	65130067	$2y$08$g.APSMTUjO1GNHLglFcY1OyUkRRKUeNtS8HawHgmpiBzWkFmUYAqS	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	112	App\\Models\\SinhVien
249	65130068	$2y$08$bjq8k1Jha4/tqOOtXDO52e4qVY8iiCQthGlP39skLagwhWss0dvU2	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	113	App\\Models\\SinhVien
250	65130069	$2y$08$SnUZirLQkeG2wN1HKGevz.N/vCXJ.4dzQCkc3IjSgGJTu9z3MvM5e	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	114	App\\Models\\SinhVien
251	65130070	$2y$08$k3jcfHSatcYmOkx4GMkuieUY3xsEU.J5YCPtiKIpw4iZn0TerpKWe	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	115	App\\Models\\SinhVien
252	65130071	$2y$08$uFvt6TFFDhutcH6nvsgf2eriF4m.LfRFdZfS1VJWuRC5fKFJRPbJ6	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	116	App\\Models\\SinhVien
254	65130073	$2y$08$PFE3.Ew6Ihst2vKHX/J9UuYZeY8gQFosw7SRPNR5XQOuclnHzPTpG	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	118	App\\Models\\SinhVien
255	65130074	$2y$08$CY2LVqfFhxd9AlQQyy7TlOJrrrp0/eg38S/ttsiN5IUK4vQpoqOWi	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	119	App\\Models\\SinhVien
256	65130075	$2y$08$lKghlAcJr6ZJWtmCkJOVVuuBhiaGy98.BZ4QXp4CgOOuiP.z.7Xwm	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	120	App\\Models\\SinhVien
257	65130076	$2y$08$Pgf23EwbZNUcAeIf9nTKD.YWwRQeLGMhfW1gSnB/iqZqcywrKAba2	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	121	App\\Models\\SinhVien
258	65130077	$2y$08$bmSD0Jny7NvpwF87Ox5Wfu6ZgmjBBsLvkx0OLsBY5rL.GNx9dzmkW	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	122	App\\Models\\SinhVien
259	65130078	$2y$08$JAG2BYdJqjNenN2tDNybFegIMYAiYciPbJN5ptxkyP2vjYGaRU.qy	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	123	App\\Models\\SinhVien
260	65130079	$2y$08$igme1FRdhj3WWbwa2ZaPDOIhVjjRHjGR2UkrxW1zvsIvzcI5./fmq	1	t	\N	\N	2026-05-22 18:46:55	2026-05-22 18:46:55	124	App\\Models\\SinhVien
261	65130080	$2y$08$LY2L/QJMsTh2I3GPvqMFouW7xAMaO2eutyxzvOM4pE0WvFLUY.vl2	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	125	App\\Models\\SinhVien
262	65130081	$2y$08$LlMmS5K9.i6kKMT.rPted.Wvo4b2p.2Hrk7aOV.R3BVoPgwtB/5Gm	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	126	App\\Models\\SinhVien
263	65130082	$2y$08$MvjpTtogDUZihOYlfxdGm.KLfJJYs9FJ1.05O1tj4zjs/slGOvDjq	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	127	App\\Models\\SinhVien
264	65130083	$2y$08$yHsbhE8dFkVZUxKQDwie7uZdvSVzC4Ef.H9u5UAV2l88dSYv0bjBS	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	128	App\\Models\\SinhVien
265	65130084	$2y$08$6gZgqS52.pFFFWbLqtFP1eunF4kK6pR.v7sWUxoVIrV3YZq71Tiuy	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	129	App\\Models\\SinhVien
266	65130085	$2y$08$HcgP1XgSuRWMam7r8K9u/OK6itjvZBTH4Fh8oGtQzCwDOx3TIjvWG	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	130	App\\Models\\SinhVien
267	65130086	$2y$08$HhhIJvX/ppGXfJiuP6P4EuJeZUWBlTQckmZeBou4oB8IlOnK9cuES	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	131	App\\Models\\SinhVien
268	65130087	$2y$08$tbLncwiZsqLmYDfCNg2ZJulDM5wbjjDOM..AAYJ5P89ZU8sMG./vS	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	132	App\\Models\\SinhVien
269	65130088	$2y$08$q.IpKDquUNjg.fMTdSh.2.a/C3V9D2scGrnrXco/fRU6Tx0ctY/IS	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	133	App\\Models\\SinhVien
270	65130089	$2y$08$L3tmG20WUsSbCSuDKd7cDuUs0aV9d92WWVR3lBxkzjv7CmIPSN95K	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	134	App\\Models\\SinhVien
271	65130090	$2y$08$VoX4wSrdPiWB7hhbncSt8u4eiP.7RR3dIft53jEcLdFYWTX5O7YyG	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	135	App\\Models\\SinhVien
272	65130091	$2y$08$r/OHpBj1tsP3oVk2CWyTxun6DoGAEe6AWp2T2tQuBrUuQ8L52EvSW	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	136	App\\Models\\SinhVien
273	65130092	$2y$08$IRvLHndEXIQ46xA.916vYeuR4HBU77eKYn0.M1xp2lN/tVDF5UPf6	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	137	App\\Models\\SinhVien
274	65130093	$2y$08$a3XhyqMG8OFcc.1Xkgk6gOUWhUEII0ojL.ldm2wzYtcAVgPjtM8Qq	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	138	App\\Models\\SinhVien
275	65130094	$2y$08$UgyTQvhtnKC3kApClx74KuXXVdKBI9V8pTfvKBgIkn4.zgDr9KCW.	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	139	App\\Models\\SinhVien
276	65130095	$2y$08$tmrR37n/pVYfiKxBYROu3u8/lJMPjRvGX6U7.Tk522QkQamUMoi.6	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	140	App\\Models\\SinhVien
277	65130096	$2y$08$x8QZw8FQmhZyUXOpcSXlne0QYnRrnBpD92F.UO7zUEWNc/hMSyTSC	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	141	App\\Models\\SinhVien
278	65130097	$2y$08$Yt6O1Qnq7QLkMZSpHNO9ruwlbx2phDSJbn4B6Bkjy9Kmq9QUXkRM6	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	142	App\\Models\\SinhVien
279	65130098	$2y$08$hxy2uw.uXdoVvWH.jeunPOk2u8oONYcNwnaSLMG27lTOsnhA//Fka	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	143	App\\Models\\SinhVien
280	65130099	$2y$08$mUoXr1PKieua5ES3K3DipOVxQvgVoR1V5Tc576bReN.nUGC8sZUDy	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	144	App\\Models\\SinhVien
281	65130100	$2y$08$tBCDfm9TJI.Mz4BTjMTgZum.X4Rip9pmNzYs77FZD5WFm512t56LK	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	145	App\\Models\\SinhVien
282	65130101	$2y$08$9pLzrB/oLw5JSzEM/DTcr.yA.95ozfm4Zr/g4qY0ADgggbJLPqUmC	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	146	App\\Models\\SinhVien
283	65130102	$2y$08$lba1H3h0hFg4eDj78U093uZf/kH3.kqj0eUBpvXiNf8gr5T6tXUva	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	147	App\\Models\\SinhVien
284	65130103	$2y$08$ptlhzGXHjnFz/URx9MMxq.awhZwWNH.9fe50VgUgnKODAfOtfX9Zu	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	148	App\\Models\\SinhVien
285	65130104	$2y$08$Sne1Nk1RIIb4IXMocJk6Zeiz6DpGTynxSvUBeDjWYUP8ycuFEVCrO	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	149	App\\Models\\SinhVien
286	65130105	$2y$08$kzeadHuuDkPGUSFoHjWbW.NDnz19mwdFybMHtFRk2zDJKYRNEfbO2	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	150	App\\Models\\SinhVien
287	65130106	$2y$08$aZMplDIY4.NSQMioBmx98OMYlEnohQRrBWZNu4GeN8HqhtzsH7eHy	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	151	App\\Models\\SinhVien
288	65130107	$2y$08$nuXpxURnLiqoxjkXGUJ.2uWOph/GxlaS5cx7RofEKsC5agEL/THF.	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	152	App\\Models\\SinhVien
289	65130108	$2y$08$qyH3XPFgs0kkbsvUHk4Ss.ynkgPW3A/Td6KNcEcucYhyIEAY8TXnC	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	153	App\\Models\\SinhVien
290	65130109	$2y$08$HgGdPt4rOuAS2S5lTowPg.59NaDe/63LfA7FwVjIUDJpDEyxSk6XC	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	154	App\\Models\\SinhVien
291	65130110	$2y$08$q84iZFLXkDUImytGv/lnv.UrAWUgMam6aOLN3eHswayB.nMOztSzq	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	155	App\\Models\\SinhVien
292	65130111	$2y$08$.1.R7DmynIjbhyurF7G7Ouf4HLLe.T96qRS6RktFd1Lykn06qsiR2	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	156	App\\Models\\SinhVien
293	65130112	$2y$08$3g2HpOxxOjZanHpt0R6q9eRrJENL1t1k3RKsL9SwDHr6q5A84k1dO	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	157	App\\Models\\SinhVien
294	65130113	$2y$08$ed3Y20gekN2X0qx3itNeq.YT/dx8L2qeIu4gcz8CuKLmMC2/Hb.Ay	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	158	App\\Models\\SinhVien
295	65130114	$2y$08$KTjKBz1lqNk8QpQ7Dz.TYeq51tZcOvBcIuvQMLpdvSxR7LPURi0PO	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	159	App\\Models\\SinhVien
296	65130115	$2y$08$hnolRLLYPlLO9OEfyatMY.yGnpxRNPhLCigA8QSN0vheBMWPUK/Ym	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	160	App\\Models\\SinhVien
297	65130116	$2y$08$Irw3xSeaUxqZaeWucR8Rg.0mcVsTtka5My2MfJNIuEZ6QgO5DeVJW	1	t	\N	\N	2026-05-22 18:46:56	2026-05-22 18:46:56	161	App\\Models\\SinhVien
298	65130117	$2y$08$gATJ/lWknnQa595eTJNr8e7Gfkm2j2uCk8aGiaiBjWhbA3OZfExMC	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	162	App\\Models\\SinhVien
299	65130118	$2y$08$wnkw6eJ8gZhSSbxWVCk0zukBOG4iAp5cnK3V4I1eHKqXRpyVY0DjK	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	163	App\\Models\\SinhVien
300	65130119	$2y$08$WStYXffJ9t/mdwO4ZNeWeufd/9tKaAWuvC9W1Ux.uyifOKyuQEZA6	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	164	App\\Models\\SinhVien
301	65130120	$2y$08$8fuhF9LCFvPPVTSSOg4SqeVXk6XEVrg3pj/kts1BcP1QX5GkydBuC	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	165	App\\Models\\SinhVien
302	65130121	$2y$08$06GHDTZehxe1nePLt1bGSuRKaUaz2Sh2noKH0SWdkN3TZse3Ik4ii	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	166	App\\Models\\SinhVien
303	65130122	$2y$08$6jcUfaATiLrAT2vKqxom1uKYgZZbKSY731fcD.YwjHRKfaPhVjJPi	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	167	App\\Models\\SinhVien
304	65130123	$2y$08$QtvAWEILe3tnlAs8yFusb.s6STLdv33wMDheyBk9w3EQ3ytpK32c.	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	168	App\\Models\\SinhVien
305	65130124	$2y$08$zJ7xJt9d9mh/TaK8Y1kMWee26ctnBBJUW43Lz49NJf0gGjAY1kxc6	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	169	App\\Models\\SinhVien
306	65130125	$2y$08$YU1fpZA.FlOci23goBHJgOx.NyWTUNGRZdZcjXcZOJPVXDYV/PojG	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	170	App\\Models\\SinhVien
307	65130126	$2y$08$wsli0sFxtjJXXIKs99md4OQUUNCd9s.MHPYxX2DW.VeoYXHQYaUVC	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	171	App\\Models\\SinhVien
308	65130127	$2y$08$Rk2QgLsOqIzS17wx3/YYieqfhGqcg.w6h7LPw6V40XF3HMrXaILXS	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	172	App\\Models\\SinhVien
309	65130128	$2y$08$eDaqzJsfoZ.dwJ3/sNLXo.R4inXuBSmWUenOk8D0OVF49ZP54hDE.	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	173	App\\Models\\SinhVien
310	65130129	$2y$08$UJOGPDhAofjKiKXxMJH7suNEIck.Za.R11z5/QZr4cAMj7MjD4w2u	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	174	App\\Models\\SinhVien
311	65130130	$2y$08$quI/e/WwYMM0kxs42EX5pOQX7mvI.E63fiFVbYbj9dkr3n4E9pk7.	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	175	App\\Models\\SinhVien
312	65130131	$2y$08$nJWJYyrfI7g.GlqRGQ6Tx.3OkNG4hHUkkd6B.OsgwpRVwlXgQV5tS	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	176	App\\Models\\SinhVien
325	65130144	$2y$08$aEXOKJHJe22La7WOosv/veYrhGCC9KM1DmhEH9WNUOgk8p9QyEU16	1	t	\N	\N	2026-05-22 18:46:57	2026-05-23 11:27:52	189	App\\Models\\SinhVien
313	65130132	$2y$08$q3t/0x3qTbC14kNOLV2fQORuDC6oQEJWEDS/IbHFbdMGYYCrYzyQ.	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	177	App\\Models\\SinhVien
314	65130133	$2y$08$3nQIdY8fdNKRssDpf187BewfSccKrpncECPKZmJU3f1Lm1q/DyC2e	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	178	App\\Models\\SinhVien
315	65130134	$2y$08$9RnQB1hqcToN1m1eH0oXmeJtcd6rpeyKU3.Y0Rs22NdEN2HWrrm3e	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	179	App\\Models\\SinhVien
316	65130135	$2y$08$nLH1XAFYz3xSPZUHEr2Yg.6rVbjJKKGghRmW0h.r4DBLAQW2DsSUq	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	180	App\\Models\\SinhVien
317	65130136	$2y$08$DPnLU47QIj.uSt5jpr93Pu0vNVU/LKnf2z1I3Ulhm2HVGpB/Xe11i	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	181	App\\Models\\SinhVien
318	65130137	$2y$08$IbVkCFtLYyXEktN23LEszOvFSG4DookwITjtnL6rLMhHogtxyH8Sa	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	182	App\\Models\\SinhVien
319	65130138	$2y$08$XFag63MKM6nQxed9DxHzQ.21RwLgYjIyeMmA.k96ZyZ.rLirRUXiy	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	183	App\\Models\\SinhVien
320	65130139	$2y$08$PD2J8CZcRfYe/Ep017Ge4.duxygWYGYT7OeDYTQw1G8.WEl/pmsaa	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	184	App\\Models\\SinhVien
321	65130140	$2y$08$IxaC.WzQ1/ftXhqZ1QwQ6.bBwtxIBHGqow3yfrW1aPz9Rqljv5zea	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	185	App\\Models\\SinhVien
322	65130141	$2y$08$NGOaA3xUotOiG9ZMF8xb4eoy1eclyaA2fsbS8klMpNFpMQDWWaNIW	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	186	App\\Models\\SinhVien
323	65130142	$2y$08$oT9RXtGq8d2sl2JaVoUj1uMG6wZraDs1204NTdHwi0LgdUTlBSWou	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	187	App\\Models\\SinhVien
324	65130143	$2y$08$yH8JF4raqwGLMJ..a0xcBuL/Nt72eQNi69nfEwSrzldd1WhqOkll2	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	188	App\\Models\\SinhVien
326	65130145	$2y$08$8jpqasH7WkikuZIoYnPkkOsShn1gL5CPojnC4wYGDoNFXywwWXonK	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	190	App\\Models\\SinhVien
327	65130146	$2y$08$g0CuJUm9EPLF8.Cp10z4g.WymzjlXKOKaWERzsuevTR1dssNQ0OMK	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	191	App\\Models\\SinhVien
328	65130147	$2y$08$ZzFe6.JCQ3LRciFX7KbP1Oa52bM907liPY0SCvFSr8Ib1mzLQEAt2	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	192	App\\Models\\SinhVien
329	65130148	$2y$08$7svdEVIbmheO.Y1AIZnToehzdBI/YThomQKzTc6aPw9j.t8E4Y0Vy	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	193	App\\Models\\SinhVien
330	65130149	$2y$08$Z.inHCNiKm9Dlg22AXLiNeCQ72/72H4NNGBaBbFggUKzg.F9Jzl6m	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	194	App\\Models\\SinhVien
331	65130150	$2y$08$rR4LiL9YZMknJmwY2dziZeog3NjJO04UhzGI5V9jMFSgmdn.QcUlW	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	195	App\\Models\\SinhVien
332	65130151	$2y$08$kp/jr6JNi0S9EJS4fvzYLe9qPANuMtQviysHXeRHKDy9kzbrOopLO	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	196	App\\Models\\SinhVien
333	65130152	$2y$08$kzOTKV3bb6UWx4Cmx4f/GuPewARDyuHwA/pHNZdMwijXbpDpwLB0K	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	197	App\\Models\\SinhVien
334	65130153	$2y$08$Xs2dBSenFi8uXk9cVIO79Ornx3GneGDN5tW7g7x/FazVUzCis5WVy	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	198	App\\Models\\SinhVien
335	65130154	$2y$08$kf4YWKWEclil7kZ8S93CVemvNOspKXCe/Eh.9qwIIo.umbrEglyai	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	199	App\\Models\\SinhVien
336	65130155	$2y$08$meP/4L293l2XRpZhlVfXK.lbsTwws6fN.BzsB6oEv1aMSTjcaURzi	1	t	\N	\N	2026-05-22 18:46:57	2026-05-22 18:46:57	200	App\\Models\\SinhVien
337	65130156	$2y$08$hsNpNdU5LEOurWx1xMEwu.EK8KTW.xCk35lFTD8m/aXK3TZ6Ful7S	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	201	App\\Models\\SinhVien
338	65130157	$2y$08$dE6D1GtnNIheEFEdZtueq.NtpLt019/WZvY1SG44gK.OMvnIghi36	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	202	App\\Models\\SinhVien
339	65130158	$2y$08$jRLvRE.Vat7W0ufCUG3arOGPwqkLB2ao16nd26PIGgvFxmJOnmSpW	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	203	App\\Models\\SinhVien
340	65130159	$2y$08$R3fJu39lDYASXv9liB5COunkC9v4MtbTTEymaObdv.f4HWlXAEYiu	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	204	App\\Models\\SinhVien
341	65130160	$2y$08$Gi4Ar.lDTERuByYwlW0ySesepgUGhWjQbXF3s.R6HZHG9Ligt1ISu	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	205	App\\Models\\SinhVien
342	65130161	$2y$08$OYhF5PnbhZ4fpbcuCrXL/uU28MEaVa4BXc6IRrWVkLsBK7dmkwU2u	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	206	App\\Models\\SinhVien
343	65130162	$2y$08$g6od7DCOSuLOLdgd0c6PHeYWAsimPBL1BBDp./pql8YEX6z4YeJ8u	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	207	App\\Models\\SinhVien
344	65130163	$2y$08$XEo5ESSK8HjMhcXuxNn2JObD/HD0.RlVjKzAC17pT7PAkFc2xO2CO	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	208	App\\Models\\SinhVien
345	65130164	$2y$08$kjg61bhKTNHKW0emY6yMxuXbtuW68AUYupGObbBjxxsOKowWLq8uq	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	209	App\\Models\\SinhVien
346	65130165	$2y$08$PjlfaZLvMFuxRApl2sf6FOT0CNq1jKb4d9mkusmNbrSMV6JWlbeSC	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	210	App\\Models\\SinhVien
347	65130166	$2y$08$.ndXaiQXoeC65z70K33m6uq3kdZe0PooZx3IMvSaC8.4F73ij/jYW	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	211	App\\Models\\SinhVien
348	65130167	$2y$08$pudE9WBEGDiLNAG3gr/cu.shfVGYH.PzOmahRQTTLQ0KNJ4aYeVDi	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	212	App\\Models\\SinhVien
349	65130168	$2y$08$H8rhnEDs5jwldzDNCNVsd.O.Fob./acjzdgHLxfm6lAcVMMRbiuW2	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	213	App\\Models\\SinhVien
350	65130169	$2y$08$.hGxw1g3cULQxnu39qYtF.C043rjUmKeJuhUEp56P2Qo3XuyOaMMq	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	214	App\\Models\\SinhVien
351	65130170	$2y$08$OT7oVRhDvkJ.cZVBeYPYGeh2ZkLKALx9.gU0f91ChvOltFTHigTpW	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	215	App\\Models\\SinhVien
352	65130171	$2y$08$PTDQa2Q84vd/81t0Bpd8yeoMcXXAbZ/Qb80PsL97RqqejhOJpeSja	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	216	App\\Models\\SinhVien
353	65130172	$2y$08$HO0KxChsxNKsAev/w3YnSuZgAgqTKWNdzqp/NSS5kbR70U0Y8UmFa	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	217	App\\Models\\SinhVien
354	65130173	$2y$08$dj0B/.0.A77rVCDAhvwbxevdegj7B2kM1hbOh29imDla5JwBaKA6y	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	218	App\\Models\\SinhVien
355	65130174	$2y$08$39z9x4uxyvr/brhtaMh2Cu04Aid7tvzly.gcg10KiuYkNUxaP8vIK	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	219	App\\Models\\SinhVien
356	65130175	$2y$08$7dHrv0LAl50UGf9XNEHYF.RWlQBp0IgYYEXT3bMmoxKIMwyKgFhx2	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	220	App\\Models\\SinhVien
357	65130176	$2y$08$0ghMRv2j52yvzKnrP9imj.bw6dlkirsaPUSG/6CoJBtrxcs/fozna	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	221	App\\Models\\SinhVien
358	65130177	$2y$08$VZ7b6uboBAW5Wkt8sXLIKuIna/wdXTwCg2PPZf68vyux3gjZjFHZC	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	222	App\\Models\\SinhVien
359	65130178	$2y$08$CgwyqySl7y37B8xba61sOOkulfbUdHMyRynC5oErZBztARKVA2S26	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	223	App\\Models\\SinhVien
360	65130179	$2y$08$UEBuCvHquWIfth7RQdzlmu7/91ykBKUkFiDXy6sGgu/zCDwGq7ojO	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	224	App\\Models\\SinhVien
361	65130180	$2y$08$puVG/mPW.ryfod8a80JZiue.3dtO5XSQCP4X/ZPKKavNLZ1fT39Xu	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	225	App\\Models\\SinhVien
362	65130181	$2y$08$B4pqIlceY2mm87Xv5zDTQOfz/f2qwzk3txCm9N.7Db75iTjGyXnke	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	226	App\\Models\\SinhVien
363	65130182	$2y$08$7.Cns3biir95GwR9NajaDe90bR28Iu6cAReNouEcFTf19taWaGHm.	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	227	App\\Models\\SinhVien
364	65130183	$2y$08$5OSJvdplRmIloVpmNElOSutNN/dohYKUSK23GQo7Pxg.Q0JNTQIIm	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	228	App\\Models\\SinhVien
365	65130184	$2y$08$pPSN5ePU/zF.VC/JA56zGu9D6AhydYRi/zU.6Ok2uDcPSZbxhtjUG	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	229	App\\Models\\SinhVien
366	65130185	$2y$08$GQv1OEJC43Bb6Jw5FezxiuBwPmXzBXKLAGs6MkNFml52zJIMSJH/a	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	230	App\\Models\\SinhVien
367	65130186	$2y$08$JrNsTSHIoj7tDkLltR.tYuUB7H4BK/wSD7JhK18OkZ7.B3Upbqvle	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	231	App\\Models\\SinhVien
368	65130187	$2y$08$fRRkYjydRo2WersRVFxREO8ZwkW3E3LmHEzQ2/Q1Ocakv3bsWQHHe	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	232	App\\Models\\SinhVien
369	65130188	$2y$08$kR/6nqbDT5NbUsPUCUmceOHpmQWwWjQkyzpGsLlqYtFbTIS5e4WRG	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	233	App\\Models\\SinhVien
370	65130189	$2y$08$/JHl.i74bMZrQAq4MqQlzeBgee2YbkWTbhJhKdz6.1jndGk6BAjra	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	234	App\\Models\\SinhVien
371	65130190	$2y$08$4ip6fVwHZMuxscsnFUsb9uBIa6iW6kWW/h3kkhqbNt1LqF/SBJcCy	1	t	\N	\N	2026-05-22 18:46:58	2026-05-22 18:46:58	235	App\\Models\\SinhVien
372	65130191	$2y$08$pMe/kuHNXnKSTO0SumQpoeDO3LI8dCC/pwH3/AaaZpTZ2zPBfPAX2	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	236	App\\Models\\SinhVien
373	65130192	$2y$08$tRMzPziK3PEsukO.NhhBnOY1lZCUmoy.lPb572mGqyYwUOMIWL/Pe	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	237	App\\Models\\SinhVien
374	65130193	$2y$08$voVpByXYq2P6lLTRcmf6/up5iJ/ea9gXutK2jj5IfHlURKBh8EWzu	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	238	App\\Models\\SinhVien
375	65130194	$2y$08$pbVrb/3Gr8lDVAxisruwrua7O5DtVeq5KvwxLZlOSdoQCdw.ZstRS	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	239	App\\Models\\SinhVien
376	65130195	$2y$08$y1YadHxdGtbJLYjbuHn/OexlY/pkfUPIZmZbAzD8g62j93sVqlY/y	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	240	App\\Models\\SinhVien
377	65130196	$2y$08$nQ0bMuGhhmlyVntaHYSkP.kOdfsg3ySN9dQkwz/Y/KGBVr34g6QD6	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	241	App\\Models\\SinhVien
378	65130197	$2y$08$VQPV74ksaWzRprlCD..j6OdqL8LyPvMrOlEP.P4mB5HFZ3SqXNudm	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	242	App\\Models\\SinhVien
379	65130198	$2y$08$2OVkuSeRg83y0gFNEnGE6OGIvt23E7tLlMaUIdl8KuD8xzlM1FOxW	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	243	App\\Models\\SinhVien
380	65130199	$2y$08$GuOLQE9Nx0Zm680m0tySQOiz3pVWprDIdeBWVN6vcgd/KM/Q4YZtW	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	244	App\\Models\\SinhVien
381	65130200	$2y$08$XXzfhRDff9A3l6hEKERE1Oq2LnTavREfE.RnW0YG.foTa111ospLW	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	245	App\\Models\\SinhVien
382	65130201	$2y$08$8eR9oIrXNhcL.K//LX8h4OuCl81WPMsFsserf0ZVqzPROGlA.rOX6	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	246	App\\Models\\SinhVien
383	65130202	$2y$08$nWe.xB8n6YceomRfHdRmZOp0Wi838n4lm59hD0OpFVUM.bWW83.vK	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	247	App\\Models\\SinhVien
384	65130203	$2y$08$BgrTOhKSc7PRPZWSAmHOQemX.Lq.p6fMoq7vBqFKGN5Ls6.jTKKOS	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	248	App\\Models\\SinhVien
385	65130204	$2y$08$Q.v65Xk89Jzb4WDGq5X5J.yAVU71tQNGiv9C5XwoV43N5lbK/yX46	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	249	App\\Models\\SinhVien
386	65130205	$2y$08$i/Y5JoaEoYu4rvyYg6Uh7uBzZkJr4J8PVyEcfyIPntC1zg3pNLJmK	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	250	App\\Models\\SinhVien
387	65130206	$2y$08$HKjQoiQksyQdlpDCmaVDCOt5alqpNOPSKoGQ0Uc.mnIg2/fk5jGO2	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	251	App\\Models\\SinhVien
388	65130207	$2y$08$FEZJGsVi7vEBZtP6XeoR8OiyMInora45Pz3XyzSITCSFRn3cvToOy	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	252	App\\Models\\SinhVien
389	65130208	$2y$08$bhMo9P7iGFpuCFtZ4hJMa.iVRe9uNaJiU3p4uzHM6onj7wZxwUxcK	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	253	App\\Models\\SinhVien
390	65130209	$2y$08$n56SZzOglsHxJSHuE/xRoOvm4hBdE.W4mlOvjc7ii03/cgl3hAzme	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	254	App\\Models\\SinhVien
391	65130210	$2y$08$kl4YFROcdbXH.iu08xEoAu6pzm9VcOUdRJboEJqIlsRHLeMtR6IEu	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	255	App\\Models\\SinhVien
392	65130211	$2y$08$TO0sqVIYs73XmXbItR7uQu5T.ENA.Px5GhtQAC2vxq9GyH1xGTRwe	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	256	App\\Models\\SinhVien
393	65130212	$2y$08$5U0oQcfjBwLa0qZddaK3N.yH2l0c5aGPGRkJtOAq9KkaUcrZbQibC	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	257	App\\Models\\SinhVien
394	65130213	$2y$08$LlGDusuPF5TZjverAm8C9e9U4/8U/i7s3OWO39aMA4GDw.V9GXlGG	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	258	App\\Models\\SinhVien
395	65130214	$2y$08$1NF8vyfa0Job7HPHb0ieueYY.TDLZxLYC0ShEsYUFUTnk10q3SVsi	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	259	App\\Models\\SinhVien
396	65130215	$2y$08$PyUcCtFrAoXJHRxbGutov.HI6oaO7cg2GI1idIzy8udIekvcqSi7C	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	260	App\\Models\\SinhVien
397	65130216	$2y$08$K3LXKo/Ezz9p4CeaT1FQ8uS5oUaVugECTFmT46DCNdFRYxxW/s6Ae	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	261	App\\Models\\SinhVien
398	65130217	$2y$08$1bXdmNSqaPvi.5bzgyla2u82Y92cp8pY7WcdF18Z/aPpqZPjXUShG	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	262	App\\Models\\SinhVien
399	65130218	$2y$08$1Q8Nm8gtNx8WatVBzJLRx.CivXSNWxdd/0vLNKNjcCf/q.op40wrC	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	263	App\\Models\\SinhVien
400	65130219	$2y$08$yIrkAUqRo0pFBlOeKDbFY.ew0L7KQ4tnikXMhmfSKrOTaXJGbNgtO	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	264	App\\Models\\SinhVien
401	65130220	$2y$08$vGthcaX.QcoHfxjd35PLwun/x9of5SE/REeXXCB8WcBptDil0vyC6	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	265	App\\Models\\SinhVien
402	65130221	$2y$08$x81T/0uorlntvlk5jdbQpOJDH2s/kKXj/5/.s3w7jyAjRsMBJ3UBy	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	266	App\\Models\\SinhVien
403	65130222	$2y$08$XJaEj6zzSPkxadbDwiKZJ.b0TFXyQ13hw3hGIJqICPxu0FZTcwqa6	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	267	App\\Models\\SinhVien
404	65130223	$2y$08$eoWEP183GjaV3v1NJKsThebklCBQEiatSF4WZrU5ccgURvOId6kvy	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	268	App\\Models\\SinhVien
405	65130224	$2y$08$W7pf5zj5QFHCZs3GORdxSOsuCtex2gSWC7MBm4C4b.lTabzmGo5tq	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	269	App\\Models\\SinhVien
406	65130225	$2y$08$iT4t1CWnOc5kp03UVwjrO.xh1aibdx3XMoorNoQ0w.EJbD6yklh1W	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	270	App\\Models\\SinhVien
407	65130226	$2y$08$jOtL6LMJDl/o3xqPTXhTbuTLQGTd0ho3A8lBBs2znDNBpkdhZt1uO	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	271	App\\Models\\SinhVien
408	65130227	$2y$08$j5gCCzwSyAI2E6FGs62or.C7BM3llkxAg/BHSlrie1rUf16hjq5yu	1	t	\N	\N	2026-05-22 18:46:59	2026-05-22 18:46:59	272	App\\Models\\SinhVien
409	65130228	$2y$08$UkZqucIOHmq2d.ayeaiFHur.odPp15Hoquhu4eS6sGvY5qR3Mf3NK	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	273	App\\Models\\SinhVien
410	65130229	$2y$08$A6p8UrQHCWJezUcF.fNmXO02cOHUlHvYF9zAgt3U/d8rgb20alYIu	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	274	App\\Models\\SinhVien
411	65130230	$2y$08$OaX7nWR9v0Qee5Cq2ZEQ1enPucmayiFrQ4WDKOvQo/xcFxXQRGyRK	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	275	App\\Models\\SinhVien
412	65130231	$2y$08$FPhx6X/yktLAH6oppPs/5.Ik3VjUbYNxdth89F2EngEgtG9i9gnFu	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	276	App\\Models\\SinhVien
413	65130232	$2y$08$3QZfajmfRbW5uggSdoYP5eL4qUkKc8Ur.u1JLz8Rsj/O00hMhcb/S	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	277	App\\Models\\SinhVien
414	65130233	$2y$08$iMZ/FxDidVTHVWAdyaI3mu9irLhiF3Fou8ZQ/5ybMwYyhfiW1ekPi	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	278	App\\Models\\SinhVien
415	65130234	$2y$08$Y4sWuQjHkUHnXOA6RUDIjeV84pXnwW3vKSH8anJ1DjR8aG3OR7jg6	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	279	App\\Models\\SinhVien
416	65130235	$2y$08$jN558edBfKOVca9WQguGu.ELiNOCu5.ufOzOgDLkHHPzKqGSeChn2	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	280	App\\Models\\SinhVien
417	65130236	$2y$08$BN5n7chISOU0rYuXh.vFFe3E3wmx80A.NKvsxLcque.Y.SDBlbXES	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	281	App\\Models\\SinhVien
418	65130237	$2y$08$U.Qxc57wgaVDpYQQF15wJet5SeffeAMqsVMblkiFMDmt66ZqNt69i	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	282	App\\Models\\SinhVien
419	65130238	$2y$08$Omgc3wDCNAufvKaoXdpsA.hpQ1qoD3kOk1weh1wo8mVAtnJA6wKfO	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	283	App\\Models\\SinhVien
420	65130239	$2y$08$MlG8EYrjrcfWCzhRYZ0FH.itdyK/v5hypGgIuDyWRJ0adnPOpyIY6	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	284	App\\Models\\SinhVien
421	65130240	$2y$08$Jdfv40XJ6hDnHD42yBcp0OlpWkFkMznVFsgJ/PP89zsF8z0MBeIXC	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	285	App\\Models\\SinhVien
422	65130241	$2y$08$2AYh5NwVLSwhqLAk7sUdTe7PicYCtDubWceZjgNYL2Eway98T/9vO	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	286	App\\Models\\SinhVien
423	65130242	$2y$08$kwXUp.1xoBvSje0qWnBtceTITAuYdU1XqIsuNPTRpYUktmtwTgTlC	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	287	App\\Models\\SinhVien
424	65130243	$2y$08$ZTwcffBIerpCJUC7t8CvP.z1uz0K.002KyoviomLBVkCIi/SqdeX6	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	288	App\\Models\\SinhVien
425	65130244	$2y$08$Usg1i7gJod1ZYIVeqZuMFOV.u3NjhpsS0AA.D6c8rmyT5sg5hAkQ.	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	289	App\\Models\\SinhVien
426	65130245	$2y$08$0PqLyEHYTqvySIY7l8ths.YvxV6lXVzvX2E3E6OJdegfxtZZxGQA.	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	290	App\\Models\\SinhVien
427	65130246	$2y$08$GgZvKGSBQqLrhagOFgHBWeurKGOVul.aj7oJftRN7mShMbaB./Jtm	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	291	App\\Models\\SinhVien
428	65130247	$2y$08$1p0ijA2FNThdDreALKGPveJTUSAYGSHz.0w9OcDtJnkT34Ki0d1I.	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	292	App\\Models\\SinhVien
429	65130248	$2y$08$hRp6/AZif83qj2V1FrerDunaZdlzr6O3K9WIA65HrU09c363ysfoy	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	293	App\\Models\\SinhVien
430	65130249	$2y$08$TNoep2.Y/F4iMKL9XvcQYerjhWAUYuX2A.Jf/w9kn8aW16e2PUIw2	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	294	App\\Models\\SinhVien
431	65130250	$2y$08$W4PS1Q5bqytXxJpb7GHgx.tL.KmmujdBjX/X6tGsJKc0zwTVNBlNm	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	295	App\\Models\\SinhVien
432	65130251	$2y$08$tSqQrSqRCxpZVa.0sF.E3.Qi/o.2rQTrKE7ue/2P2aYyMREGCYWEO	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	296	App\\Models\\SinhVien
433	65130252	$2y$08$OsN.ga7c6wIflotgyBPAIueB5gTUTYdhNwM9Rt16R3aUli/GAg0vK	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	297	App\\Models\\SinhVien
434	65130253	$2y$08$mG0ZUu8KXD1o7X/L/57wFOXXsKuBkjRGNUzRD7ZKsxWOHURI5cB1S	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	298	App\\Models\\SinhVien
437	65130256	$2y$08$KBQfbMoJe3UtrR2vhFzM8u5ckr1nhHPMA1rKR9SApdA7iHu0nD4N2	1	t	2026-05-25 17:18:52	\N	2026-05-22 18:47:00	2026-05-25 17:18:52	301	App\\Models\\SinhVien
435	65130254	$2y$08$ibjcTbUXdRVysozi9KISGu5NG6AsKy4t9NV75oF//PSWOUH/70EDO	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	299	App\\Models\\SinhVien
436	65130255	$2y$08$0riuNlcHpsWKpoEt1zdEu.qmSEsjX0kaahj1KSYyOnVbF9cRN4BLe	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	300	App\\Models\\SinhVien
438	65130257	$2y$08$bnY3rdy.ivia5LK0Pf7cVuEHTzld1n0eFY6FGF8kOhv4hbTvTqxPO	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	302	App\\Models\\SinhVien
439	65130258	$2y$08$DcuIhPaKf31vHVkIUYz6ReeJHIMWgTbLKslxDLQNXOY.fmtYaVz8.	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	303	App\\Models\\SinhVien
440	65130259	$2y$08$J.XK46FF4XUoE0Zt9SzH6uqR50ijmA9cKPtEC.HaY1WYmDE6nDtBi	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	304	App\\Models\\SinhVien
441	65130260	$2y$08$Rtu45LhRMjZvl8m2h/QmX.yAYiSZWkNrqD0PXdRIkFJbHNPRR82U6	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	305	App\\Models\\SinhVien
442	65130261	$2y$08$afYtWElKej01lxaNT0e4w.hTVnK3JjfRPKBuec.xIXF0s/ri9TsAC	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	306	App\\Models\\SinhVien
443	65130262	$2y$08$iM7KR3il/7d49CwUlKwaPu.5dpKKKCw2ciJdHcl7tUi6Z4D99IggK	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	307	App\\Models\\SinhVien
444	65130263	$2y$08$0CPQlXopAdVMwQlBDGr1LODSHNylaeJSRCeCQAi2zEcGnfEFRK1Dm	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	308	App\\Models\\SinhVien
445	65130264	$2y$08$1A1OMKO3ku8.7da7jlmfEeJrxT.gpHjEHJkrG/HxUcozBTEfrMeSy	1	t	\N	\N	2026-05-22 18:47:00	2026-05-22 18:47:00	309	App\\Models\\SinhVien
446	65130265	$2y$08$mTEJBqi003BAYf4BBbzxTu33Bv1byOUcj9a76lh2e41BfdkKUbYCy	1	t	\N	\N	2026-05-22 18:47:01	2026-05-22 18:47:01	310	App\\Models\\SinhVien
447	65130266	$2y$08$CkSYEkysw5mxdZ.R48gjf.TQ00Kj28qKfpNQ7yN4guKLfNzx8Xwfi	1	t	\N	\N	2026-05-22 18:47:01	2026-05-22 18:47:01	311	App\\Models\\SinhVien
448	65130267	$2y$08$Mb74EMQCnmfW6jgfwqJ2Busp8szThcAUvCs.IM5idzeXw/PsPPHwu	1	t	\N	\N	2026-05-22 18:47:01	2026-05-22 18:47:01	312	App\\Models\\SinhVien
449	65130268	$2y$08$Eca52kPVKpWg1XmJ0HQAteiXkKEBCCFnA061iVc1M6q0xPcSzUTWO	1	t	\N	\N	2026-05-22 18:47:01	2026-05-22 18:47:01	313	App\\Models\\SinhVien
450	65130269	$2y$08$O0E9KEFpxrZWfSQp1B9bd.GulNk4Utg043oOA4dioQmeFXVyHecea	1	t	\N	\N	2026-05-22 18:47:01	2026-05-22 18:47:01	314	App\\Models\\SinhVien
451	65130270	$2y$08$3OhPDuI3T3tXQeslaP39rOkllt0Fm3xO5XzYkUskeIIaHz5nJBGcq	1	t	\N	\N	2026-05-22 18:47:01	2026-05-22 18:47:01	315	App\\Models\\SinhVien
452	65130271	$2y$08$POvQvEEhQrnCFy5liP/wMuMfm0YkD4vJpcgnq4MbK326LVQzV6zDa	1	t	\N	\N	2026-05-22 18:47:01	2026-05-22 18:47:01	316	App\\Models\\SinhVien
453	65130272	$2y$08$gGHg67ntcipfE68g3iXNQegBSVU8DVHTOrX6UA3AO9Wu8juNpK8YS	1	t	\N	\N	2026-05-22 18:47:01	2026-05-22 18:47:01	317	App\\Models\\SinhVien
454	65130273	$2y$08$6sH0PQqqpcOzu7LYKOVtcuH1IFAIpxp9bB26n1tpHDDVRET6K5rsm	1	t	\N	\N	2026-05-22 18:47:01	2026-05-22 18:47:01	318	App\\Models\\SinhVien
455	65130274	$2y$08$fOUoWTeGsoA05ecJPgUFYOejM1o5fNEDPyRw3K.tPaaot.BKwQ8wi	1	t	\N	\N	2026-05-22 18:47:01	2026-05-22 18:47:01	319	App\\Models\\SinhVien
456	65130275	$2y$08$6S5r0NOhLKOZp2NcGMNlMOg6HklOth3M1rkcaQoOORELD9ty83Go6	1	t	\N	\N	2026-05-22 18:47:01	2026-05-22 18:47:01	320	App\\Models\\SinhVien
457	65130276	$2y$08$mrtEaR4/X8i4qeUkgg8LxenNAaG1gkYxqItTFiNTHp1YoDLS6RZlS	1	t	\N	\N	2026-05-22 18:47:01	2026-05-22 18:47:01	321	App\\Models\\SinhVien
\.


--
-- Name: can_bos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.can_bos_id_seq', 124, true);


--
-- Name: cau_hinh_tuan_hocs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.cau_hinh_tuan_hocs_id_seq', 3, true);


--
-- Name: chuong_trinh_dao_taos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.chuong_trinh_dao_taos_id_seq', 2, true);


--
-- Name: chuyen_nganhs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.chuyen_nganhs_id_seq', 3, true);


--
-- Name: chuyen_viens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.chuyen_viens_id_seq', 4, true);


--
-- Name: dan_tocs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.dan_tocs_id_seq', 54, true);


--
-- Name: dang_ky_hoc_phans_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.dang_ky_hoc_phans_id_seq', 155, true);


--
-- Name: districts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.districts_id_seq', 3321, true);


--
-- Name: don_vis_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.don_vis_id_seq', 9, true);


--
-- Name: email_verifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.email_verifications_id_seq', 1, true);


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- Name: giang_duongs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.giang_duongs_id_seq', 12, true);


--
-- Name: grade_input_periods_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.grade_input_periods_id_seq', 5, true);


--
-- Name: grade_weight_configs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.grade_weight_configs_id_seq', 10, true);


--
-- Name: hoc_kys_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.hoc_kys_id_seq', 9, true);


--
-- Name: hoc_phan_dang_ky_dot_dang_kys_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.hoc_phan_dang_ky_dot_dang_kys_id_seq', 42, true);


--
-- Name: hoc_phan_song_hanhs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.hoc_phan_song_hanhs_id_seq', 1, true);


--
-- Name: hoc_phan_tien_quyets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.hoc_phan_tien_quyets_id_seq', 12, true);


--
-- Name: hoc_phans_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.hoc_phans_id_seq', 122, true);


--
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- Name: ke_hoach_hoc_tap_chi_tiets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.ke_hoach_hoc_tap_chi_tiets_id_seq', 211, true);


--
-- Name: ke_hoach_hoc_tap_dot_dang_kys_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.ke_hoach_hoc_tap_dot_dang_kys_id_seq', 9, true);


--
-- Name: ke_hoach_hoc_taps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.ke_hoach_hoc_taps_id_seq', 21, true);


--
-- Name: ket_qua_hoc_taps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.ket_qua_hoc_taps_id_seq', 1, false);


--
-- Name: khoa_tuyen_sinhs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.khoa_tuyen_sinhs_id_seq', 1, true);


--
-- Name: lop_hoc_phan_dang_kys_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.lop_hoc_phan_dang_kys_id_seq', 109, true);


--
-- Name: lop_hoc_phans_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.lop_hoc_phans_id_seq', 72, true);


--
-- Name: lops_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.lops_id_seq', 27, true);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.migrations_id_seq', 66, true);


--
-- Name: nam_hocs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.nam_hocs_id_seq', 3, true);


--
-- Name: nganh_dao_taos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.nganh_dao_taos_id_seq', 52, true);


--
-- Name: nhom_hoc_phans_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.nhom_hoc_phans_id_seq', 31, true);


--
-- Name: password_reset_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.password_reset_tokens_id_seq', 27, true);


--
-- Name: permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.permissions_id_seq', 44, true);


--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.personal_access_tokens_id_seq', 787, true);


--
-- Name: phien_ban_ctdt_hoc_phans_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.phien_ban_ctdt_hoc_phans_id_seq', 163, true);


--
-- Name: phien_ban_ctdts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.phien_ban_ctdts_id_seq', 2, true);


--
-- Name: phong_hocs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.phong_hocs_id_seq', 133, true);


--
-- Name: provinces_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.provinces_id_seq', 34, true);


--
-- Name: quan_lys_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.quan_lys_id_seq', 6, true);


--
-- Name: role_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.role_permissions_id_seq', 76, true);


--
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.roles_id_seq', 5, true);


--
-- Name: sinh_vien_chuong_trinhs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.sinh_vien_chuong_trinhs_id_seq', 285, true);


--
-- Name: sinh_viens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.sinh_viens_id_seq', 321, true);


--
-- Name: student_grades_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.student_grades_id_seq', 35, true);


--
-- Name: thoi_khoa_bieus_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.thoi_khoa_bieus_id_seq', 213, true);


--
-- Name: ton_giaos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.ton_giaos_id_seq', 17, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 466, true);


--
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- Name: can_bos can_bos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.can_bos
    ADD CONSTRAINT can_bos_pkey PRIMARY KEY (id);


--
-- Name: can_bos can_bos_user_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.can_bos
    ADD CONSTRAINT can_bos_user_id_unique UNIQUE (user_id);


--
-- Name: cau_hinh_tuan_hocs cau_hinh_tuan_hocs_hoc_ky_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cau_hinh_tuan_hocs
    ADD CONSTRAINT cau_hinh_tuan_hocs_hoc_ky_id_unique UNIQUE (hoc_ky_id);


--
-- Name: cau_hinh_tuan_hocs cau_hinh_tuan_hocs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cau_hinh_tuan_hocs
    ADD CONSTRAINT cau_hinh_tuan_hocs_pkey PRIMARY KEY (id);


--
-- Name: chuong_trinh_dao_taos chuong_trinh_dao_taos_ma_ctdt_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuong_trinh_dao_taos
    ADD CONSTRAINT chuong_trinh_dao_taos_ma_ctdt_unique UNIQUE (ma_ctdt);


--
-- Name: chuong_trinh_dao_taos chuong_trinh_dao_taos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuong_trinh_dao_taos
    ADD CONSTRAINT chuong_trinh_dao_taos_pkey PRIMARY KEY (id);


--
-- Name: chuyen_nganhs chuyen_nganhs_ma_chuyen_nganh_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuyen_nganhs
    ADD CONSTRAINT chuyen_nganhs_ma_chuyen_nganh_unique UNIQUE (ma_chuyen_nganh);


--
-- Name: chuyen_nganhs chuyen_nganhs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuyen_nganhs
    ADD CONSTRAINT chuyen_nganhs_pkey PRIMARY KEY (id);


--
-- Name: chuyen_viens chuyen_viens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuyen_viens
    ADD CONSTRAINT chuyen_viens_pkey PRIMARY KEY (id);


--
-- Name: chuyen_viens chuyen_viens_user_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuyen_viens
    ADD CONSTRAINT chuyen_viens_user_id_unique UNIQUE (user_id);


--
-- Name: dan_tocs dan_tocs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dan_tocs
    ADD CONSTRAINT dan_tocs_pkey PRIMARY KEY (id);


--
-- Name: dan_tocs dan_tocs_ten_dan_toc_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dan_tocs
    ADD CONSTRAINT dan_tocs_ten_dan_toc_unique UNIQUE (ten_dan_toc);


--
-- Name: dan_tocs dan_tocs_thu_tu_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dan_tocs
    ADD CONSTRAINT dan_tocs_thu_tu_unique UNIQUE (thu_tu);


--
-- Name: dang_ky_hoc_phans dang_ky_hoc_phans_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dang_ky_hoc_phans
    ADD CONSTRAINT dang_ky_hoc_phans_pkey PRIMARY KEY (id);


--
-- Name: districts districts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.districts
    ADD CONSTRAINT districts_pkey PRIMARY KEY (id);


--
-- Name: districts districts_province_id_name_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.districts
    ADD CONSTRAINT districts_province_id_name_unique UNIQUE (province_id, name);


--
-- Name: don_vis don_vis_ma_don_vi_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.don_vis
    ADD CONSTRAINT don_vis_ma_don_vi_unique UNIQUE (ma_don_vi);


--
-- Name: don_vis don_vis_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.don_vis
    ADD CONSTRAINT don_vis_pkey PRIMARY KEY (id);


--
-- Name: email_verifications email_verifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_verifications
    ADD CONSTRAINT email_verifications_pkey PRIMARY KEY (id);


--
-- Name: email_verifications email_verifications_user_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_verifications
    ADD CONSTRAINT email_verifications_user_id_unique UNIQUE (user_id);


--
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- Name: giang_duongs giang_duongs_ma_giang_duong_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.giang_duongs
    ADD CONSTRAINT giang_duongs_ma_giang_duong_unique UNIQUE (ma_giang_duong);


--
-- Name: giang_duongs giang_duongs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.giang_duongs
    ADD CONSTRAINT giang_duongs_pkey PRIMARY KEY (id);


--
-- Name: grade_input_periods grade_input_periods_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grade_input_periods
    ADD CONSTRAINT grade_input_periods_pkey PRIMARY KEY (id);


--
-- Name: grade_weight_configs grade_weight_class_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grade_weight_configs
    ADD CONSTRAINT grade_weight_class_unique UNIQUE (lop_hoc_phan_id);


--
-- Name: grade_weight_configs grade_weight_configs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grade_weight_configs
    ADD CONSTRAINT grade_weight_configs_pkey PRIMARY KEY (id);


--
-- Name: he_thong_cau_hinhs he_thong_cau_hinhs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.he_thong_cau_hinhs
    ADD CONSTRAINT he_thong_cau_hinhs_pkey PRIMARY KEY (key);


--
-- Name: hoc_kys hoc_kys_nam_hoc_id_hoc_ky_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_kys
    ADD CONSTRAINT hoc_kys_nam_hoc_id_hoc_ky_unique UNIQUE (nam_hoc_id, hoc_ky);


--
-- Name: hoc_kys hoc_kys_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_kys
    ADD CONSTRAINT hoc_kys_pkey PRIMARY KEY (id);


--
-- Name: hoc_phan_dang_ky_dot_dang_kys hoc_phan_dang_ky_dot_dang_kys_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phan_dang_ky_dot_dang_kys
    ADD CONSTRAINT hoc_phan_dang_ky_dot_dang_kys_pkey PRIMARY KEY (id);


--
-- Name: hoc_phan_song_hanhs hoc_phan_song_hanh_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phan_song_hanhs
    ADD CONSTRAINT hoc_phan_song_hanh_unique UNIQUE (hoc_phan_id, hoc_phan_song_hanh_id);


--
-- Name: hoc_phan_song_hanhs hoc_phan_song_hanhs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phan_song_hanhs
    ADD CONSTRAINT hoc_phan_song_hanhs_pkey PRIMARY KEY (id);


--
-- Name: hoc_phan_tien_quyets hoc_phan_tien_quyet_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phan_tien_quyets
    ADD CONSTRAINT hoc_phan_tien_quyet_unique UNIQUE (hoc_phan_id, hoc_phan_tien_quyet_id);


--
-- Name: hoc_phan_tien_quyets hoc_phan_tien_quyets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phan_tien_quyets
    ADD CONSTRAINT hoc_phan_tien_quyets_pkey PRIMARY KEY (id);


--
-- Name: hoc_phans hoc_phans_ma_hoc_phan_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phans
    ADD CONSTRAINT hoc_phans_ma_hoc_phan_unique UNIQUE (ma_hoc_phan);


--
-- Name: hoc_phans hoc_phans_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phans
    ADD CONSTRAINT hoc_phans_pkey PRIMARY KEY (id);


--
-- Name: lop_hoc_phan_dang_kys hpdk_class_term_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lop_hoc_phan_dang_kys
    ADD CONSTRAINT hpdk_class_term_unique UNIQUE (hoc_ky_id, lop_hoc_phan_id);


--
-- Name: dang_ky_hoc_phans hpdk_student_course_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dang_ky_hoc_phans
    ADD CONSTRAINT hpdk_student_course_unique UNIQUE (sinh_vien_id, hoc_ky_id, ma_hoc_phan);


--
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- Name: ke_hoach_hoc_tap_chi_tiets ke_hoach_hoc_tap_chi_tiets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_tap_chi_tiets
    ADD CONSTRAINT ke_hoach_hoc_tap_chi_tiets_pkey PRIMARY KEY (id);


--
-- Name: ke_hoach_hoc_tap_dot_dang_kys ke_hoach_hoc_tap_dot_dang_kys_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_tap_dot_dang_kys
    ADD CONSTRAINT ke_hoach_hoc_tap_dot_dang_kys_pkey PRIMARY KEY (id);


--
-- Name: ke_hoach_hoc_taps ke_hoach_hoc_taps_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_taps
    ADD CONSTRAINT ke_hoach_hoc_taps_pkey PRIMARY KEY (id);


--
-- Name: ket_qua_hoc_taps ket_qua_hoc_tap_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ket_qua_hoc_taps
    ADD CONSTRAINT ket_qua_hoc_tap_unique UNIQUE (sinh_vien_id, hoc_phan_id, lan_hoc);


--
-- Name: ket_qua_hoc_taps ket_qua_hoc_taps_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ket_qua_hoc_taps
    ADD CONSTRAINT ket_qua_hoc_taps_pkey PRIMARY KEY (id);


--
-- Name: ke_hoach_hoc_tap_chi_tiets khht_detail_course_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_tap_chi_tiets
    ADD CONSTRAINT khht_detail_course_unique UNIQUE (ke_hoach_hoc_tap_id, hoc_phan_id);


--
-- Name: ke_hoach_hoc_taps khht_student_period_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_taps
    ADD CONSTRAINT khht_student_period_unique UNIQUE (sinh_vien_id, dot_dang_ky_id);


--
-- Name: khoa_tuyen_sinhs khoa_tuyen_sinhs_ma_khoa_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.khoa_tuyen_sinhs
    ADD CONSTRAINT khoa_tuyen_sinhs_ma_khoa_unique UNIQUE (ma_khoa);


--
-- Name: khoa_tuyen_sinhs khoa_tuyen_sinhs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.khoa_tuyen_sinhs
    ADD CONSTRAINT khoa_tuyen_sinhs_pkey PRIMARY KEY (id);


--
-- Name: lop_hoc_phan_dang_kys lop_hoc_phan_dang_kys_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lop_hoc_phan_dang_kys
    ADD CONSTRAINT lop_hoc_phan_dang_kys_pkey PRIMARY KEY (id);


--
-- Name: lop_hoc_phans lop_hoc_phans_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lop_hoc_phans
    ADD CONSTRAINT lop_hoc_phans_pkey PRIMARY KEY (id);


--
-- Name: lops lops_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lops
    ADD CONSTRAINT lops_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: nam_hocs nam_hocs_nam_hoc_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nam_hocs
    ADD CONSTRAINT nam_hocs_nam_hoc_unique UNIQUE (nam_hoc);


--
-- Name: nam_hocs nam_hocs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nam_hocs
    ADD CONSTRAINT nam_hocs_pkey PRIMARY KEY (id);


--
-- Name: nganh_dao_taos nganh_dao_taos_ma_nganh_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nganh_dao_taos
    ADD CONSTRAINT nganh_dao_taos_ma_nganh_unique UNIQUE (ma_nganh);


--
-- Name: nganh_dao_taos nganh_dao_taos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nganh_dao_taos
    ADD CONSTRAINT nganh_dao_taos_pkey PRIMARY KEY (id);


--
-- Name: nhom_hoc_phans nhom_hoc_phans_phien_ban_ctdt_id_ma_nhom_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nhom_hoc_phans
    ADD CONSTRAINT nhom_hoc_phans_phien_ban_ctdt_id_ma_nhom_unique UNIQUE (phien_ban_ctdt_id, ma_nhom);


--
-- Name: nhom_hoc_phans nhom_hoc_phans_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nhom_hoc_phans
    ADD CONSTRAINT nhom_hoc_phans_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_token_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_token_unique UNIQUE (token);


--
-- Name: phien_ban_ctdt_hoc_phans pb_ctdt_hoc_phan_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phien_ban_ctdt_hoc_phans
    ADD CONSTRAINT pb_ctdt_hoc_phan_unique UNIQUE (phien_ban_ctdt_id, hoc_phan_id, chuyen_nganh_id);


--
-- Name: permissions permissions_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_code_unique UNIQUE (code);


--
-- Name: permissions permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_pkey PRIMARY KEY (id);


--
-- Name: personal_access_tokens personal_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id);


--
-- Name: personal_access_tokens personal_access_tokens_token_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_token_unique UNIQUE (token);


--
-- Name: phien_ban_ctdt_hoc_phans phien_ban_ctdt_hoc_phans_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phien_ban_ctdt_hoc_phans
    ADD CONSTRAINT phien_ban_ctdt_hoc_phans_pkey PRIMARY KEY (id);


--
-- Name: phien_ban_ctdts phien_ban_ctdts_chuong_trinh_dao_tao_id_version_no_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phien_ban_ctdts
    ADD CONSTRAINT phien_ban_ctdts_chuong_trinh_dao_tao_id_version_no_unique UNIQUE (chuong_trinh_dao_tao_id, version_no);


--
-- Name: phien_ban_ctdts phien_ban_ctdts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phien_ban_ctdts
    ADD CONSTRAINT phien_ban_ctdts_pkey PRIMARY KEY (id);


--
-- Name: phong_hocs phong_hocs_ma_phong_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phong_hocs
    ADD CONSTRAINT phong_hocs_ma_phong_unique UNIQUE (ma_phong);


--
-- Name: phong_hocs phong_hocs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phong_hocs
    ADD CONSTRAINT phong_hocs_pkey PRIMARY KEY (id);


--
-- Name: provinces provinces_name_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.provinces
    ADD CONSTRAINT provinces_name_unique UNIQUE (name);


--
-- Name: provinces provinces_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.provinces
    ADD CONSTRAINT provinces_pkey PRIMARY KEY (id);


--
-- Name: quan_lys quan_lys_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quan_lys
    ADD CONSTRAINT quan_lys_pkey PRIMARY KEY (id);


--
-- Name: quan_lys quan_lys_user_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quan_lys
    ADD CONSTRAINT quan_lys_user_id_unique UNIQUE (user_id);


--
-- Name: role_permissions role_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_pkey PRIMARY KEY (id);


--
-- Name: role_permissions role_permissions_role_id_permission_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_role_id_permission_id_unique UNIQUE (role_id, permission_id);


--
-- Name: roles roles_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_code_unique UNIQUE (code);


--
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sinh_vien_chuong_trinhs sinh_vien_chuong_trinhs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sinh_vien_chuong_trinhs
    ADD CONSTRAINT sinh_vien_chuong_trinhs_pkey PRIMARY KEY (id);


--
-- Name: sinh_vien_chuong_trinhs sinh_vien_chuong_trinhs_sinh_vien_id_phien_ban_ctdt_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sinh_vien_chuong_trinhs
    ADD CONSTRAINT sinh_vien_chuong_trinhs_sinh_vien_id_phien_ban_ctdt_id_unique UNIQUE (sinh_vien_id, phien_ban_ctdt_id);


--
-- Name: sinh_viens sinh_viens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sinh_viens
    ADD CONSTRAINT sinh_viens_pkey PRIMARY KEY (id);


--
-- Name: sinh_viens sinh_viens_user_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sinh_viens
    ADD CONSTRAINT sinh_viens_user_id_unique UNIQUE (user_id);


--
-- Name: student_grades student_grades_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.student_grades
    ADD CONSTRAINT student_grades_pkey PRIMARY KEY (id);


--
-- Name: student_grades student_grades_registration_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.student_grades
    ADD CONSTRAINT student_grades_registration_unique UNIQUE (dang_ky_hoc_phan_id);


--
-- Name: thoi_khoa_bieus thoi_khoa_bieus_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thoi_khoa_bieus
    ADD CONSTRAINT thoi_khoa_bieus_pkey PRIMARY KEY (id);


--
-- Name: ton_giaos ton_giaos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ton_giaos
    ADD CONSTRAINT ton_giaos_pkey PRIMARY KEY (id);


--
-- Name: ton_giaos ton_giaos_ten_ton_giao_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ton_giaos
    ADD CONSTRAINT ton_giaos_ten_ton_giao_unique UNIQUE (ten_ton_giao);


--
-- Name: ton_giaos ton_giaos_thu_tu_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ton_giaos
    ADD CONSTRAINT ton_giaos_thu_tu_unique UNIQUE (thu_tu);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_unique UNIQUE (username);


--
-- Name: cache_expiration_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX cache_expiration_index ON public.cache USING btree (expiration);


--
-- Name: cache_locks_expiration_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX cache_locks_expiration_index ON public.cache_locks USING btree (expiration);


--
-- Name: grade_period_term_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX grade_period_term_status_idx ON public.grade_input_periods USING btree (hoc_ky_id, status, starts_at, ends_at);


--
-- Name: hoc_kys_nam_hoc_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX hoc_kys_nam_hoc_id_index ON public.hoc_kys USING btree (nam_hoc_id);


--
-- Name: hoc_phan_song_hanhs_hoc_phan_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX hoc_phan_song_hanhs_hoc_phan_id_index ON public.hoc_phan_song_hanhs USING btree (hoc_phan_id);


--
-- Name: hoc_phan_tien_quyets_hoc_phan_id_loai_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX hoc_phan_tien_quyets_hoc_phan_id_loai_index ON public.hoc_phan_tien_quyets USING btree (hoc_phan_id, loai);


--
-- Name: hpdk_class_term_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX hpdk_class_term_status_idx ON public.lop_hoc_phan_dang_kys USING btree (hoc_ky_id, status);


--
-- Name: hpdk_period_term_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX hpdk_period_term_status_idx ON public.hoc_phan_dang_ky_dot_dang_kys USING btree (hoc_ky_id, status, starts_at, ends_at);


--
-- Name: hpdk_registration_class_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX hpdk_registration_class_idx ON public.dang_ky_hoc_phans USING btree (hoc_ky_id, lop_hoc_phan_dang_ky_id, status);


--
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- Name: ke_hoach_hoc_tap_chi_tiets_hoc_ky_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ke_hoach_hoc_tap_chi_tiets_hoc_ky_id_index ON public.ke_hoach_hoc_tap_chi_tiets USING btree (hoc_ky_id);


--
-- Name: ke_hoach_hoc_tap_chi_tiets_hoc_phan_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ke_hoach_hoc_tap_chi_tiets_hoc_phan_id_index ON public.ke_hoach_hoc_tap_chi_tiets USING btree (hoc_phan_id);


--
-- Name: ke_hoach_hoc_tap_dot_dang_kys_starts_at_ends_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ke_hoach_hoc_tap_dot_dang_kys_starts_at_ends_at_index ON public.ke_hoach_hoc_tap_dot_dang_kys USING btree (starts_at, ends_at);


--
-- Name: ke_hoach_hoc_tap_dot_dang_kys_target_hoc_ky_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ke_hoach_hoc_tap_dot_dang_kys_target_hoc_ky_id_status_index ON public.ke_hoach_hoc_tap_dot_dang_kys USING btree (target_hoc_ky_id, status);


--
-- Name: ke_hoach_hoc_taps_hoc_ky_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ke_hoach_hoc_taps_hoc_ky_id_status_index ON public.ke_hoach_hoc_taps USING btree (hoc_ky_id, status);


--
-- Name: ket_qua_hoc_tap_sinh_vien_hoc_ky_new_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ket_qua_hoc_tap_sinh_vien_hoc_ky_new_idx ON public.ket_qua_hoc_taps USING btree (sinh_vien_id, hoc_ky_id);


--
-- Name: ket_qua_hoc_taps_sinh_vien_id_hoc_phan_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ket_qua_hoc_taps_sinh_vien_id_hoc_phan_id_index ON public.ket_qua_hoc_taps USING btree (sinh_vien_id, hoc_phan_id);


--
-- Name: ket_qua_hoc_taps_sinh_vien_id_trang_thai_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ket_qua_hoc_taps_sinh_vien_id_trang_thai_index ON public.ket_qua_hoc_taps USING btree (sinh_vien_id, trang_thai);


--
-- Name: khht_detail_plan_term_course_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX khht_detail_plan_term_course_idx ON public.ke_hoach_hoc_tap_chi_tiets USING btree (ke_hoach_hoc_tap_id, hoc_ky_id, hoc_phan_id);


--
-- Name: khht_detail_term_plan_course_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX khht_detail_term_plan_course_idx ON public.ke_hoach_hoc_tap_chi_tiets USING btree (hoc_ky_id, ke_hoach_hoc_tap_id, hoc_phan_id);


--
-- Name: khht_period_status_window_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX khht_period_status_window_id_idx ON public.ke_hoach_hoc_tap_dot_dang_kys USING btree (status, starts_at, ends_at, id DESC);


--
-- Name: khht_period_target_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX khht_period_target_id_idx ON public.ke_hoach_hoc_tap_dot_dang_kys USING btree (target_hoc_ky_id, id DESC);


--
-- Name: khht_student_period_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX khht_student_period_status_idx ON public.ke_hoach_hoc_taps USING btree (sinh_vien_id, dot_dang_ky_id, status);


--
-- Name: khht_term_status_student_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX khht_term_status_student_idx ON public.ke_hoach_hoc_taps USING btree (hoc_ky_id, status, sinh_vien_id);


--
-- Name: lhp_hoc_ky_hp_nhom_lop_unique; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX lhp_hoc_ky_hp_nhom_lop_unique ON public.lop_hoc_phans USING btree (hoc_ky_id, hoc_phan_id, nhom_hoc_phan, lop_hoc_phan) WHERE (hoc_phan_id IS NOT NULL);


--
-- Name: lop_hoc_phans_hoc_ky_id_ma_hoc_phan_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX lop_hoc_phans_hoc_ky_id_ma_hoc_phan_index ON public.lop_hoc_phans USING btree (hoc_ky_id, ma_hoc_phan);


--
-- Name: lops_don_vi_id_ma_khoi_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX lops_don_vi_id_ma_khoi_index ON public.lops USING btree (don_vi_id, ma_khoi);


--
-- Name: nhom_hp_version_order_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX nhom_hp_version_order_idx ON public.nhom_hoc_phans USING btree (phien_ban_ctdt_id, thu_tu, id);


--
-- Name: password_reset_tokens_email_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX password_reset_tokens_email_created_at_idx ON public.password_reset_tokens USING btree (email, created_at);


--
-- Name: password_reset_tokens_email_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX password_reset_tokens_email_index ON public.password_reset_tokens USING btree (email);


--
-- Name: password_reset_tokens_user_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX password_reset_tokens_user_id_idx ON public.password_reset_tokens USING btree (user_id);


--
-- Name: pbctdt_hp_version_group_course_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX pbctdt_hp_version_group_course_idx ON public.phien_ban_ctdt_hoc_phans USING btree (phien_ban_ctdt_id, nhom_hoc_phan_id, hoc_phan_id);


--
-- Name: personal_access_tokens_expires_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX personal_access_tokens_expires_at_index ON public.personal_access_tokens USING btree (expires_at);


--
-- Name: personal_access_tokens_tokenable_type_tokenable_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX personal_access_tokens_tokenable_type_tokenable_id_index ON public.personal_access_tokens USING btree (tokenable_type, tokenable_id);


--
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- Name: sinh_vien_chuong_trinhs_sinh_vien_id_locked_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sinh_vien_chuong_trinhs_sinh_vien_id_locked_index ON public.sinh_vien_chuong_trinhs USING btree (sinh_vien_id, locked);


--
-- Name: student_grades_class_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX student_grades_class_idx ON public.student_grades USING btree (hoc_ky_id, lop_hoc_phan_id);


--
-- Name: student_grades_student_term_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX student_grades_student_term_idx ON public.student_grades USING btree (sinh_vien_id, hoc_ky_id);


--
-- Name: svct_student_locked_latest_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX svct_student_locked_latest_idx ON public.sinh_vien_chuong_trinhs USING btree (sinh_vien_id, locked, id DESC);


--
-- Name: thoi_khoa_bieus_hoc_ky_id_phong_hoc_id_thu_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX thoi_khoa_bieus_hoc_ky_id_phong_hoc_id_thu_index ON public.thoi_khoa_bieus USING btree (hoc_ky_id, phong_hoc_id, thu);


--
-- Name: thoi_khoa_bieus_lop_hoc_phan_id_hoc_ky_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX thoi_khoa_bieus_lop_hoc_phan_id_hoc_ky_id_index ON public.thoi_khoa_bieus USING btree (lop_hoc_phan_id, hoc_ky_id);


--
-- Name: users_profile_type_profile_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_profile_type_profile_id_index ON public.users USING btree (profile_type, profile_id);


--
-- Name: can_bos can_bos_don_vi_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.can_bos
    ADD CONSTRAINT can_bos_don_vi_id_foreign FOREIGN KEY (don_vi_id) REFERENCES public.don_vis(id) ON DELETE SET NULL;


--
-- Name: can_bos can_bos_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.can_bos
    ADD CONSTRAINT can_bos_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(username) ON DELETE CASCADE;


--
-- Name: cau_hinh_tuan_hocs cau_hinh_tuan_hocs_hoc_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cau_hinh_tuan_hocs
    ADD CONSTRAINT cau_hinh_tuan_hocs_hoc_ky_id_foreign FOREIGN KEY (hoc_ky_id) REFERENCES public.hoc_kys(id) ON DELETE CASCADE;


--
-- Name: chuong_trinh_dao_taos chuong_trinh_dao_taos_chuyen_nganh_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuong_trinh_dao_taos
    ADD CONSTRAINT chuong_trinh_dao_taos_chuyen_nganh_id_foreign FOREIGN KEY (chuyen_nganh_id) REFERENCES public.chuyen_nganhs(id) ON DELETE SET NULL;


--
-- Name: chuong_trinh_dao_taos chuong_trinh_dao_taos_khoa_tuyen_sinh_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuong_trinh_dao_taos
    ADD CONSTRAINT chuong_trinh_dao_taos_khoa_tuyen_sinh_id_foreign FOREIGN KEY (khoa_tuyen_sinh_id) REFERENCES public.khoa_tuyen_sinhs(id) ON DELETE CASCADE;


--
-- Name: chuong_trinh_dao_taos chuong_trinh_dao_taos_nganh_dao_tao_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuong_trinh_dao_taos
    ADD CONSTRAINT chuong_trinh_dao_taos_nganh_dao_tao_id_foreign FOREIGN KEY (nganh_dao_tao_id) REFERENCES public.nganh_dao_taos(id) ON DELETE CASCADE;


--
-- Name: chuyen_nganhs chuyen_nganhs_nganh_dao_tao_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuyen_nganhs
    ADD CONSTRAINT chuyen_nganhs_nganh_dao_tao_id_foreign FOREIGN KEY (nganh_dao_tao_id) REFERENCES public.nganh_dao_taos(id) ON DELETE CASCADE;


--
-- Name: chuyen_viens chuyen_viens_don_vi_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuyen_viens
    ADD CONSTRAINT chuyen_viens_don_vi_id_foreign FOREIGN KEY (don_vi_id) REFERENCES public.don_vis(id) ON DELETE SET NULL;


--
-- Name: chuyen_viens chuyen_viens_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chuyen_viens
    ADD CONSTRAINT chuyen_viens_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(username) ON DELETE CASCADE;


--
-- Name: dang_ky_hoc_phans dang_ky_hoc_phans_hoc_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dang_ky_hoc_phans
    ADD CONSTRAINT dang_ky_hoc_phans_hoc_ky_id_foreign FOREIGN KEY (hoc_ky_id) REFERENCES public.hoc_kys(id) ON DELETE CASCADE;


--
-- Name: dang_ky_hoc_phans dang_ky_hoc_phans_lop_hoc_phan_dang_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dang_ky_hoc_phans
    ADD CONSTRAINT dang_ky_hoc_phans_lop_hoc_phan_dang_ky_id_foreign FOREIGN KEY (lop_hoc_phan_dang_ky_id) REFERENCES public.lop_hoc_phan_dang_kys(id) ON DELETE CASCADE;


--
-- Name: dang_ky_hoc_phans dang_ky_hoc_phans_lop_hoc_phan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dang_ky_hoc_phans
    ADD CONSTRAINT dang_ky_hoc_phans_lop_hoc_phan_id_foreign FOREIGN KEY (lop_hoc_phan_id) REFERENCES public.lop_hoc_phans(id) ON DELETE CASCADE;


--
-- Name: dang_ky_hoc_phans dang_ky_hoc_phans_sinh_vien_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dang_ky_hoc_phans
    ADD CONSTRAINT dang_ky_hoc_phans_sinh_vien_id_foreign FOREIGN KEY (sinh_vien_id) REFERENCES public.sinh_viens(id) ON DELETE CASCADE;


--
-- Name: districts districts_province_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.districts
    ADD CONSTRAINT districts_province_id_foreign FOREIGN KEY (province_id) REFERENCES public.provinces(id) ON DELETE CASCADE;


--
-- Name: email_verifications email_verifications_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_verifications
    ADD CONSTRAINT email_verifications_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: grade_input_periods grade_input_periods_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grade_input_periods
    ADD CONSTRAINT grade_input_periods_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: grade_input_periods grade_input_periods_hoc_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grade_input_periods
    ADD CONSTRAINT grade_input_periods_hoc_ky_id_foreign FOREIGN KEY (hoc_ky_id) REFERENCES public.hoc_kys(id) ON DELETE CASCADE;


--
-- Name: grade_weight_configs grade_weight_configs_giang_vien_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grade_weight_configs
    ADD CONSTRAINT grade_weight_configs_giang_vien_id_foreign FOREIGN KEY (giang_vien_id) REFERENCES public.can_bos(id) ON DELETE SET NULL;


--
-- Name: grade_weight_configs grade_weight_configs_lop_hoc_phan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grade_weight_configs
    ADD CONSTRAINT grade_weight_configs_lop_hoc_phan_id_foreign FOREIGN KEY (lop_hoc_phan_id) REFERENCES public.lop_hoc_phans(id) ON DELETE CASCADE;


--
-- Name: hoc_kys hoc_kys_nam_hoc_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_kys
    ADD CONSTRAINT hoc_kys_nam_hoc_id_foreign FOREIGN KEY (nam_hoc_id) REFERENCES public.nam_hocs(id) ON DELETE CASCADE;


--
-- Name: hoc_phan_dang_ky_dot_dang_kys hoc_phan_dang_ky_dot_dang_kys_hoc_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phan_dang_ky_dot_dang_kys
    ADD CONSTRAINT hoc_phan_dang_ky_dot_dang_kys_hoc_ky_id_foreign FOREIGN KEY (hoc_ky_id) REFERENCES public.hoc_kys(id) ON DELETE CASCADE;


--
-- Name: hoc_phan_song_hanhs hoc_phan_song_hanhs_hoc_phan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phan_song_hanhs
    ADD CONSTRAINT hoc_phan_song_hanhs_hoc_phan_id_foreign FOREIGN KEY (hoc_phan_id) REFERENCES public.hoc_phans(id) ON DELETE CASCADE;


--
-- Name: hoc_phan_song_hanhs hoc_phan_song_hanhs_hoc_phan_song_hanh_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phan_song_hanhs
    ADD CONSTRAINT hoc_phan_song_hanhs_hoc_phan_song_hanh_id_foreign FOREIGN KEY (hoc_phan_song_hanh_id) REFERENCES public.hoc_phans(id) ON DELETE RESTRICT;


--
-- Name: hoc_phan_tien_quyets hoc_phan_tien_quyets_hoc_phan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phan_tien_quyets
    ADD CONSTRAINT hoc_phan_tien_quyets_hoc_phan_id_foreign FOREIGN KEY (hoc_phan_id) REFERENCES public.hoc_phans(id) ON DELETE CASCADE;


--
-- Name: hoc_phan_tien_quyets hoc_phan_tien_quyets_hoc_phan_tien_quyet_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phan_tien_quyets
    ADD CONSTRAINT hoc_phan_tien_quyets_hoc_phan_tien_quyet_id_foreign FOREIGN KEY (hoc_phan_tien_quyet_id) REFERENCES public.hoc_phans(id) ON DELETE RESTRICT;


--
-- Name: hoc_phans hoc_phans_don_vi_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoc_phans
    ADD CONSTRAINT hoc_phans_don_vi_id_foreign FOREIGN KEY (don_vi_id) REFERENCES public.don_vis(id) ON DELETE SET NULL;


--
-- Name: ke_hoach_hoc_tap_chi_tiets ke_hoach_hoc_tap_chi_tiets_hoc_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_tap_chi_tiets
    ADD CONSTRAINT ke_hoach_hoc_tap_chi_tiets_hoc_ky_id_foreign FOREIGN KEY (hoc_ky_id) REFERENCES public.hoc_kys(id) ON DELETE RESTRICT;


--
-- Name: ke_hoach_hoc_tap_chi_tiets ke_hoach_hoc_tap_chi_tiets_hoc_phan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_tap_chi_tiets
    ADD CONSTRAINT ke_hoach_hoc_tap_chi_tiets_hoc_phan_id_foreign FOREIGN KEY (hoc_phan_id) REFERENCES public.hoc_phans(id) ON DELETE RESTRICT;


--
-- Name: ke_hoach_hoc_tap_chi_tiets ke_hoach_hoc_tap_chi_tiets_ke_hoach_hoc_tap_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_tap_chi_tiets
    ADD CONSTRAINT ke_hoach_hoc_tap_chi_tiets_ke_hoach_hoc_tap_id_foreign FOREIGN KEY (ke_hoach_hoc_tap_id) REFERENCES public.ke_hoach_hoc_taps(id) ON DELETE CASCADE;


--
-- Name: ke_hoach_hoc_tap_dot_dang_kys ke_hoach_hoc_tap_dot_dang_kys_current_hoc_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_tap_dot_dang_kys
    ADD CONSTRAINT ke_hoach_hoc_tap_dot_dang_kys_current_hoc_ky_id_foreign FOREIGN KEY (current_hoc_ky_id) REFERENCES public.hoc_kys(id) ON DELETE RESTRICT;


--
-- Name: ke_hoach_hoc_tap_dot_dang_kys ke_hoach_hoc_tap_dot_dang_kys_target_hoc_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_tap_dot_dang_kys
    ADD CONSTRAINT ke_hoach_hoc_tap_dot_dang_kys_target_hoc_ky_id_foreign FOREIGN KEY (target_hoc_ky_id) REFERENCES public.hoc_kys(id) ON DELETE RESTRICT;


--
-- Name: ke_hoach_hoc_taps ke_hoach_hoc_taps_dot_dang_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_taps
    ADD CONSTRAINT ke_hoach_hoc_taps_dot_dang_ky_id_foreign FOREIGN KEY (dot_dang_ky_id) REFERENCES public.ke_hoach_hoc_tap_dot_dang_kys(id) ON DELETE CASCADE;


--
-- Name: ke_hoach_hoc_taps ke_hoach_hoc_taps_hoc_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_taps
    ADD CONSTRAINT ke_hoach_hoc_taps_hoc_ky_id_foreign FOREIGN KEY (hoc_ky_id) REFERENCES public.hoc_kys(id) ON DELETE RESTRICT;


--
-- Name: ke_hoach_hoc_taps ke_hoach_hoc_taps_sinh_vien_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ke_hoach_hoc_taps
    ADD CONSTRAINT ke_hoach_hoc_taps_sinh_vien_id_foreign FOREIGN KEY (sinh_vien_id) REFERENCES public.sinh_viens(id) ON DELETE CASCADE;


--
-- Name: ket_qua_hoc_taps ket_qua_hoc_taps_hoc_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ket_qua_hoc_taps
    ADD CONSTRAINT ket_qua_hoc_taps_hoc_ky_id_foreign FOREIGN KEY (hoc_ky_id) REFERENCES public.hoc_kys(id) ON DELETE SET NULL;


--
-- Name: ket_qua_hoc_taps ket_qua_hoc_taps_hoc_phan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ket_qua_hoc_taps
    ADD CONSTRAINT ket_qua_hoc_taps_hoc_phan_id_foreign FOREIGN KEY (hoc_phan_id) REFERENCES public.hoc_phans(id) ON DELETE RESTRICT;


--
-- Name: ket_qua_hoc_taps ket_qua_hoc_taps_sinh_vien_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ket_qua_hoc_taps
    ADD CONSTRAINT ket_qua_hoc_taps_sinh_vien_id_foreign FOREIGN KEY (sinh_vien_id) REFERENCES public.sinh_viens(id) ON DELETE CASCADE;


--
-- Name: lop_hoc_phan_dang_kys lop_hoc_phan_dang_kys_hoc_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lop_hoc_phan_dang_kys
    ADD CONSTRAINT lop_hoc_phan_dang_kys_hoc_ky_id_foreign FOREIGN KEY (hoc_ky_id) REFERENCES public.hoc_kys(id) ON DELETE CASCADE;


--
-- Name: lop_hoc_phan_dang_kys lop_hoc_phan_dang_kys_lop_hoc_phan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lop_hoc_phan_dang_kys
    ADD CONSTRAINT lop_hoc_phan_dang_kys_lop_hoc_phan_id_foreign FOREIGN KEY (lop_hoc_phan_id) REFERENCES public.lop_hoc_phans(id) ON DELETE CASCADE;


--
-- Name: lop_hoc_phans lop_hoc_phans_giang_vien_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lop_hoc_phans
    ADD CONSTRAINT lop_hoc_phans_giang_vien_id_foreign FOREIGN KEY (giang_vien_id) REFERENCES public.can_bos(id) ON DELETE SET NULL;


--
-- Name: lop_hoc_phans lop_hoc_phans_hoc_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lop_hoc_phans
    ADD CONSTRAINT lop_hoc_phans_hoc_ky_id_foreign FOREIGN KEY (hoc_ky_id) REFERENCES public.hoc_kys(id) ON DELETE CASCADE;


--
-- Name: lop_hoc_phans lop_hoc_phans_hoc_phan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lop_hoc_phans
    ADD CONSTRAINT lop_hoc_phans_hoc_phan_id_foreign FOREIGN KEY (hoc_phan_id) REFERENCES public.hoc_phans(id) ON DELETE SET NULL;


--
-- Name: lop_hoc_phans lop_hoc_phans_lop_hanh_chinh_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lop_hoc_phans
    ADD CONSTRAINT lop_hoc_phans_lop_hanh_chinh_id_foreign FOREIGN KEY (lop_hanh_chinh_id) REFERENCES public.lops(id) ON DELETE SET NULL;


--
-- Name: lops lops_don_vi_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lops
    ADD CONSTRAINT lops_don_vi_id_foreign FOREIGN KEY (don_vi_id) REFERENCES public.don_vis(id) ON DELETE CASCADE;


--
-- Name: nganh_dao_taos nganh_dao_taos_don_vi_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nganh_dao_taos
    ADD CONSTRAINT nganh_dao_taos_don_vi_id_foreign FOREIGN KEY (don_vi_id) REFERENCES public.don_vis(id) ON DELETE SET NULL;


--
-- Name: nhom_hoc_phans nhom_hoc_phans_phien_ban_ctdt_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nhom_hoc_phans
    ADD CONSTRAINT nhom_hoc_phans_phien_ban_ctdt_id_foreign FOREIGN KEY (phien_ban_ctdt_id) REFERENCES public.phien_ban_ctdts(id) ON DELETE CASCADE;


--
-- Name: password_reset_tokens password_reset_tokens_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: phien_ban_ctdt_hoc_phans phien_ban_ctdt_hoc_phans_chuyen_nganh_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phien_ban_ctdt_hoc_phans
    ADD CONSTRAINT phien_ban_ctdt_hoc_phans_chuyen_nganh_id_foreign FOREIGN KEY (chuyen_nganh_id) REFERENCES public.chuyen_nganhs(id) ON DELETE SET NULL;


--
-- Name: phien_ban_ctdt_hoc_phans phien_ban_ctdt_hoc_phans_hoc_phan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phien_ban_ctdt_hoc_phans
    ADD CONSTRAINT phien_ban_ctdt_hoc_phans_hoc_phan_id_foreign FOREIGN KEY (hoc_phan_id) REFERENCES public.hoc_phans(id) ON DELETE CASCADE;


--
-- Name: phien_ban_ctdt_hoc_phans phien_ban_ctdt_hoc_phans_nhom_hoc_phan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phien_ban_ctdt_hoc_phans
    ADD CONSTRAINT phien_ban_ctdt_hoc_phans_nhom_hoc_phan_id_foreign FOREIGN KEY (nhom_hoc_phan_id) REFERENCES public.nhom_hoc_phans(id) ON DELETE SET NULL;


--
-- Name: phien_ban_ctdt_hoc_phans phien_ban_ctdt_hoc_phans_phien_ban_ctdt_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phien_ban_ctdt_hoc_phans
    ADD CONSTRAINT phien_ban_ctdt_hoc_phans_phien_ban_ctdt_id_foreign FOREIGN KEY (phien_ban_ctdt_id) REFERENCES public.phien_ban_ctdts(id) ON DELETE CASCADE;


--
-- Name: phien_ban_ctdts phien_ban_ctdts_chuong_trinh_dao_tao_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phien_ban_ctdts
    ADD CONSTRAINT phien_ban_ctdts_chuong_trinh_dao_tao_id_foreign FOREIGN KEY (chuong_trinh_dao_tao_id) REFERENCES public.chuong_trinh_dao_taos(id) ON DELETE CASCADE;


--
-- Name: phong_hocs phong_hocs_giang_duong_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.phong_hocs
    ADD CONSTRAINT phong_hocs_giang_duong_id_foreign FOREIGN KEY (giang_duong_id) REFERENCES public.giang_duongs(id) ON DELETE CASCADE;


--
-- Name: quan_lys quan_lys_don_vi_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quan_lys
    ADD CONSTRAINT quan_lys_don_vi_id_foreign FOREIGN KEY (don_vi_id) REFERENCES public.don_vis(id) ON DELETE SET NULL;


--
-- Name: quan_lys quan_lys_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quan_lys
    ADD CONSTRAINT quan_lys_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(username) ON DELETE CASCADE;


--
-- Name: role_permissions role_permissions_permission_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_permission_id_foreign FOREIGN KEY (permission_id) REFERENCES public.permissions(id) ON DELETE CASCADE;


--
-- Name: role_permissions role_permissions_role_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_role_id_foreign FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE CASCADE;


--
-- Name: sinh_vien_chuong_trinhs sinh_vien_chuong_trinhs_phien_ban_ctdt_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sinh_vien_chuong_trinhs
    ADD CONSTRAINT sinh_vien_chuong_trinhs_phien_ban_ctdt_id_foreign FOREIGN KEY (phien_ban_ctdt_id) REFERENCES public.phien_ban_ctdts(id) ON DELETE RESTRICT;


--
-- Name: sinh_vien_chuong_trinhs sinh_vien_chuong_trinhs_sinh_vien_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sinh_vien_chuong_trinhs
    ADD CONSTRAINT sinh_vien_chuong_trinhs_sinh_vien_id_foreign FOREIGN KEY (sinh_vien_id) REFERENCES public.sinh_viens(id) ON DELETE CASCADE;


--
-- Name: sinh_viens sinh_viens_don_vi_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sinh_viens
    ADD CONSTRAINT sinh_viens_don_vi_id_foreign FOREIGN KEY (don_vi_id) REFERENCES public.don_vis(id) ON DELETE SET NULL;


--
-- Name: sinh_viens sinh_viens_lop_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sinh_viens
    ADD CONSTRAINT sinh_viens_lop_id_foreign FOREIGN KEY (lop_id) REFERENCES public.lops(id) ON DELETE SET NULL;


--
-- Name: sinh_viens sinh_viens_nganh_dao_tao_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sinh_viens
    ADD CONSTRAINT sinh_viens_nganh_dao_tao_id_foreign FOREIGN KEY (nganh_dao_tao_id) REFERENCES public.nganh_dao_taos(id) ON DELETE SET NULL;


--
-- Name: sinh_viens sinh_viens_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sinh_viens
    ADD CONSTRAINT sinh_viens_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(username) ON DELETE CASCADE;


--
-- Name: student_grades student_grades_dang_ky_hoc_phan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.student_grades
    ADD CONSTRAINT student_grades_dang_ky_hoc_phan_id_foreign FOREIGN KEY (dang_ky_hoc_phan_id) REFERENCES public.dang_ky_hoc_phans(id) ON DELETE CASCADE;


--
-- Name: student_grades student_grades_giang_vien_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.student_grades
    ADD CONSTRAINT student_grades_giang_vien_id_foreign FOREIGN KEY (giang_vien_id) REFERENCES public.can_bos(id) ON DELETE SET NULL;


--
-- Name: student_grades student_grades_graded_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.student_grades
    ADD CONSTRAINT student_grades_graded_by_foreign FOREIGN KEY (graded_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: student_grades student_grades_hoc_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.student_grades
    ADD CONSTRAINT student_grades_hoc_ky_id_foreign FOREIGN KEY (hoc_ky_id) REFERENCES public.hoc_kys(id) ON DELETE CASCADE;


--
-- Name: student_grades student_grades_lop_hoc_phan_dang_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.student_grades
    ADD CONSTRAINT student_grades_lop_hoc_phan_dang_ky_id_foreign FOREIGN KEY (lop_hoc_phan_dang_ky_id) REFERENCES public.lop_hoc_phan_dang_kys(id) ON DELETE CASCADE;


--
-- Name: student_grades student_grades_lop_hoc_phan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.student_grades
    ADD CONSTRAINT student_grades_lop_hoc_phan_id_foreign FOREIGN KEY (lop_hoc_phan_id) REFERENCES public.lop_hoc_phans(id) ON DELETE CASCADE;


--
-- Name: student_grades student_grades_sinh_vien_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.student_grades
    ADD CONSTRAINT student_grades_sinh_vien_id_foreign FOREIGN KEY (sinh_vien_id) REFERENCES public.sinh_viens(id) ON DELETE CASCADE;


--
-- Name: thoi_khoa_bieus thoi_khoa_bieus_hoc_ky_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thoi_khoa_bieus
    ADD CONSTRAINT thoi_khoa_bieus_hoc_ky_id_foreign FOREIGN KEY (hoc_ky_id) REFERENCES public.hoc_kys(id) ON DELETE CASCADE;


--
-- Name: thoi_khoa_bieus thoi_khoa_bieus_lop_hoc_phan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thoi_khoa_bieus
    ADD CONSTRAINT thoi_khoa_bieus_lop_hoc_phan_id_foreign FOREIGN KEY (lop_hoc_phan_id) REFERENCES public.lop_hoc_phans(id) ON DELETE SET NULL;


--
-- Name: thoi_khoa_bieus thoi_khoa_bieus_phong_hoc_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.thoi_khoa_bieus
    ADD CONSTRAINT thoi_khoa_bieus_phong_hoc_id_foreign FOREIGN KEY (phong_hoc_id) REFERENCES public.phong_hocs(id) ON DELETE SET NULL;


--
-- Name: users users_role_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_id_foreign FOREIGN KEY (role_id) REFERENCES public.roles(id);


--
-- PostgreSQL database dump complete
--

\unrestrict 6ynrV7nSFJKosza93hcBDGxtlmMMzDwXy374RVUwdB5nimb74uPyANUq7PtcEgd

