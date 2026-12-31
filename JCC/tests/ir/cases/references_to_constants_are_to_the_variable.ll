target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?early@n2@@YAHXZ"()
  store i32 %t0, ptr @"?e@n2@@3HA", align 4
  ret void
}

@"?e@n2@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?x@B@n2@@2HB" = dso_local constant i32 8, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @"?ext@n2@@YAHXZ"()
  store i32 %t0, ptr @"?y@B@n2@@2HB", align 4
  ret void
}

@"?y@B@n2@@2HB" = dso_local global [4 x i8] zeroinitializer, align 4

$"?ic@n3@@3HB" = comdat any

@"?ic@n3@@3HB" = linkonce_odr dso_local constant i32 4, comdat, align 4

@"?q@S@n3@@2HB" = dso_local constant i32 7, align 4

define dso_local zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr %a0, ptr %a1) {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load ptr, ptr %v45, align 8
  %t2 = icmp eq ptr %t0, %t1
  ret i1 %t2
}

define dso_local zeroext i1 @"?isd@n0@@YA_NAEBNPEBN@Z"(ptr %a0, ptr %a1) {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load ptr, ptr %v48, align 8
  %t2 = icmp eq ptr %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v47, align 8
  %t4 = load double, ptr %t3, align 8
  %t5 = sitofp i32 7 to double
  %t6 = fcmp oeq double %t4, %t5
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  ret i1 %t7
}

define internal zeroext i1 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = icmp eq ptr %t0, @"??$vt@H@n0@@3HB"
  ret i1 %t1
}

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v54 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v54, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr @"??$vt@H@n0@@3HB", ptr @"??$vt@H@n0@@3HB")
  %t1 = call zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr @"??$vc@H@n0@@3HB", ptr @"??$vc@H@n0@@3HB")
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 2, %t2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr @"??$ve@H@n0@@3HB", ptr @"??$ve@H@n0@@3HB")
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 4, %t7
  %t9 = add nsw i32 %t5, %t8
  %t10 = call zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr @"??$vm@H@n0@@3HA", ptr @"??$vm@H@n0@@3HA")
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 8, %t11
  %t13 = add nsw i32 %t9, %t12
  %t14 = call zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr @"??$vv@H$01@n@n0@@3HB", ptr @"??$vv@H$01@n@n0@@3HB")
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 16, %t15
  %t17 = add nsw i32 %t13, %t16
  %t18 = call zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr @"??$vv@H$02@n@n0@@3HB", ptr @"??$vv@H$02@n@n0@@3HB")
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 32, %t19
  %t21 = add nsw i32 %t17, %t20
  %t22 = call zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr @"??$sv@H@S@n0@@2HB", ptr @"??$sv@H@S@n0@@2HB")
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 64, %t23
  %t25 = add nsw i32 %t21, %t24
  %t26 = call zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr @"??$sc@H@S@n0@@2HB", ptr @"??$sc@H@S@n0@@2HB")
  %t27 = zext i1 %t26 to i32
  %t28 = mul nsw i32 128, %t27
  %t29 = add nsw i32 %t25, %t28
  %t30 = call zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr @"??$si@H@S@n0@@2HB", ptr @"??$si@H@S@n0@@2HB")
  %t31 = zext i1 %t30 to i32
  %t32 = mul nsw i32 256, %t31
  %t33 = add nsw i32 %t29, %t32
  %t34 = call zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr @"??$vt@H@n0@@3HB", ptr @"??$vt@H@n0@@3HB")
  %t35 = zext i1 %t34 to i32
  %t36 = mul nsw i32 512, %t35
  %t37 = add nsw i32 %t33, %t36
  %t38 = call zeroext i1 @"lambda.0"(ptr %v54, ptr @"??$vt@H@n0@@3HB")
  %t39 = zext i1 %t38 to i32
  %t40 = mul nsw i32 1024, %t39
  %t41 = add nsw i32 %t37, %t40
  %t42 = call i32 @"??$tt@H@n0@@YAHXZ"()
  %t43 = mul nsw i32 2048, %t42
  %t44 = add nsw i32 %t41, %t43
  %t45 = call zeroext i1 @"?isd@n0@@YA_NAEBNPEBN@Z"(ptr @"??$vt@N@n0@@3NB", ptr @"??$vt@N@n0@@3NB")
  %t46 = zext i1 %t45 to i32
  %t47 = mul nsw i32 8192, %t46
  %t48 = add nsw i32 %t44, %t47
  ret i32 %t48
}

