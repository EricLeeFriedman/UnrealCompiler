target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n0@@3IA" = internal global i32 0, align 4

@"?g@n0@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??__El@n0@@3V<lambda_1>@01@A@@YAXXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l@n0@@3V<lambda_1>@01@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

$"??__El@n0@@3V<lambda_1>@01@A@@YAXXZ" = comdat any

$"?l@n0@@3V<lambda_1>@01@A" = comdat any

@"?l@n0@@3V<lambda_1>@01@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr @"?g@n0@@3HA", ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l2@n0@@3V<lambda_1>@0?A0x74C3D617@1@A", ptr align 1 %m0, i64 8, i1 false)
  ret void
}

@"?l2@n0@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [8 x i8] zeroinitializer, align 8

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v35, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [8 x i8], align 4
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i8 97, ptr %t0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l3@n0@@3V<lambda_1>@0?A0x74C3D617@1@A", ptr align 1 %m0, i64 8, i1 false)
  ret void
}

@"?l3@n0@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [8 x i8] zeroinitializer, align 4

define internal double @"lambda.3"(ptr %closure) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v38, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v39, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v39, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = sitofp i32 %t1 to double
  %t5 = fadd double %t4, %t3
  ret double %t5
}

define internal void @"global.init.3"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store double 0x4000000000000000, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l4@n0@@3V<lambda_1>@0?A0x74C3D617@1@A", ptr align 1 %m0, i64 16, i1 false)
  ret void
}

@"?l4@n0@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [16 x i8] zeroinitializer, align 8

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v49 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define internal void @"global.init.4"() {
L0:
  %t0 = call ptr @"??0R@n0@@QEAA@PEAH@Z"(ptr @"?l5@n0@@3V<lambda_1>@0?A0x74C3D617@1@A", ptr @"?g@n0@@3HA")
  ret void
}

@"?l5@n0@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [8 x i8] zeroinitializer, align 8

@"?l6@n0@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define internal void @"global.init.5"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l7@n0@@3V<lambda_1>@0?A0x74C3D617@1@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

@"?l7@n0@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v58, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v58, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal void @"global.init.6"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 2, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l8@n0@@3V<lambda_1>@0?A0x74C3D617@1@A", ptr align 1 %m0, i64 8, i1 false)
  ret void
}

@"?l8@n0@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [8 x i8] zeroinitializer, align 4

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v64 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v64, align 8
  ret i32 1
}

define internal void @"global.init.7"() {
L0:
  %m0 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @"??_7P@n0@@6B@", ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l9@n0@@3V<lambda_1>@0?A0x74C3D617@1@A", ptr align 1 %m0, i64 8, i1 false)
  ret void
}

@"?l9@n0@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [8 x i8] zeroinitializer, align 8

@"?said@n1@@3IA" = internal global i32 0, align 4

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v109 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v109, align 8
  %t0 = load ptr, ptr %v109, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"global.init.8"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l@n1@@3V<lambda_1>@0?A0x74C3D617@1@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

@"?l@n1@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [4 x i8] zeroinitializer, align 4

@"?l0@n1@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [1 x i8] zeroinitializer, align 1

@"?said@n2@@3IA" = internal global i32 0, align 4

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v270 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v270, align 8
  %t0 = load ptr, ptr %v270, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"global.init.9"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l@n2@@3V<lambda_1>@0?A0x74C3D617@1@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

@"?l@n2@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [4 x i8] zeroinitializer, align 4

