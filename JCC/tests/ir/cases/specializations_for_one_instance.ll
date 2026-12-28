target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?k@?$S@PEAD@c_static_data@@2HB" = comdat any

@"?k@?$S@PEAD@c_static_data@@2HB" = weak_odr dso_local constant [4 x i8] c"\07\00\00\00", comdat, align 4

@"?g@c_spec_ctor@@3HA" = dso_local global i32 0, align 4

$"?s@?$S@PEAD@c_msp@@2HA" = comdat any

@"?s@?$S@PEAD@c_msp@@2HA" = weak_odr dso_local global [4 x i8] c"\08\00\00\00", comdat, align 4

$"?s@?$S@D@c_msp@@2HA" = comdat any

@"?s@?$S@D@c_msp@@2HA" = weak_odr dso_local global [4 x i8] c"\12\00\00\00", comdat, align 4

define dso_local i32 @"??$t@H@?$S@PEAD@c_primary@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  ret i32 7
}

define dso_local i32 @"?run@c_primary@@YAHXZ"() {
L0:
  %v23 = alloca [1 x i8], align 1
  %v24 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$t@H@?$S@PEAD@c_primary@@QEAAHH@Z"(ptr %v23, i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$t@H@?$S@PEAH@c_primary@@QEAAHH@Z"(ptr %v24, i32 1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$t@D@?$S@PEAD@c_primary@@QEAAHD@Z"(ptr %v23, i8 99)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"??$t@H@?$S@PEAD@c_partial@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  ret i32 7
}

define dso_local i32 @"?run@c_partial@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$t@H@?$S@PEAD@c_partial@@QEAAHH@Z"(ptr %v40, i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$t@H@?$S@PEAH@c_partial@@QEAAHH@Z"(ptr %v41, i32 1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$t@D@?$S@PEAD@c_partial@@QEAAHD@Z"(ptr %v40, i8 99)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"??$t@H@?$S@AEAD@c_partial_cls_ref@@SAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?run@c_partial_cls_ref@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$t@H@?$S@AEAD@c_partial_cls_ref@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$t@D@?$S@AEAD@c_partial_cls_ref@@SAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@c_tmpl@@YAHXZ"() {
L0:
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$t@H@?$S@PEAD@c_tmpl@@QEAAHH@Z"(ptr %v76, i32 1)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$t@H@?$S@PEAH@c_tmpl@@QEAAHH@Z"(ptr %v77, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@c_tmpl_only_partial@@YAHXZ"() {
L0:
  %v95 = alloca [1 x i8], align 1
  %v96 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$t@H@?$S@PEAD@c_tmpl_only_partial@@QEAAHH@Z"(ptr %v95, i32 1)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$t@H@?$S@PEAH@c_tmpl_only_partial@@QEAAHH@Z"(ptr %v96, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"??$t@H@?$S@PEAD@c_full_member_template@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  ret i32 7
}

define dso_local i32 @"?run@c_full_member_template@@YAHXZ"() {
L0:
  %v112 = alloca [1 x i8], align 1
  %v113 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$t@H@?$S@PEAD@c_full_member_template@@QEAAHH@Z"(ptr %v112, i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$t@H@?$S@PEAH@c_full_member_template@@QEAAHH@Z"(ptr %v113, i32 1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$t@D@?$S@PEAD@c_full_member_template@@QEAAHD@Z"(ptr %v112, i8 99)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?f@?$S@PEAD@c_static_member_fn@@SAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?run@c_static_member_fn@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@?$S@PEAD@c_static_member_fn@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?f@?$S@PEAH@c_static_member_fn@@SAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@c_static_data@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 7, 10
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@c_nested_class@@YAHXZ"() {
L0:
  %v158 = alloca [1 x i8], align 1
  %v159 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@N@?$S@PEAD@c_nested_class@@QEAAHXZ"(ptr %v158)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?f@N@?$S@PEAH@c_nested_class@@QEAAHXZ"(ptr %v159)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@c_nested_class_primary@@YAHXZ"() {
L0:
  %v172 = alloca [1 x i8], align 1
  %v173 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@N@?$S@D@c_nested_class_primary@@QEAAHXZ"(ptr %v172)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?f@N@?$S@H@c_nested_class_primary@@QEAAHXZ"(ptr %v173)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?f@N@?$S@PEAD@c_nested_member@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

define dso_local i32 @"?run@c_nested_member@@YAHXZ"() {
L0:
  %v192 = alloca [1 x i8], align 1
  %v193 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@N@?$S@PEAD@c_nested_member@@QEAAHXZ"(ptr %v192)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?f@N@?$S@PEAH@c_nested_member@@QEAAHXZ"(ptr %v193)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"??B?$S@PEAD@c_conversion@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

define dso_local i32 @"?run@c_conversion@@YAHXZ"() {
L0:
  %v206 = alloca [1 x i8], align 1
  %v207 = alloca [1 x i8], align 1
  %t0 = call i32 @"??B?$S@PEAD@c_conversion@@QEAAHXZ"(ptr %v206)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??B?$S@PEAH@c_conversion@@QEAAHXZ"(ptr %v207)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"??R?$S@PEAD@c_operator@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

define dso_local i32 @"?run@c_operator@@YAHXZ"() {
L0:
  %v220 = alloca [1 x i8], align 1
  %v221 = alloca [1 x i8], align 1
  %t0 = call i32 @"??R?$S@PEAD@c_operator@@QEAAHXZ"(ptr %v220)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??R?$S@PEAH@c_operator@@QEAAHXZ"(ptr %v221)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@c_static_template_var@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k@H@?$S@PEAD@c_static_template_var@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$k@H@?$S@PEAH@c_static_template_var@@SAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@c_data_in_spec_class@@YAHXZ"() {
L0:
  %v257 = alloca [8 x i8], align 4
  %v258 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v257, i8 0, i64 8, i1 false)
  store i32 1, ptr %v257, align 4
  %t0 = getelementptr inbounds i8, ptr %v257, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v258, i8 0, i64 4, i1 false)
  store i32 3, ptr %v258, align 4
  %t1 = call i32 @"?f@N@?$S@D@c_data_in_spec_class@@QEAAHXZ"(ptr %v257)
  %t2 = mul nsw i32 %t1, 100
  %t3 = call i32 @"?f@N@?$S@H@c_data_in_spec_class@@QEAAHXZ"(ptr %v258)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = add nsw i32 %t5, 5
  %t7 = trunc i64 8 to i32
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?f@N@?$S@D@c_spec_outofline@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

define dso_local i32 @"?run@c_spec_outofline@@YAHXZ"() {
L0:
  %v272 = alloca [1 x i8], align 1
  %v273 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@N@?$S@D@c_spec_outofline@@QEAAHXZ"(ptr %v272)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?f@N@?$S@H@c_spec_outofline@@QEAAHXZ"(ptr %v273)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@c_spec_ctor@@YAHXZ"() {
L0:
  %v289 = alloca [1 x i8], align 1
  %v290 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0N@?$S@D@c_spec_ctor@@QEAA@XZ"(ptr %v289)
  %t1 = call ptr @"??0N@?$S@H@c_spec_ctor@@QEAA@XZ"(ptr %v290)
  call void @"??1N@?$S@H@c_spec_ctor@@QEAA@XZ"(ptr %v290)
  call void @"??1N@?$S@D@c_spec_ctor@@QEAA@XZ"(ptr %v289)
  %t2 = load i32, ptr @"?g@c_spec_ctor@@3HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?f@N@?$S@PEAD@c_nm_plain@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

define dso_local i32 @"?run@c_nm_plain@@YAHXZ"() {
L0:
  %v303 = alloca [1 x i8], align 1
  %v304 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@N@?$S@PEAD@c_nm_plain@@QEAAHXZ"(ptr %v303)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?f@N@?$S@PEAH@c_nm_plain@@QEAAHXZ"(ptr %v304)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?f@?$S@PEAD@c_msp@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

define dso_local i32 @"??B?$S@PEAD@c_msp@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

define dso_local ptr @"??0?$S@PEAD@c_msp@@QEAA@H@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v388 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v388, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local i32 @"?q@N@?$S@D@c_msp@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 19
}

define dso_local i32 @"?run@c_msp@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v400 = alloca [4 x i8], align 4
  %v401 = alloca [4 x i8], align 4
  %v402 = alloca [1 x i8], align 1
  %v403 = alloca [1 x i8], align 1
  %v404 = alloca [4 x i8], align 4
  %v405 = alloca [1 x i8], align 1
  %v406 = alloca i32, align 4
  %v407 = alloca [24 x i32], align 4
  %v408 = alloca i32, align 4
  %t0 = call ptr @"??0?$S@PEAD@c_msp@@QEAA@XZ"(ptr %v400)
  %t1 = call ptr @"??0?$S@PEAH@c_msp@@QEAA@XZ"(ptr %v401)
  %t2 = call ptr @"??0?$S@PEAD@c_msp@@QEAA@H@Z"(ptr %v404, i32 1)
  store i32 0, ptr %v406, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v407, i8 0, i64 96, i1 false)
  %t3 = call i32 @"??$t@H@?$S@PEAD@c_msp@@QEAAHH@Z"(ptr %v400, i32 1)
  store i32 %t3, ptr %v407, align 4
  %t4 = getelementptr inbounds i8, ptr %v407, i64 4
  %t5 = call i32 @"??$k@$02@?$S@PEAD@c_msp@@QEAAHXZ"(ptr %v400)
  store i32 %t5, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %v407, i64 8
  %t7 = load i32, ptr @"?s@?$S@PEAD@c_msp@@2HA", align 4
  store i32 %t7, ptr %t6, align 4
  %t8 = getelementptr inbounds i8, ptr %v407, i64 12
  %t9 = load i32, ptr @"??$v@H@?$S@PEAD@c_msp@@2HA", align 4
  store i32 %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v407, i64 16
  %t11 = call i32 @"?f@?$S@PEAD@c_msp@@QEAAHXZ"(ptr %v400)
  store i32 %t11, ptr %t10, align 4
  %t12 = getelementptr inbounds i8, ptr %v407, i64 20
  %t13 = call i32 @"??B?$S@PEAD@c_msp@@QEAAHXZ"(ptr %v400)
  store i32 %t13, ptr %t12, align 4
  %t14 = getelementptr inbounds i8, ptr %v407, i64 24
  %t15 = load i32, ptr %v404, align 4
  store i32 %t15, ptr %t14, align 4
  %t16 = getelementptr inbounds i8, ptr %v407, i64 28
  %t17 = call i32 @"??$t@H@?$S@PEAH@c_msp@@QEAAHH@Z"(ptr %v401, i32 1)
  store i32 %t17, ptr %t16, align 4
  %t18 = getelementptr inbounds i8, ptr %v407, i64 32
  %t19 = call i32 @"??$k@$02@?$S@PEAH@c_msp@@QEAAHXZ"(ptr %v401)
  store i32 %t19, ptr %t18, align 4
  %t20 = getelementptr inbounds i8, ptr %v407, i64 36
  %t21 = load i32, ptr @"?s@?$S@PEAH@c_msp@@2HA", align 4
  store i32 %t21, ptr %t20, align 4
  %t22 = getelementptr inbounds i8, ptr %v407, i64 40
  %t23 = load i32, ptr @"??$v@H@?$S@PEAH@c_msp@@2HA", align 4
  store i32 %t23, ptr %t22, align 4
  %t24 = getelementptr inbounds i8, ptr %v407, i64 44
  %t25 = call i32 @"?f@?$S@PEAH@c_msp@@QEAAHXZ"(ptr %v401)
  store i32 %t25, ptr %t24, align 4
  %t26 = getelementptr inbounds i8, ptr %v407, i64 48
  %t27 = call i32 @"??B?$S@PEAH@c_msp@@QEAAHXZ"(ptr %v401)
  store i32 %t27, ptr %t26, align 4
  %t28 = getelementptr inbounds i8, ptr %v407, i64 52
  %t29 = call i32 @"??$t@H@?$S@D@c_msp@@QEAAHH@Z"(ptr %v402, i32 1)
  store i32 %t29, ptr %t28, align 4
  %t30 = getelementptr inbounds i8, ptr %v407, i64 56
  %t31 = call i32 @"??$k@$02@?$S@D@c_msp@@QEAAHXZ"(ptr %v402)
  store i32 %t31, ptr %t30, align 4
  %t32 = getelementptr inbounds i8, ptr %v407, i64 60
  %t33 = load i32, ptr @"?s@?$S@D@c_msp@@2HA", align 4
  store i32 %t33, ptr %t32, align 4
  %t34 = getelementptr inbounds i8, ptr %v407, i64 64
  %t35 = load i32, ptr @"??$v@H@?$S@D@c_msp@@2HA", align 4
  store i32 %t35, ptr %t34, align 4
  %t36 = getelementptr inbounds i8, ptr %v407, i64 68
  %t37 = call i32 @"?f@?$S@D@c_msp@@QEAAHXZ"(ptr %v402)
  store i32 %t37, ptr %t36, align 4
  %t38 = getelementptr inbounds i8, ptr %v407, i64 72
  %t39 = call i32 @"?q@N@?$S@D@c_msp@@QEAAHXZ"(ptr %v405)
  store i32 %t39, ptr %t38, align 4
  %t40 = getelementptr inbounds i8, ptr %v407, i64 76
  %t41 = call i32 @"??$w@H@N@?$S@D@c_msp@@QEAAHH@Z"(ptr %v405, i32 1)
  store i32 %t41, ptr %t40, align 4
  %t42 = getelementptr inbounds i8, ptr %v407, i64 80
  %t43 = call i32 @"??$t@H@?$S@H@c_msp@@QEAAHH@Z"(ptr %v403, i32 1)
  store i32 %t43, ptr %t42, align 4
  %t44 = getelementptr inbounds i8, ptr %v407, i64 84
  %t45 = load i32, ptr @"?s@?$S@H@c_msp@@2HA", align 4
  store i32 %t45, ptr %t44, align 4
  %t46 = getelementptr inbounds i8, ptr %v407, i64 88
  %t47 = call i32 @"?f@?$S@H@c_msp@@QEAAHXZ"(ptr %v403)
  store i32 %t47, ptr %t46, align 4
  %t48 = getelementptr inbounds i8, ptr %v407, i64 92
  %t49 = call i32 @"?g@?$R@H@?$S@PEAH@c_msp@@QEAAHXZ"(ptr %m0)
  store i32 %t49, ptr %t48, align 4
  store ptr %v407, ptr %m1, align 8
  %t50 = getelementptr inbounds i8, ptr %v407, i64 96
  store ptr %t50, ptr %m2, align 8
  br label %L1
L1:
  %t51 = load ptr, ptr %m1, align 8
  %t52 = load ptr, ptr %m2, align 8
  %t53 = icmp ne ptr %t51, %t52
  br i1 %t53, label %L2, label %L4
L2:
  %t54 = load ptr, ptr %m1, align 8
  %t55 = load i32, ptr %t54, align 4
  store i32 %t55, ptr %v408, align 4
  %t56 = load i32, ptr %v408, align 4
  %t57 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t56)
  br label %L3
L3:
  %t58 = load ptr, ptr %m1, align 8
  %t59 = getelementptr inbounds i8, ptr %t58, i64 4
  store ptr %t59, ptr %m1, align 8
  br label %L1
L4:
  %t60 = load i32, ptr %v406, align 4
  call void @"??1?$S@PEAD@c_msp@@QEAA@XZ"(ptr %v404)
  call void @"??1?$S@PEAH@c_msp@@QEAA@XZ"(ptr %v401)
  call void @"??1?$S@PEAD@c_msp@@QEAA@XZ"(ptr %v400)
  ret i32 %t60
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v410 = alloca i32, align 4
  store i32 0, ptr %v410, align 4
  %t0 = load i32, ptr %v410, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@c_primary@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v410, align 4
  %t4 = load i32, ptr %v410, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@c_partial@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v410, align 4
  %t8 = load i32, ptr %v410, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@c_partial_cls_ref@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v410, align 4
  %t12 = load i32, ptr %v410, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@c_tmpl@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v410, align 4
  %t16 = load i32, ptr %v410, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@c_tmpl_only_partial@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v410, align 4
  %t20 = load i32, ptr %v410, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@c_full_member_template@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v410, align 4
  %t24 = load i32, ptr %v410, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@c_static_member_fn@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v410, align 4
  %t28 = load i32, ptr %v410, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@c_static_data@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v410, align 4
  %t32 = load i32, ptr %v410, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@c_nested_class@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v410, align 4
  %t36 = load i32, ptr %v410, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@c_nested_class_primary@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v410, align 4
  %t40 = load i32, ptr %v410, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@c_nested_member@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v410, align 4
  %t44 = load i32, ptr %v410, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?run@c_conversion@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v410, align 4
  %t48 = load i32, ptr %v410, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@c_operator@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v410, align 4
  %t52 = load i32, ptr %v410, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?run@c_static_template_var@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v410, align 4
  %t56 = load i32, ptr %v410, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@c_data_in_spec_class@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v410, align 4
  %t60 = load i32, ptr %v410, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?run@c_spec_outofline@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v410, align 4
  %t64 = load i32, ptr %v410, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?run@c_spec_ctor@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v410, align 4
  %t68 = load i32, ptr %v410, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?run@c_nm_plain@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v410, align 4
  %t72 = load i32, ptr %v410, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?run@c_msp@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v410, align 4
  %t76 = load i32, ptr %v410, align 4
  %t77 = urem i32 %t76, 1000000007
  ret i32 %t77
}

define linkonce_odr dso_local i32 @"??$t@H@?$S@PEAH@c_primary@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  ret i32 2
}

$"??$t@H@?$S@PEAH@c_primary@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@D@?$S@PEAD@c_primary@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v17, align 1
  ret i32 2
}

$"??$t@D@?$S@PEAD@c_primary@@QEAAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@PEAH@c_partial@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  ret i32 2
}

$"??$t@H@?$S@PEAH@c_partial@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@D@?$S@PEAD@c_partial@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v34, align 1
  ret i32 2
}

$"??$t@D@?$S@PEAD@c_partial@@QEAAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@D@?$S@AEAD@c_partial_cls_ref@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$t@D@?$S@AEAD@c_partial_cls_ref@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@PEAD@c_tmpl@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v72, align 4
  ret i32 7
}

$"??$t@H@?$S@PEAD@c_tmpl@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@PEAH@c_tmpl@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v68, align 4
  ret i32 2
}

