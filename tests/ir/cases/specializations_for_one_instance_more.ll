target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?w@N@?$S@D@c_memclass2_out_of_line@@2HA" = dso_local global [4 x i8] c"\1E\00\00\00", align 4

$"?v@N@?$S@H@c_memclass2_out_of_line@@2HA" = comdat any

@"?v@N@?$S@H@c_memclass2_out_of_line@@2HA" = weak_odr dso_local global [4 x i8] c"(\00\00\00", comdat, align 4

$"?v@?$S@D@c_memvar@@2HB" = comdat any

@"?v@?$S@D@c_memvar@@2HB" = weak_odr dso_local constant [4 x i8] c"\03\00\00\00", comdat, align 4

$"?v@?$S@J@c_memvar@@2HB" = comdat any

@"?v@?$S@J@c_memvar@@2HB" = weak_odr dso_local constant [4 x i8] c"\04\00\00\00", comdat, align 4

define dso_local i32 @"??$t@H@?$S@PEAD@c_memtmpl@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  ret i32 2
}

define dso_local i32 @"??$t@D@?$S@J@c_memtmpl@@QEAAHD@Z"(ptr %this, i8 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v30, align 1
  ret i32 4
}

define dso_local i32 @"??$st@H@?$S@H@c_memtmpl@@SAHH@Z"(i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  ret i32 6
}

define dso_local i32 @"?run@c_memtmpl@@YAHXZ"() {
L0:
  %v35 = alloca [1 x i8], align 1
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$t@H@?$S@PEAD@c_memtmpl@@QEAAHH@Z"(ptr %v35, i32 1)
  %t1 = mul nsw i32 %t0, 100000
  %t2 = call i32 @"??$t@D@?$S@PEAD@c_memtmpl@@QEAAHD@Z"(ptr %v35, i8 97)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$t@H@?$S@J@c_memtmpl@@QEAAHH@Z"(ptr %v36, i32 1)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$t@D@?$S@J@c_memtmpl@@QEAAHD@Z"(ptr %v36, i8 97)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$t@H@?$S@H@c_memtmpl@@QEAAHH@Z"(ptr %v37, i32 1)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$st@H@?$S@H@c_memtmpl@@SAHH@Z"(i32 1)
  %t15 = call i32 @"??$st@H@?$S@D@c_memtmpl@@SAHH@Z"(i32 1)
  %t16 = mul nsw i32 %t14, %t15
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define dso_local i32 @"?f@N@?$S@J@c_memclass@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

define dso_local i32 @"?run@c_memclass@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %t0 = call i32 @"?g@?$S@D@c_memclass@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"?g@?$S@H@c_memclass@@QEAAHXZ"(ptr %m1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?g@?$S@J@c_memclass@@QEAAHXZ"(ptr %m2)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?f@N@?$S@D@c_memclass2_out_of_line@@SAHXZ"() {
L0:
  ret i32 2
}

define dso_local i32 @"?f@N@?$S@H@c_memclass2_out_of_line@@SAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?run@c_memclass2_out_of_line@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@N@?$S@D@c_memclass2_out_of_line@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load i32, ptr @"?w@N@?$S@D@c_memclass2_out_of_line@@2HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?v@N@?$S@H@c_memclass2_out_of_line@@2HA", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?f@N@?$S@H@c_memclass2_out_of_line@@SAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?f@N@?$S@J@c_memclass2_out_of_line@@SAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i32, ptr @"?v@N@?$S@J@c_memclass2_out_of_line@@2HA", align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@c_memvar@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 3, 1000
  %t1 = mul nsw i32 2, 100
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 4, 10
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 %t4, 1
  ret i32 %t5
}

define dso_local i32 @"??$t@H@?$S@PEAD@c_partial@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v112 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v112, align 4
  ret i32 3
}

define dso_local i32 @"?f@N@?$S@PEAJ@c_partial@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

define dso_local i32 @"?run@c_partial@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$t@H@?$S@PEAD@c_partial@@QEAAHH@Z"(ptr %m0, i32 1)
  %t1 = mul nsw i32 %t0, 100000
  %t2 = call i32 @"??$t@H@?$S@PEAH@c_partial@@QEAAHH@Z"(ptr %m1, i32 1)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$t@H@?$S@D@c_partial@@QEAAHH@Z"(ptr %m2, i32 1)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?f@N@?$S@PEAH@c_partial@@QEAAHXZ"(ptr %m3)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?f@N@?$S@PEAJ@c_partial@@QEAAHXZ"(ptr %m4)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?f@N@?$S@PEAD@c_partial@@QEAAHXZ"(ptr %m5)
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@c_memenum@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 3, 10
  %t1 = add nsw i32 %t0, 4
  ret i32 %t1
}