@"?l0@n2@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  call void @"??$ps@V<lambda_1>@l@n0@@V1l2@?A0x74C3D617@3@V1l3@?A0x74C3D617@3@V1l4@?A0x74C3D617@3@V1l5@?A0x74C3D617@3@V1l6@?A0x74C3D617@3@V1l7@?A0x74C3D617@3@V1l8@?A0x74C3D617@3@V1l9@?A0x74C3D617@3@@n0@@YAXXZ"()
  %t0 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.0)
  call void @"??$ps@UF1@n0@@UF2@2@UF3@2@UF4@2@UF5@2@UF6@2@UF7@2@UF8@2@UA@2@@n0@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  call void @"??$ps@V<lambda_1>@l@?A0x74C3D617@n1@@V1l0@?A0x74C3D617@3@UA@3@VB@3@VC@3@UD@3@UE@3@UF@3@UG@3@VH@3@VI@3@UJ@3@UK@3@UM@3@@n1@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  call void @"??$ps@TA@n2@@TB@2@TC@2@UD@2@UE@2@TF@2@TG@2@UH@2@UI@2@TJ@2@TK@2@@n2@@YAXXZ"()
  %t0 = call i32 @"??$printf@$$V@n2@@YAHPEBD@Z"(ptr @.str.0)
  call void @"??$ps@UEQ@n2@@UEF@2@UEN@2@UEP@2@UEB@2@UEU@2@UEC@2@UEE@2@UEX@2@UEO@2@UER@2@UEM@2@W4X@2@HPEAHV<lambda_1>@l@?A0x74C3D617@2@V<lambda_1>@l0@?A0x74C3D617@2@_N$$TPEQ12@HP812@EAAXXZ@n2@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v274 = alloca i32, align 4
  store i32 7, ptr %v274, align 4
  %t0 = load i32, ptr %v274, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v274, align 4
  %t4 = load i32, ptr %v274, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v274, align 4
  %t8 = load i32, ptr %v274, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n1@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v274, align 4
  %t12 = load i32, ptr %v274, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n1@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v274, align 4
  %t16 = load i32, ptr %v274, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v274, align 4
  %t20 = load i32, ptr %v274, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr @"?said@n2@@3IA", align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v274, align 4
  %t24 = load i32, ptr %v274, align 4
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"??0R@n0@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0R@n0@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$ps@V<lambda_1>@l@n0@@V1l2@?A0x74C3D617@3@V1l3@?A0x74C3D617@3@V1l4@?A0x74C3D617@3@V1l5@?A0x74C3D617@3@V1l6@?A0x74C3D617@3@V1l7@?A0x74C3D617@3@V1l8@?A0x74C3D617@3@V1l9@?A0x74C3D617@3@@n0@@YAXXZ"() comdat {
L0:
  call void @"??$p@V<lambda_1>@l@n0@@@n0@@YAXXZ"()
  call void @"??$p@V<lambda_1>@l2@?A0x74C3D617@n0@@@n0@@YAXXZ"()
  call void @"??$p@V<lambda_1>@l3@?A0x74C3D617@n0@@@n0@@YAXXZ"()
  call void @"??$p@V<lambda_1>@l4@?A0x74C3D617@n0@@@n0@@YAXXZ"()
  call void @"??$p@V<lambda_1>@l5@?A0x74C3D617@n0@@@n0@@YAXXZ"()
  call void @"??$p@V<lambda_1>@l6@?A0x74C3D617@n0@@@n0@@YAXXZ"()
  call void @"??$p@V<lambda_1>@l7@?A0x74C3D617@n0@@@n0@@YAXXZ"()
  call void @"??$p@V<lambda_1>@l8@?A0x74C3D617@n0@@@n0@@YAXXZ"()
  call void @"??$p@V<lambda_1>@l9@?A0x74C3D617@n0@@@n0@@YAXXZ"()
  ret void
}

$"??$ps@V<lambda_1>@l@n0@@V1l2@?A0x74C3D617@3@V1l3@?A0x74C3D617@3@V1l4@?A0x74C3D617@3@V1l5@?A0x74C3D617@3@V1l6@?A0x74C3D617@3@V1l7@?A0x74C3D617@3@V1l8@?A0x74C3D617@3@V1l9@?A0x74C3D617@3@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v18, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v18, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n0@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$ps@UF1@n0@@UF2@2@UF3@2@UF4@2@UF5@2@UF6@2@UF7@2@UF8@2@UA@2@@n0@@YAXXZ"() comdat {
L0:
  call void @"??$p@UF1@n0@@@n0@@YAXXZ"()
  call void @"??$p@UF2@n0@@@n0@@YAXXZ"()
  call void @"??$p@UF3@n0@@@n0@@YAXXZ"()
  call void @"??$p@UF4@n0@@@n0@@YAXXZ"()
  call void @"??$p@UF5@n0@@@n0@@YAXXZ"()
  call void @"??$p@UF6@n0@@@n0@@YAXXZ"()
  call void @"??$p@UF7@n0@@@n0@@YAXXZ"()
  call void @"??$p@UF8@n0@@@n0@@YAXXZ"()
  call void @"??$p@UA@n0@@@n0@@YAXXZ"()
  ret void
}