define dso_local i32 @"?f@n1@@YAHAEBJ@Z"(ptr %a0) {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v87 = alloca [16 x i8], align 8
  %v88 = alloca i8, align 1
  %t0 = call ptr @"??0K@n1@@QEAA@AEBHAEB_N@Z"(ptr %v87, ptr @"??$vt@H@n1@@3HB", ptr @"??$is_v@H@n1@@3_NB")
  %t1 = zext i1 true to i8
  store i8 %t1, ptr %v88, align 1
  %t2 = call zeroext i1 @"??$at@PEAH@n1@@YA_NAEBQEAHPEBQEAH@Z"(ptr @"??$np@H@n1@@3QEAHEA", ptr @"??$np@H@n1@@3QEAHEA")
  %t3 = call zeroext i1 @"??$at@W4E@n1@@@n1@@YA_NAEBW4E@0@PEBW410@@Z"(ptr @"??$ev@$00@n1@@3W4E@0@B", ptr @"??$ev@$00@n1@@3W4E@0@B")
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t2 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = call zeroext i1 @"??$at@_N@n1@@YA_NAEB_NPEB_N@Z"(ptr @"??$is_v@H@n1@@3_NB", ptr @"??$is_v@H@n1@@3_NB")
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 4, %t9
  %t11 = add nsw i32 %t7, %t10
  store i32 7, ptr %m0, align 4
  %t12 = call i32 @"?f@n1@@YAHAEBJ@Z"(ptr %m0)
  %t13 = mul nsw i32 8, %t12
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr %v87, align 8
  %t16 = icmp eq ptr %t15, @"??$vt@H@n1@@3HB"
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 1000, %t17
  %t19 = add nsw i32 %t14, %t18
  %t20 = getelementptr inbounds i8, ptr %v87, i64 8
  %t21 = load ptr, ptr %t20, align 8
  %t22 = icmp eq ptr %t21, @"??$is_v@H@n1@@3_NB"
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 2000, %t23
  %t25 = add nsw i32 %t19, %t24
  %t26 = load i8, ptr %v88, align 1
  %t27 = trunc i8 %t26 to i1
  br i1 %t27, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t28 = phi ptr [ @"??$vt@H@n1@@3HB", %L1 ], [ @"??$vt@H@n1@@3HB", %L2 ]
  %t29 = call zeroext i1 @"??$at@H@n1@@YA_NAEBHPEBH@Z"(ptr %t28, ptr @"??$vt@H@n1@@3HB")
  %t30 = zext i1 %t29 to i32
  %t31 = mul nsw i32 4000, %t30
  %t32 = add nsw i32 %t25, %t31
  ret i32 %t32
}

define dso_local i32 @"?ext@n2@@YAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?take@n2@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v116 = alloca ptr, align 8
  store ptr %a0, ptr %v116, align 8
  %t0 = load ptr, ptr %v116, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?take2@n2@@YAHAEBQEBH@Z"(ptr %a0) {
L0:
  %v118 = alloca ptr, align 8
  store ptr %a0, ptr %v118, align 8
  %t0 = load ptr, ptr %v118, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v118, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ %t5, %L1 ], [ 0, %L2 ]
  ret i32 %t6
}