$"??$t@H@?$S@PEAH@c_tmpl@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@PEAD@c_tmpl_only_partial@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v91 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v91, align 4
  ret i32 7
}

$"??$t@H@?$S@PEAD@c_tmpl_only_partial@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@PEAH@c_tmpl_only_partial@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v87 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v87, align 4
  ret i32 2
}

$"??$t@H@?$S@PEAH@c_tmpl_only_partial@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@PEAH@c_full_member_template@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v106 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v106, align 4
  ret i32 2
}

$"??$t@H@?$S@PEAH@c_full_member_template@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@D@?$S@PEAD@c_full_member_template@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v106 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v106, align 1
  ret i32 2
}

$"??$t@D@?$S@PEAD@c_full_member_template@@QEAAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$S@PEAH@c_static_member_fn@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?f@?$S@PEAH@c_static_member_fn@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@PEAD@c_nested_class@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?f@N@?$S@PEAD@c_nested_class@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@PEAH@c_nested_class@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@N@?$S@PEAH@c_nested_class@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@D@c_nested_class_primary@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?f@N@?$S@D@c_nested_class_primary@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@H@c_nested_class_primary@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@N@?$S@H@c_nested_class_primary@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@PEAH@c_nested_member@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@N@?$S@PEAH@c_nested_member@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$S@PEAH@c_conversion@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"??B?$S@PEAH@c_conversion@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$S@PEAH@c_operator@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"??R?$S@PEAH@c_operator@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@?$S@PEAD@c_static_template_var@@SAHXZ"() comdat {
L0:
  ret i32 7
}