$"??$ps@UF1@n0@@UF2@2@UF3@2@UF4@2@UF5@2@UF6@2@UF7@2@UF8@2@UA@2@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$ps@V<lambda_1>@l@?A0x74C3D617@n1@@V1l0@?A0x74C3D617@3@UA@3@VB@3@VC@3@UD@3@UE@3@UF@3@UG@3@VH@3@VI@3@UJ@3@UK@3@UM@3@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  %t2 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  %t3 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  %t4 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  %t5 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  %t6 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  %t7 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  %t8 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  %t9 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  %t10 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  %t11 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  %t12 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  %t13 = call i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$ps@V<lambda_1>@l@?A0x74C3D617@n1@@V1l0@?A0x74C3D617@3@UA@3@VB@3@VC@3@UD@3@UE@3@UF@3@UG@3@VH@3@VI@3@UJ@3@UK@3@UM@3@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$ps@TA@n2@@TB@2@TC@2@UD@2@UE@2@TF@2@TG@2@UH@2@UI@2@TJ@2@TK@2@@n2@@YAXXZ"() comdat {
L0:
  call void @"??$p@TA@n2@@@n2@@YAXXZ"()
  call void @"??$p@TB@n2@@@n2@@YAXXZ"()
  call void @"??$p@TC@n2@@@n2@@YAXXZ"()
  call void @"??$p@UD@n2@@@n2@@YAXXZ"()
  call void @"??$p@UE@n2@@@n2@@YAXXZ"()
  call void @"??$p@TF@n2@@@n2@@YAXXZ"()
  call void @"??$p@TG@n2@@@n2@@YAXXZ"()
  call void @"??$p@UH@n2@@@n2@@YAXXZ"()
  call void @"??$p@UI@n2@@@n2@@YAXXZ"()
  call void @"??$p@TJ@n2@@@n2@@YAXXZ"()
  call void @"??$p@TK@n2@@@n2@@YAXXZ"()
  ret void
}

$"??$ps@TA@n2@@TB@2@TC@2@UD@2@UE@2@TF@2@TG@2@UH@2@UI@2@TJ@2@TK@2@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n2@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v162 = alloca ptr, align 8
  store ptr %a0, ptr %v162, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v162, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v162, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v162, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n2@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$ps@UEQ@n2@@UEF@2@UEN@2@UEP@2@UEB@2@UEU@2@UEC@2@UEE@2@UEX@2@UEO@2@UER@2@UEM@2@W4X@2@HPEAHV<lambda_1>@l@?A0x74C3D617@2@V<lambda_1>@l0@?A0x74C3D617@2@_N$$TPEQ12@HP812@EAAXXZ@n2@@YAXXZ"() comdat {
L0:
  call void @"??$p@UEQ@n2@@@n2@@YAXXZ"()
  call void @"??$p@UEF@n2@@@n2@@YAXXZ"()
  call void @"??$p@UEN@n2@@@n2@@YAXXZ"()
  call void @"??$p@UEP@n2@@@n2@@YAXXZ"()
  call void @"??$p@UEB@n2@@@n2@@YAXXZ"()
  call void @"??$p@UEU@n2@@@n2@@YAXXZ"()
  call void @"??$p@UEC@n2@@@n2@@YAXXZ"()
  call void @"??$p@UEE@n2@@@n2@@YAXXZ"()
  call void @"??$p@UEX@n2@@@n2@@YAXXZ"()
  call void @"??$p@UEO@n2@@@n2@@YAXXZ"()
  call void @"??$p@UER@n2@@@n2@@YAXXZ"()
  call void @"??$p@UEM@n2@@@n2@@YAXXZ"()
  call void @"??$p@W4X@n2@@@n2@@YAXXZ"()
  call void @"??$p@H@n2@@YAXXZ"()
  call void @"??$p@PEAH@n2@@YAXXZ"()
  call void @"??$p@V<lambda_1>@l@?A0x74C3D617@n2@@@n2@@YAXXZ"()
  call void @"??$p@V<lambda_1>@l0@?A0x74C3D617@n2@@@n2@@YAXXZ"()
  call void @"??$p@_N@n2@@YAXXZ"()
  call void @"??$p@$$T@n2@@YAXXZ"()
  call void @"??$p@PEQEQ@n2@@H@n2@@YAXXZ"()
  call void @"??$p@P8EQ@n2@@EAAXXZ@n2@@YAXXZ"()
  ret void
}