define dso_local i32 @"?early@n2@@YAHXZ"() {
L0:
  %t0 = call i32 @"?take@n2@@YAHAEBH@Z"(ptr @"?a@?$A@H@n2@@2HB")
  %t1 = call i32 @"?take@n2@@YAHAEBH@Z"(ptr @"?x@B@n2@@2HB")
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?take2@n2@@YAHAEBQEBH@Z"(ptr @"?c@?$A@H@n2@@2QEBHEB")
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?e@n2@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?take@n2@@YAHAEBH@Z"(ptr @"?b@?$A@H@n2@@2HB")
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?take@n2@@YAHAEBH@Z"(ptr @"?y@B@n2@@2HB")
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = icmp eq ptr @"?ic@n3@@3HB", @"?ic@n3@@3HB"
  %t1 = icmp eq ptr @"?nc@n3@@3HB", @"?nc@n3@@3HB"
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 2, %t2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = icmp eq ptr @"?m@S@n3@@2HB", @"?m@S@n3@@2HB"
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 4, %t7
  %t9 = add nsw i32 %t5, %t8
  %t10 = icmp eq ptr @"?q@S@n3@@2HB", @"?q@S@n3@@2HB"
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 8, %t11
  %t13 = add nsw i32 %t9, %t12
  %t14 = icmp eq ptr @"?h@?$TT@H@n3@@2HB", @"?h@?$TT@H@n3@@2HB"
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 16, %t15
  %t17 = add nsw i32 %t13, %t16
  %t18 = icmp eq ptr @"?ic@n3@@3HB", @"?ic@n3@@3HB"
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 32, %t19
  %t21 = add nsw i32 %t17, %t20
  store i32 4, ptr %m0, align 4
  %t22 = load i32, ptr %m0, align 4
  %t23 = mul nsw i32 %t22, 100
  %t24 = add nsw i32 %t21, %t23
  %t25 = icmp eq ptr @"?ic@n3@@3HB", @"?ic@n3@@3HB"
  %t26 = zext i1 %t25 to i32
  %t27 = mul nsw i32 64, %t26
  %t28 = add nsw i32 %t24, %t27
  ret i32 %t28
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v139 = alloca i32, align 4
  store i32 7, ptr %v139, align 4
  %t0 = load i32, ptr %v139, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v139, align 4
  %t4 = load i32, ptr %v139, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v139, align 4
  %t8 = load i32, ptr %v139, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v139, align 4
  %t12 = load i32, ptr %v139, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v139, align 4
  %t16 = load i32, ptr %v139, align 4
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$tt@H@n0@@YAHXZ"() comdat {
L0:
  %t0 = call zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr @"??$vt@H@n0@@3HB", ptr @"??$vt@H@n0@@3HB")
  %t1 = call zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr @"??$vt@H@n0@@3HB", ptr @"??$vt@H@n0@@3HB")
  %t2 = zext i1 %t0 to i32
  %t3 = zext i1 %t1 to i32
  %t4 = add nsw i32 %t2, %t3
  %t5 = call zeroext i1 @"?is@n0@@YA_NAEBHPEBH@Z"(ptr @"??$sv@H@S@n0@@2HB", ptr @"??$sv@H@S@n0@@2HB")
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$tt@H@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0K@n1@@QEAA@AEBHAEB_N@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v84, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v83, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v84, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0K@n1@@QEAA@AEBHAEB_N@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$at@PEAH@n1@@YA_NAEBQEAHPEBQEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v73 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  store ptr %a1, ptr %v74, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = load ptr, ptr %v74, align 8
  %t2 = icmp eq ptr %t0, %t1
  ret i1 %t2
}

$"??$at@PEAH@n1@@YA_NAEBQEAHPEBQEAH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$at@W4E@n1@@@n1@@YA_NAEBW4E@0@PEBW410@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v73 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  store ptr %a1, ptr %v74, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = load ptr, ptr %v74, align 8
  %t2 = icmp eq ptr %t0, %t1
  ret i1 %t2
}

$"??$at@W4E@n1@@@n1@@YA_NAEBW4E@0@PEBW410@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$at@_N@n1@@YA_NAEB_NPEB_N@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v73 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  store ptr %a1, ptr %v74, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = load ptr, ptr %v74, align 8
  %t2 = icmp eq ptr %t0, %t1
  ret i1 %t2
}

$"??$at@_N@n1@@YA_NAEB_NPEB_N@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$at@H@n1@@YA_NAEBHPEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v73 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  store ptr %a1, ptr %v74, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = load ptr, ptr %v74, align 8
  %t2 = icmp eq ptr %t0, %t1
  ret i1 %t2
}

