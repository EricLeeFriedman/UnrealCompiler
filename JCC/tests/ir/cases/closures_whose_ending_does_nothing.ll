target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

@"?may_throw@@3P6AXXZEA" = dso_local global <{ ptr }> <{ ptr @"?nothing@@YAXXZ" }>, align 8

define dso_local void @"?nothing@@YAXXZ"() {
L0:
  ret void
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v47 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v47 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?not_null@@YAHU?$Not@PEBH@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v47 = alloca ptr, align 8
  %v49 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v49, ptr align 8 %t0, i64 16, i1 false)
  %t1 = load ptr, ptr @"?may_throw@@3P6AXXZEA", align 8
  call void %t1()
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v49, i64 16, i1 false)
  %t2 = call i32 @"??$outer@V<lambda_1>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@@YAHV<lambda_1>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@Z"(ptr %m0)
  %t3 = load ptr, ptr %v47, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %t3, i64 16, i1 false)
  %t4 = call i32 @"??$inner@V<lambda_2>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@@YAHV<lambda_2>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@Z"(ptr %m1)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v60 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v61 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v61, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v60, align 8
  %t0 = load ptr, ptr @"?may_throw@@3P6AXXZEA", align 8
  call void %t0()
  %t1 = load ptr, ptr %v61, align 8
  %t2 = call i32 @"lambda.5"(ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?with_a_destructor@@YAHXZ"() {
L0:
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  %v62 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 4, i1 false)
  store i32 1, ptr %v60, align 4
  %t0 = load i32, ptr %v60, align 4
  store i32 %t0, ptr %v61, align 4
  %t1 = load i32, ptr %v61, align 4
  store i32 %t1, ptr %v62, align 4
  %t2 = getelementptr inbounds i8, ptr %v62, i64 4
  %t3 = load i32, ptr %v60, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = call i32 @"lambda.6"(ptr %v62)
  %t5 = mul nsw i32 100, %t4
  %t6 = load i32, ptr @"?ended@@3HA", align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr @"?ended@@3HA", align 4
  %t8 = getelementptr inbounds i8, ptr %v62, i64 4
  call void @"??1Ended@@QEAA@XZ"(ptr %t8)
  call void @"??1Ended@@QEAA@XZ"(ptr %v62)
  call void @"??1Ended@@QEAA@XZ"(ptr %v61)
  call void @"??1Ended@@QEAA@XZ"(ptr %v60)
  %t9 = load i32, ptr @"?ended@@3HA", align 4
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v64 = alloca i32, align 4
  %v65 = alloca i32, align 4
  store i32 3, ptr %v64, align 4
  store ptr %v64, ptr %m1, align 8
  %t0 = call ptr @"??$?0PEAH@?$Not@PEBH@@QEAA@$$QEAPEAH@Z"(ptr %m0, ptr %m1)
  %t1 = call i32 @"?not_null@@YAHU?$Not@PEBH@@@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 100000
  %t3 = call i32 @"?counted@@YAH_N@Z"(i1 zeroext true)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?counted@@YAH_N@Z"(i1 zeroext false)
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v65, align 4
  %t7 = load i32, ptr %v65, align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = call i32 @"?with_a_destructor@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$outer@V<lambda_1>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@@YAHV<lambda_1>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t0, i64 16, i1 false)
  %t1 = call i32 @"??$inner@V<lambda_1>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@@YAHV<lambda_1>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@Z"(ptr %m0)
  ret i32 %t1
}

$"??$outer@V<lambda_1>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@@YAHV<lambda_1>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inner@V<lambda_2>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@@YAHV<lambda_2>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr @"?may_throw@@3P6AXXZEA", align 8
  call void %t0()
  %t1 = load ptr, ptr %v40, align 8
  %t2 = call i32 @"lambda.1"(ptr %t1)
  ret i32 %t2
}