$"??$ps@UEQ@n2@@UEF@2@UEN@2@UEP@2@UEB@2@UEU@2@UEC@2@UEE@2@UEX@2@UEO@2@UER@2@UEM@2@W4X@2@HPEAHV<lambda_1>@l@?A0x74C3D617@2@V<lambda_1>@l0@?A0x74C3D617@2@_N$$TPEQ12@HP812@EAAXXZ@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@l@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@V<lambda_1>@l@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@l2@?A0x74C3D617@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@V<lambda_1>@l2@?A0x74C3D617@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@l3@?A0x74C3D617@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@V<lambda_1>@l3@?A0x74C3D617@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@l4@?A0x74C3D617@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@V<lambda_1>@l4@?A0x74C3D617@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@l5@?A0x74C3D617@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@V<lambda_1>@l5@?A0x74C3D617@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@l6@?A0x74C3D617@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@V<lambda_1>@l6@?A0x74C3D617@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@l7@?A0x74C3D617@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@V<lambda_1>@l7@?A0x74C3D617@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@l8@?A0x74C3D617@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@V<lambda_1>@l8@?A0x74C3D617@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@l9@?A0x74C3D617@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@V<lambda_1>@l9@?A0x74C3D617@n0@@@n0@@YAXXZ" = comdat any

define internal void @"?say@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr @"?said@n0@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v15, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n0@@3IA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$p@UF1@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UF1@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF2@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UF2@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF3@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UF3@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF4@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UF4@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF5@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UF5@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF6@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UF6@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF7@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UF7@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF8@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UF8@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UA@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3) comdat {
L0:
  %v104 = alloca ptr, align 8
  %v276 = alloca i8, align 1
  %v277 = alloca i8, align 1
  %v278 = alloca i8, align 1
  store ptr %a0, ptr %v104, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v276, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v277, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v278, align 1
  br label %L1
L1:
  %t3 = load ptr, ptr %v104, align 8
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load ptr, ptr %v104, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 1
  store ptr %t8, ptr %v104, align 8
  %t9 = load i8, ptr %t7, align 1
  %t10 = sext i8 %t9 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t10)
  br label %L1
L3:
  %t11 = load i8, ptr %v276, align 1
  %t12 = trunc i8 %t11 to i1
  %t13 = zext i1 %t12 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t13)
  %t14 = load i8, ptr %v277, align 1
  %t15 = trunc i8 %t14 to i1
  %t16 = zext i1 %t15 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t16)
  %t17 = load i8, ptr %v278, align 1
  %t18 = trunc i8 %t17 to i1
  %t19 = zext i1 %t18 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t19)
  ret i32 0
}

$"??$printf@_N_N_N@n1@@YAHPEBD_N11@Z" = comdat any

define linkonce_odr dso_local void @"??$p@TA@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@TA@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@TB@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@TB@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@TC@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@TC@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UD@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UE@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@TF@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@TF@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@TG@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@TG@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UH@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UH@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UI@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UI@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@TJ@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@TJ@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@TK@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@TK@n2@@@n2@@YAXXZ" = comdat any