define dso_local i32 @"?run@c_memclasstmpl@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 2, 1000
  %t1 = mul nsw i32 3, 100
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 4, 10
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 %t4, 1
  ret i32 %t5
}

define dso_local i32 @"?fa@c_surr@@YAHH@Z"(i32 %a0) {
L0:
  %v158 = alloca i32, align 4
  store i32 %a0, ptr %v158, align 4
  ret i32 1
}

define dso_local i32 @"?fb@c_surr@@YAHN@Z"(double %a0) {
L0:
  %v160 = alloca double, align 8
  store double %a0, ptr %v160, align 8
  ret i32 2
}

define dso_local i32 @"?run@c_surr@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v169 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BF@c_surr@@QEBAP6AHH@ZXZ"(ptr %v169)
  %t1 = call i32 %t0(i32 1)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = call ptr @"??BF@c_surr@@QEBAP6AHN@ZXZ"(ptr %v169)
  %t4 = call i32 %t3(double 0x3FF0000000000000)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  %t7 = call ptr @"??BF@c_surr@@QEBAP6AHH@ZXZ"(ptr %v169)
  %t8 = sext i8 97 to i32
  %t9 = call i32 %t7(i32 %t8)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t6, %t10
  %t12 = call ptr @"??BF@c_surr@@QEBAP6AHN@ZXZ"(ptr %m0)
  %t13 = call i32 %t12(double 0x4000000000000000)
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define dso_local i32 @"?fa@c_surr_qual@@YAHH@Z"(i32 %a0) {
L0:
  %v176 = alloca i32, align 4
  store i32 %a0, ptr %v176, align 4
  ret i32 1
}

define dso_local i32 @"?fb@c_surr_qual@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v178 = alloca i32, align 4
  %v179 = alloca i32, align 4
  store i32 %a0, ptr %v178, align 4
  store i32 %a1, ptr %v179, align 4
  ret i32 2
}

define dso_local i32 @"?run@c_surr_qual@@YAHXZ"() {
L0:
  %v187 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BF@c_surr_qual@@QEAAP6AHH@ZXZ"(ptr %v187)
  %t1 = call i32 %t0(i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call ptr @"??BF@c_surr_qual@@QEBAA6AHHH@ZXZ"(ptr %v187)
  %t4 = call i32 %t3(i32 1, i32 2)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?g@c_set@@YAHN@Z"(double %a0) {
L0:
  %v189 = alloca double, align 8
  store double %a0, ptr %v189, align 8
  ret i32 1
}

define dso_local i32 @"?g@c_set@@YAHDH@Z"(i8 %a0, i32 %a1) {
L0:
  %v195 = alloca i8, align 1
  %v196 = alloca i32, align 4
  store i8 %a0, ptr %v195, align 1
  store i32 %a1, ptr %v196, align 4
  ret i32 3
}

define dso_local i32 @"?run@c_set@@YAHXZ"() {
L0:
  %v213 = alloca [4 x i8], align 4
  %v214 = alloca [4 x i8], align 4
  %v215 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C@c_set@@QEAA@P6AHH@Z@Z"(ptr %v213, ptr @"??$g@H@c_set@@YAHH@Z")
  %t1 = call ptr @"??0D@c_set@@QEAA@P6AHN@Z@Z"(ptr %v214, ptr @"?g@c_set@@YAHN@Z")
  %t2 = call ptr @"??0C@c_set@@QEAA@P6AHH@Z@Z"(ptr %v215, ptr @"??$g@H@c_set@@YAHH@Z")
  %t3 = load i32, ptr %v213, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr %v214, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v215, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@c_deeper@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@M@N@?$S@D@c_deeper@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?f@M@N@?$S@H@c_deeper@@QEAAHXZ"(ptr %m1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?f@M@N@?$S@J@c_deeper@@QEAAHXZ"(ptr %m2)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v236 = alloca i32, align 4
  store i32 0, ptr %v236, align 4
  %t0 = load i32, ptr %v236, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@c_memtmpl@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v236, align 4
  %t4 = load i32, ptr %v236, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@c_memclass@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v236, align 4
  %t8 = load i32, ptr %v236, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@c_memclass2_out_of_line@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v236, align 4
  %t12 = load i32, ptr %v236, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@c_memvar@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v236, align 4
  %t16 = load i32, ptr %v236, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@c_partial@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v236, align 4
  %t20 = load i32, ptr %v236, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@c_memenum@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v236, align 4
  %t24 = load i32, ptr %v236, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@c_memclasstmpl@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v236, align 4
  %t28 = load i32, ptr %v236, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@c_surr@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v236, align 4
  %t32 = load i32, ptr %v236, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@c_surr_qual@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v236, align 4
  %t36 = load i32, ptr %v236, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@c_set@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v236, align 4
  %t40 = load i32, ptr %v236, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@c_deeper@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v236, align 4
  %t44 = load i32, ptr %v236, align 4
  %t45 = urem i32 %t44, 1000000007
  ret i32 %t45
}

define linkonce_odr dso_local i32 @"??$t@D@?$S@PEAD@c_memtmpl@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v17, align 1
  ret i32 1
}