$"??$k@H@?$S@PEAD@c_static_template_var@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@?$S@PEAH@c_static_template_var@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$k@H@?$S@PEAH@c_static_template_var@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@D@c_data_in_spec_class@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  %t6 = add nsw i32 %t5, 5
  ret i32 %t6
}

$"?f@N@?$S@D@c_data_in_spec_class@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@H@c_data_in_spec_class@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?f@N@?$S@H@c_data_in_spec_class@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@H@c_spec_outofline@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@N@?$S@H@c_spec_outofline@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0N@?$S@D@c_spec_ctor@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?g@c_spec_ctor@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 3
  store i32 %t4, ptr @"?g@c_spec_ctor@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0N@?$S@D@c_spec_ctor@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0N@?$S@H@c_spec_ctor@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?g@c_spec_ctor@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?g@c_spec_ctor@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0N@?$S@H@c_spec_ctor@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1N@?$S@H@c_spec_ctor@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?g@c_spec_ctor@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?g@c_spec_ctor@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1N@?$S@H@c_spec_ctor@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1N@?$S@D@c_spec_ctor@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?g@c_spec_ctor@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 4
  store i32 %t2, ptr @"?g@c_spec_ctor@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1N@?$S@D@c_spec_ctor@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@PEAH@c_nm_plain@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@N@?$S@PEAH@c_nm_plain@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$S@PEAD@c_msp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$S@PEAD@c_msp@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$S@PEAH@c_msp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$S@PEAH@c_msp@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@PEAD@c_msp@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v376 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v376, align 4
  ret i32 7
}