define internal void @"?say@n2@@YAXH@Z"(i32 %a0) {
L0:
  %v159 = alloca i32, align 4
  store i32 %a0, ptr %v159, align 4
  %t0 = load i32, ptr @"?said@n2@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v159, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n2@@3IA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$p@UEQ@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UEQ@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UEF@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UEF@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UEN@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UEN@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UEP@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UEP@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UEB@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UEB@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UEU@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UEU@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UEC@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UEC@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UEE@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UEE@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UEX@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UEX@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UEO@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UEO@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UER@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UER@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UEM@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UEM@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@W4X@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@W4X@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@H@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@H@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@PEAH@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@PEAH@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@l@?A0x74C3D617@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@V<lambda_1>@l@?A0x74C3D617@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@l0@?A0x74C3D617@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@V<lambda_1>@l0@?A0x74C3D617@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@_N@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@_N@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$T@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@$$T@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@PEQEQ@n2@@H@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@PEQEQ@n2@@H@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@P8EQ@n2@@EAAXXZ@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@P8EQ@n2@@EAAXXZ@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5, i1 zeroext %a6, i1 zeroext %a7, i1 zeroext %a8, i1 zeroext %a9, i1 zeroext %a10) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v276 = alloca i8, align 1
  %v277 = alloca i8, align 1
  %v278 = alloca i8, align 1
  %v279 = alloca i8, align 1
  %v280 = alloca i8, align 1
  %v281 = alloca i8, align 1
  %v282 = alloca i8, align 1
  %v283 = alloca i8, align 1
  %v284 = alloca i8, align 1
  %v285 = alloca i8, align 1
  store ptr %a0, ptr %v18, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v276, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v277, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v278, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v279, align 1
  %t4 = zext i1 %a5 to i8
  store i8 %t4, ptr %v280, align 1
  %t5 = zext i1 %a6 to i8
  store i8 %t5, ptr %v281, align 1
  %t6 = zext i1 %a7 to i8
  store i8 %t6, ptr %v282, align 1
  %t7 = zext i1 %a8 to i8
  store i8 %t7, ptr %v283, align 1
  %t8 = zext i1 %a9 to i8
  store i8 %t8, ptr %v284, align 1
  %t9 = zext i1 %a10 to i8
  store i8 %t9, ptr %v285, align 1
  br label %L1
L1:
  %t10 = load ptr, ptr %v18, align 8
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = icmp ne i32 %t12, 0
  br i1 %t13, label %L2, label %L3
L2:
  %t14 = load ptr, ptr %v18, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 1
  store ptr %t15, ptr %v18, align 8
  %t16 = load i8, ptr %t14, align 1
  %t17 = sext i8 %t16 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t17)
  br label %L1
L3:
  %t18 = load i8, ptr %v276, align 1
  %t19 = trunc i8 %t18 to i1
  %t20 = zext i1 %t19 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t20)
  %t21 = load i8, ptr %v277, align 1
  %t22 = trunc i8 %t21 to i1
  %t23 = zext i1 %t22 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t23)
  %t24 = load i8, ptr %v278, align 1
  %t25 = trunc i8 %t24 to i1
  %t26 = zext i1 %t25 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t26)
  %t27 = load i8, ptr %v279, align 1
  %t28 = trunc i8 %t27 to i1
  %t29 = zext i1 %t28 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t29)
  %t30 = load i8, ptr %v280, align 1
  %t31 = trunc i8 %t30 to i1
  %t32 = zext i1 %t31 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t32)
  %t33 = load i8, ptr %v281, align 1
  %t34 = trunc i8 %t33 to i1
  %t35 = zext i1 %t34 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t35)
  %t36 = load i8, ptr %v282, align 1
  %t37 = trunc i8 %t36 to i1
  %t38 = zext i1 %t37 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t38)
  %t39 = load i8, ptr %v283, align 1
  %t40 = trunc i8 %t39 to i1
  %t41 = zext i1 %t40 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t41)
  %t42 = load i8, ptr %v284, align 1
  %t43 = trunc i8 %t42 to i1
  %t44 = zext i1 %t43 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t44)
  %t45 = load i8, ptr %v285, align 1
  %t46 = trunc i8 %t45 to i1
  %t47 = zext i1 %t46 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t47)
  ret i32 0
}

$"??$printf@_N_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N111111111@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5, i1 zeroext %a6, i1 zeroext %a7, i1 zeroext %a8, i1 zeroext %a9) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v276 = alloca i8, align 1
  %v277 = alloca i8, align 1
  %v278 = alloca i8, align 1
  %v279 = alloca i8, align 1
  %v280 = alloca i8, align 1
  %v281 = alloca i8, align 1
  %v282 = alloca i8, align 1
  %v283 = alloca i8, align 1
  %v284 = alloca i8, align 1
  store ptr %a0, ptr %v18, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v276, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v277, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v278, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v279, align 1
  %t4 = zext i1 %a5 to i8
  store i8 %t4, ptr %v280, align 1
  %t5 = zext i1 %a6 to i8
  store i8 %t5, ptr %v281, align 1
  %t6 = zext i1 %a7 to i8
  store i8 %t6, ptr %v282, align 1
  %t7 = zext i1 %a8 to i8
  store i8 %t7, ptr %v283, align 1
  %t8 = zext i1 %a9 to i8
  store i8 %t8, ptr %v284, align 1
  br label %L1
