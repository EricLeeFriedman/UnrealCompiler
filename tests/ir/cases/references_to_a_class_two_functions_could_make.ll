target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0D3@@QEAA@UTag@@H@Z"(ptr @"?kept@@3UD3@@A", i8 %t0, i32 6)
  ret void
}

@"?kept@@3UD3@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0C6@@QEAA@H@Z"(ptr @"?moved@@3UC6@@A", i32 11)
  ret void
}

@"?moved@@3UC6@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0D7@@QEAA@UTag@@H@Z"(ptr @"?derived@@3UD7@@A", i8 %t0, i32 14)
  ret void
}

@"?derived@@3UD7@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?one@@YAH$$QEAUD1@@@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?two@@YAH$$QEAUD2@@@Z"(ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?three@@YAH$$QEAUD3@@@Z"(ptr %a0) {
L0:
  %v86 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?six@@YAHAEBUA6@@@Z"(ptr %a0) {
L0:
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local ptr @"??BC7@@QEGBAAEAUD7@@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?derived@@3UD7@@A"
}

define dso_local i32 @"?seven@@YAHAEBUB7@@@Z"(ptr %a0) {
L0:
  %v140 = alloca ptr, align 8
  store ptr %a0, ptr %v140, align 8
  %t0 = load ptr, ptr %v140, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %v143 = alloca [4 x i8], align 4
  %v144 = alloca [4 x i8], align 4
  %v145 = alloca ptr, align 8
  %v146 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v143, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0D1@@QEAA@$$QEAUB1@@@Z"(ptr %m0, ptr %v143)
  %t1 = call i32 @"?one@@YAH$$QEAUD1@@@Z"(ptr %m0)
  %t2 = icmp ne i32 %t1, 1
  br i1 %t2, label %L2, label %L1
L1:
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t3 = call ptr @"??0D1@@QEAA@$$QEAUB1@@@Z"(ptr %m1, ptr %m2)
  %t4 = call i32 @"?one@@YAH$$QEAUD1@@@Z"(ptr %m1)
  %t5 = icmp ne i32 %t4, 1
  br label %L2
L2:
  %t6 = phi i1 [ true, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  ret i32 1
L4:
  call void @llvm.memset.p0.i64(ptr align 4 %v144, i8 0, i64 4, i1 false)
  %t7 = call ptr @"??0D2@@QEAA@AEBUB2@@@Z"(ptr %m3, ptr %v144)
  %t8 = call i32 @"?two@@YAH$$QEAUD2@@@Z"(ptr %m3)
  %t9 = icmp ne i32 %t8, 3
  br i1 %t9, label %L5, label %L6
L5:
  ret i32 2
L6:
  call void @"??$?BUD3@@@A3@@QEAA?AUD3@@XZ"(ptr %m5, ptr sret([4 x i8]) align 4 %m4)
  %t10 = call i32 @"?three@@YAH$$QEAUD3@@@Z"(ptr %m4)
  %t11 = icmp ne i32 %t10, 7
  br i1 %t11, label %L7, label %L8
L7:
  ret i32 3
L8:
  call void @"??$?BUD3@@@A3@@QEAA?AUD3@@XZ"(ptr %m7, ptr sret([4 x i8]) align 4 %m6)
  %t12 = call i32 @"?three@@YAH$$QEAUD3@@@Z"(ptr %m6)
  %t13 = icmp ne i32 %t12, 7
  br i1 %t13, label %L9, label %L10
L9:
  ret i32 4
L10:
  call void @"??BA5@@QEAA?AUD3@@XZ"(ptr %m9, ptr sret([4 x i8]) align 4 %m8)
  %t14 = call i32 @"?three@@YAH$$QEAUD3@@@Z"(ptr %m8)
  %t15 = icmp ne i32 %t14, 8
  br i1 %t15, label %L11, label %L12
L11:
  ret i32 5
L12:
  call void @llvm.memset.p0.i64(ptr align 4 %m11, i8 0, i64 4, i1 false)
  %t16 = call ptr @"??0A6@@QEAA@$$QEAUB6@@@Z"(ptr %m10, ptr %m11)
  %t17 = call i32 @"?six@@YAHAEBUA6@@@Z"(ptr %m10)
  %t18 = icmp ne i32 %t17, 10
  br i1 %t18, label %L13, label %L14
L13:
  ret i32 6
L14:
  call void @llvm.memset.p0.i64(ptr align 4 %m13, i8 0, i64 4, i1 false)
  %t19 = call ptr @"??0A6@@QEAA@$$QEAUB6@@@Z"(ptr %m12, ptr %m13)
  store ptr %m12, ptr %v145, align 8
  %t20 = load ptr, ptr %v145, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = icmp ne i32 %t21, 10
  br i1 %t22, label %L15, label %L16
L15:
  ret i32 7
L16:
  call void @llvm.memset.p0.i64(ptr align 4 %v146, i8 0, i64 4, i1 false)
  %t23 = call ptr @"??BC7@@QEGBAAEAUD7@@XZ"(ptr %v146)
  %t24 = call i32 @"?seven@@YAHAEBUB7@@@Z"(ptr %t23)
  %t25 = icmp ne i32 %t24, 14
  br i1 %t25, label %L17, label %L18
L17:
  ret i32 8
L18:
  %t26 = call ptr @"??BC7@@QEGBAAEAUD7@@XZ"(ptr %v146)
  %t27 = call i32 @"?seven@@YAHAEBUB7@@@Z"(ptr %t26)
  %t28 = icmp ne i32 %t27, 14
  br i1 %t28, label %L19, label %L20
L19:
  ret i32 9
L20:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0D3@@QEAA@UTag@@H@Z"(ptr %this, i8 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca [1 x i8], align 1
  %v59 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v58, align 1
  store i32 %a1, ptr %v59, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v59, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D3@@QEAA@UTag@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C6@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v102 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v102, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v102, align 4
  %t2 = call ptr @"??0A6@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C6@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D7@@QEAA@UTag@@H@Z"(ptr %this, i8 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v135 = alloca [1 x i8], align 1
  %v136 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v135, align 1
  store i32 %a1, ptr %v136, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v136, align 4
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr @"??0B7@@QEAA@UTag@@H@Z"(ptr %t0, i8 %t2, i32 %t1)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D7@@QEAA@UTag@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D1@@QEAA@$$QEAUB1@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0D1@@QEAA@$$QEAUB1@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D2@@QEAA@AEBUB2@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0D2@@QEAA@AEBUB2@@@Z" = comdat any

define linkonce_odr dso_local void @"??$?BUD3@@@A3@@QEAA?AUD3@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0D3@@QEAA@UTag@@H@Z"(ptr %ret, i8 %t0, i32 7)
  ret void
}

$"??$?BUD3@@@A3@@QEAA?AUD3@@XZ" = comdat any

define linkonce_odr dso_local void @"??BA5@@QEAA?AUD3@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0D3@@QEAA@UTag@@H@Z"(ptr %ret, i8 %t0, i32 8)
  ret void
}

$"??BA5@@QEAA?AUD3@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A6@@QEAA@$$QEAUB6@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v98, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 10, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A6@@QEAA@$$QEAUB6@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A6@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v92 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v92, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v92, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A6@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B7@@QEAA@UTag@@H@Z"(ptr %this, i8 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v117 = alloca [1 x i8], align 1
  %v118 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v117, align 1
  store i32 %a1, ptr %v118, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v118, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0B7@@QEAA@UTag@@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