$"??$t@H@?$S@PEAD@c_msp@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@$02@?$S@PEAD@c_msp@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul nsw i32 3, 2
  ret i32 %t0
}

$"??$k@$02@?$S@PEAD@c_msp@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@PEAH@c_msp@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v345 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v345, align 4
  ret i32 2
}

$"??$t@H@?$S@PEAH@c_msp@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@$02@?$S@PEAH@c_msp@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = add nsw i32 3, 1
  ret i32 %t0
}

$"??$k@$02@?$S@PEAH@c_msp@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$S@PEAH@c_msp@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@?$S@PEAH@c_msp@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$S@PEAH@c_msp@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??B?$S@PEAH@c_msp@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@D@c_msp@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v391 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v391, align 4
  ret i32 17
}

$"??$t@H@?$S@D@c_msp@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@$02@?$S@D@c_msp@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??$k@$02@?$S@D@c_msp@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$S@D@c_msp@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@?$S@D@c_msp@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$w@H@N@?$S@D@c_msp@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v320 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v320, align 4
  ret i32 1
}

$"??$w@H@N@?$S@D@c_msp@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@H@c_msp@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v313 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v313, align 4
  ret i32 1
}

$"??$t@H@?$S@H@c_msp@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$S@H@c_msp@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@?$S@H@c_msp@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$R@H@?$S@PEAH@c_msp@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?g@?$R@H@?$S@PEAH@c_msp@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1?$S@PEAD@c_msp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$S@PEAD@c_msp@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$S@PEAH@c_msp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$S@PEAH@c_msp@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

$"??$v@H@?$S@PEAD@c_msp@@2HA" = comdat any

@"??$v@H@?$S@PEAD@c_msp@@2HA" = linkonce_odr dso_local global [4 x i8] c"\09\00\00\00", comdat, align 4

$"?s@?$S@PEAH@c_msp@@2HA" = comdat any

@"?s@?$S@PEAH@c_msp@@2HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"??$v@H@?$S@PEAH@c_msp@@2HA" = comdat any

@"??$v@H@?$S@PEAH@c_msp@@2HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"??$v@H@?$S@D@c_msp@@2HA" = comdat any

@"??$v@H@?$S@D@c_msp@@2HA" = linkonce_odr dso_local global [4 x i8] c"\0B\00\00\00", comdat, align 4

$"?s@?$S@H@c_msp@@2HA" = comdat any

@"?s@?$S@H@c_msp@@2HA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