L1:
  %t9 = load ptr, ptr %v18, align 8
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = icmp ne i32 %t11, 0
  br i1 %t12, label %L2, label %L3
L2:
  %t13 = load ptr, ptr %v18, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 1
  store ptr %t14, ptr %v18, align 8
  %t15 = load i8, ptr %t13, align 1
  %t16 = sext i8 %t15 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t16)
  br label %L1
L3:
  %t17 = load i8, ptr %v276, align 1
  %t18 = trunc i8 %t17 to i1
  %t19 = zext i1 %t18 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t19)
  %t20 = load i8, ptr %v277, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = zext i1 %t21 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t22)
  %t23 = load i8, ptr %v278, align 1
  %t24 = trunc i8 %t23 to i1
  %t25 = zext i1 %t24 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t25)
  %t26 = load i8, ptr %v279, align 1
  %t27 = trunc i8 %t26 to i1
  %t28 = zext i1 %t27 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t28)
  %t29 = load i8, ptr %v280, align 1
  %t30 = trunc i8 %t29 to i1
  %t31 = zext i1 %t30 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t31)
  %t32 = load i8, ptr %v281, align 1
  %t33 = trunc i8 %t32 to i1
  %t34 = zext i1 %t33 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t34)
  %t35 = load i8, ptr %v282, align 1
  %t36 = trunc i8 %t35 to i1
  %t37 = zext i1 %t36 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t37)
  %t38 = load i8, ptr %v283, align 1
  %t39 = trunc i8 %t38 to i1
  %t40 = zext i1 %t39 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t40)
  %t41 = load i8, ptr %v284, align 1
  %t42 = trunc i8 %t41 to i1
  %t43 = zext i1 %t42 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t43)
  ret i32 0
}

$"??$printf@_N_N_N_N_N_N_N_N_N@n0@@YAHPEBD_N11111111@Z" = comdat any

define internal void @"?say@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v101 = alloca i32, align 4
  store i32 %a0, ptr %v101, align 4
  %t0 = load i32, ptr @"?said@n1@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v101, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n1@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4) comdat {
L0:
  %v162 = alloca ptr, align 8
  %v276 = alloca i8, align 1
  %v277 = alloca i8, align 1
  %v278 = alloca i8, align 1
  %v279 = alloca i8, align 1
  store ptr %a0, ptr %v162, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v276, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v277, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v278, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v279, align 1
  br label %L1
L1:
  %t4 = load ptr, ptr %v162, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = load ptr, ptr %v162, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 1
  store ptr %t9, ptr %v162, align 8
  %t10 = load i8, ptr %t8, align 1
  %t11 = sext i8 %t10 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t11)
  br label %L1
L3:
  %t12 = load i8, ptr %v276, align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 %t13 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t14)
  %t15 = load i8, ptr %v277, align 1
  %t16 = trunc i8 %t15 to i1
  %t17 = zext i1 %t16 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t17)
  %t18 = load i8, ptr %v278, align 1
  %t19 = trunc i8 %t18 to i1
  %t20 = zext i1 %t19 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t20)
  %t21 = load i8, ptr %v279, align 1
  %t22 = trunc i8 %t21 to i1
  %t23 = zext i1 %t22 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t23)
  ret i32 0
}

$"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z" = comdat any

@"??_7P@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@P@n0@@UEAAHXZ"], comdat, align 8

$"??_7P@n0@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@P@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@P@n0@@UEAAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  call void @"global.init.6"()
  call void @"global.init.7"()
  call void @"global.init.8"()
  call void @"global.init.9"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__El@n0@@3V<lambda_1>@01@A@@YAXXZ", ptr @"?l@n0@@3V<lambda_1>@01@A" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [1 x ptr] [ptr @"?l@n0@@3V<lambda_1>@01@A"], section "llvm.metadata"

@.str.0 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

@.str.1 = private unnamed_addr constant [8 x i8] c"%d%d%d \00", align 1

@.str.2 = private unnamed_addr constant [22 x i8] c"%d%d%d%d%d%d%d%d%d%d \00", align 1

@.str.3 = private unnamed_addr constant [20 x i8] c"%d%d%d%d%d%d%d%d%d \00", align 1

@.str.4 = private unnamed_addr constant [10 x i8] c"%d%d%d%d \00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