$"??$inner@V<lambda_2>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@@YAHV<lambda_2>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Counted@@QEAA@XZ" = comdat any

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v50 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"?maker@@YA@UCounted@@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define linkonce_odr dso_local void @"??1Ended@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Ended@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAH@?$Not@PEBH@@QEAA@$$QEAPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0PEAH@?$Not@PEBH@@QEAA@$$QEAPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inner@V<lambda_1>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@@YAHV<lambda_1>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr @"?may_throw@@3P6AXXZEA", align 8
  call void %t0()
  %t1 = load ptr, ptr %v40, align 8
  %t2 = call i32 @"lambda.0"(ptr %t1)
  ret i32 %t2
}

$"??$inner@V<lambda_1>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@@YAHV<lambda_1>@?1??not_null@@YAHU?$Not@PEBH@@@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counted@@QEAA@AEBU0@@Z" = comdat any

define dso_local i32 @"?counted@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v52 = alloca i8, align 1
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca ptr, align 8
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v52, align 1
  %t1 = call ptr @"??0Counted@@QEAA@XZ"(ptr %v54)
  %t2 = load i8, ptr %v52, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v54)
  call void @"?maker@@YA@UCounted@@@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %m1)
  br label %L3
L2:
  %t5 = call ptr @"??0Counted@@QEAA@XZ"(ptr %m2)
  call void @"?maker@@YA@UCounted@@@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %m2)
  br label %L3
L3:
  store ptr %m0, ptr %v55, align 8
  %t6 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %v56, ptr %v54)
  %t7 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %v57, ptr %v56)
  %t8 = load atomic i32, ptr @"static.58.0.guard" unordered, align 4
  %t9 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp sgt i32 %t8, %t10
  br i1 %t11, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.58.0.guard")
  %t12 = load atomic i32, ptr @"static.58.0.guard" unordered, align 4
  %t13 = icmp eq i32 %t12, -1
  br i1 %t13, label %L5, label %L6
L5:
  %v58 = getelementptr inbounds i8, ptr @"static.58.0", i64 0
  %t14 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %v58, ptr %v54)
  call void @_Init_thread_footer(ptr @"static.58.0.guard")
  br label %L6
L6:
  %t15 = load ptr, ptr %v55, align 8
  %t16 = call i32 @"lambda.7"(ptr %t15)
  %t17 = mul nsw i32 %t16, 1000
  %t18 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %m3, ptr %v57)
  %t19 = call i32 @"??$outer@V<lambda_2>@?1??counted@@YAH_N@Z@@@YAHV<lambda_2>@?1??counted@@YAH_N@Z@@Z"(ptr %m3)
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t17, %t20
  %t22 = call i32 @"lambda.4"(ptr @"static.58.0")
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t21, %t23
  %t25 = call i32 @"lambda.2"(ptr %v56)
  %t26 = add nsw i32 %t24, %t25
  ret i32 %t26
}

define linkonce_odr dso_local i32 @"??$outer@V<lambda_2>@?1??counted@@YAH_N@Z@@@YAHV<lambda_2>@?1??counted@@YAH_N@Z@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"??$inner@V<lambda_2>@?1??counted@@YAH_N@Z@@@YAHV<lambda_2>@?1??counted@@YAH_N@Z@@Z"(ptr %m0)
  ret i32 %t2
}

$"??$outer@V<lambda_2>@?1??counted@@YAH_N@Z@@@YAHV<lambda_2>@?1??counted@@YAH_N@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inner@V<lambda_2>@?1??counted@@YAH_N@Z@@@YAHV<lambda_2>@?1??counted@@YAH_N@Z@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr @"?may_throw@@3P6AXXZEA", align 8
  call void %t0()
  %t1 = load ptr, ptr %v40, align 8
  %t2 = call i32 @"lambda.3"(ptr %t1)
  ret i32 %t2
}

$"??$inner@V<lambda_2>@?1??counted@@YAH_N@Z@@@YAHV<lambda_2>@?1??counted@@YAH_N@Z@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.58.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.58.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