$"??$t@D@?$S@PEAD@c_memtmpl@@QEAAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@J@c_memtmpl@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  ret i32 3
}

$"??$t@H@?$S@J@c_memtmpl@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@H@c_memtmpl@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  ret i32 1
}

$"??$t@H@?$S@H@c_memtmpl@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$st@H@?$S@D@c_memtmpl@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  ret i32 5
}

$"??$st@H@?$S@D@c_memtmpl@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$S@D@c_memclass@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [7 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 7, i1 false)
  %t0 = call i32 @"?f@N@?$S@D@c_memclass@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = trunc i64 7 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?g@?$S@D@c_memclass@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$S@H@c_memclass@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?f@N@?$S@H@c_memclass@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?g@?$S@H@c_memclass@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$S@J@c_memclass@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?f@N@?$S@J@c_memclass@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?g@?$S@J@c_memclass@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@J@c_memclass2_out_of_line@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?f@N@?$S@J@c_memclass2_out_of_line@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@PEAH@c_partial@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v106 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v106, align 4
  ret i32 2
}

$"??$t@H@?$S@PEAH@c_partial@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@?$S@D@c_partial@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v96, align 4
  ret i32 1
}

$"??$t@H@?$S@D@c_partial@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@PEAH@c_partial@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?f@N@?$S@PEAH@c_partial@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@PEAD@c_partial@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@N@?$S@PEAD@c_partial@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BF@c_surr@@QEBAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?fa@c_surr@@YAHH@Z"
}

$"??BF@c_surr@@QEBAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BF@c_surr@@QEBAP6AHN@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?fb@c_surr@@YAHN@Z"
}

$"??BF@c_surr@@QEBAP6AHN@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BF@c_surr_qual@@QEAAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?fa@c_surr_qual@@YAHH@Z"
}

$"??BF@c_surr_qual@@QEAAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BF@c_surr_qual@@QEBAA6AHHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?fb@c_surr_qual@@YAHHH@Z"
}

$"??BF@c_surr_qual@@QEBAA6AHHH@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@c_set@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v192 = alloca i32, align 4
  store i32 %a0, ptr %v192, align 4
  ret i32 2
}

$"??$g@H@c_set@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@c_set@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v202 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v202, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v202, align 8
  %t3 = call i32 %t2(i32 1)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C@c_set@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@c_set@@QEAA@P6AHN@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v208 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v208, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v208, align 8
  %t3 = sitofp i32 1 to double
  %t4 = call i32 %t2(double %t3)
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D@c_set@@QEAA@P6AHN@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@M@N@?$S@D@c_deeper@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@M@N@?$S@D@c_deeper@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@M@N@?$S@H@c_deeper@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@M@N@?$S@H@c_deeper@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@M@N@?$S@J@c_deeper@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@M@N@?$S@J@c_deeper@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@D@c_memclass@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@N@?$S@D@c_memclass@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@H@c_memclass@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@N@?$S@H@c_memclass@@QEAAHXZ" = comdat any

$"?v@N@?$S@J@c_memclass2_out_of_line@@2HA" = comdat any

@"?v@N@?$S@J@c_memclass2_out_of_line@@2HA" = linkonce_odr dso_local global [4 x i8] c"\0A\00\00\00", comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