$"??$at@H@n1@@YA_NAEBHPEBH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?b@?$A@H@n2@@2HB@@YAXXZ", ptr @"?b@?$A@H@n2@@2HB" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [1 x ptr] [ptr @"?b@?$A@H@n2@@2HB"], section "llvm.metadata"

$"??$vt@H@n0@@3HB" = comdat any

@"??$vt@H@n0@@3HB" = linkonce_odr dso_local constant [4 x i8] c"\07\00\00\00", comdat, align 4

$"??$vc@H@n0@@3HB" = comdat any

@"??$vc@H@n0@@3HB" = linkonce_odr dso_local constant [4 x i8] c"\07\00\00\00", comdat, align 4

$"??$ve@H@n0@@3HB" = comdat any

@"??$ve@H@n0@@3HB" = linkonce_odr dso_local constant [4 x i8] c"\07\00\00\00", comdat, align 4

$"??$vm@H@n0@@3HA" = comdat any

@"??$vm@H@n0@@3HA" = linkonce_odr dso_local global [4 x i8] c"\08\00\00\00", comdat, align 4

$"??$vv@H$01@n@n0@@3HB" = comdat any

@"??$vv@H$01@n@n0@@3HB" = linkonce_odr dso_local constant [4 x i8] c"\02\00\00\00", comdat, align 4

$"??$vv@H$02@n@n0@@3HB" = comdat any

@"??$vv@H$02@n@n0@@3HB" = linkonce_odr dso_local constant [4 x i8] c"\09\00\00\00", comdat, align 4

$"??$sv@H@S@n0@@2HB" = comdat any

@"??$sv@H@S@n0@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\05\00\00\00", comdat, align 4

$"??$sc@H@S@n0@@2HB" = comdat any

@"??$sc@H@S@n0@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\06\00\00\00", comdat, align 4

$"??$si@H@S@n0@@2HB" = comdat any

@"??$si@H@S@n0@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\03\00\00\00", comdat, align 4

$"??$vt@N@n0@@3NB" = comdat any

@"??$vt@N@n0@@3NB" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\00\00\1C@", comdat, align 8

$"??$is_v@H@n1@@3_NB" = comdat any

@"??$is_v@H@n1@@3_NB" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"??$vt@H@n1@@3HB" = comdat any

@"??$vt@H@n1@@3HB" = linkonce_odr dso_local constant [4 x i8] c"\07\00\00\00", comdat, align 4

$"??$ev@$00@n1@@3W4E@0@B" = comdat any

@"??$ev@$00@n1@@3W4E@0@B" = linkonce_odr dso_local constant [4 x i8] c"\01\00\00\00", comdat, align 4

$"?a@?$A@H@n2@@2HB" = comdat any

@"?a@?$A@H@n2@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\04\00\00\00", comdat, align 4

$"?c@?$A@H@n2@@2QEBHEB" = comdat any

@"?c@?$A@H@n2@@2QEBHEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"?a@?$A@H@n2@@2HB" }>, comdat, align 8

define linkonce_odr dso_local void @"??__E?b@?$A@H@n2@@2HB@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?ext@n2@@YAHXZ"()
  store i32 %t0, ptr @"?b@?$A@H@n2@@2HB", align 4
  ret void
}

$"??__E?b@?$A@H@n2@@2HB@@YAXXZ" = comdat any

$"?b@?$A@H@n2@@2HB" = comdat any

@"?b@?$A@H@n2@@2HB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

@"?nc@n3@@3HB" = internal constant [4 x i8] c"\03\00\00\00", align 4

$"?m@S@n3@@2HB" = comdat any

@"?m@S@n3@@2HB" = linkonce_odr dso_local constant i32 5, comdat, align 4

$"?h@?$TT@H@n3@@2HB" = comdat any

@"?h@?$TT@H@n3@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\04\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

$"??$np@H@n1@@3QEAHEA" = comdat any

@"??$np@H@n1@@3QEAHEA" = linkonce_odr dso_local constant ptr zeroinitializer, comdat, align 8

