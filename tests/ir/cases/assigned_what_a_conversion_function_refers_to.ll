target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?plain@@3UPlain@@A" = dso_local global [56 x i8] zeroinitializer, align 4

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?holds@@3UHolds@@A", i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0Counted@@QEAA@H@Z"(ptr @"?holds@@3UHolds@@A", i32 0)
  ret void
}

@"?holds@@3UHolds@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local void @"?from_reads@@YAXAEBU?$Reads@UPlain@@@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call ptr @"??B?$Reads@UPlain@@@@QEBAAEBUPlain@@XZ"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 @"?plain@@3UPlain@@A", ptr align 4 %t1, i64 56, i1 false)
  ret void
}

define dso_local void @"?from_both@@YAXAEAU?$Both@UPlain@@@@@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = call ptr @"??B?$Both@UPlain@@@@QEAAAEAUPlain@@XZ"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 @"?plain@@3UPlain@@A", ptr align 4 %t1, i64 56, i1 false)
  ret void
}

define dso_local void @"?from_const_both@@YAXAEBU?$Both@UPlain@@@@@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call ptr @"??B?$Both@UPlain@@@@QEBAAEBUPlain@@XZ"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 @"?plain@@3UPlain@@A", ptr align 4 %t1, i64 56, i1 false)
  ret void
}

define dso_local void @"?holds_from_reads@@YAXAEBU?$Reads@UHolds@@@@@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = call ptr @"??B?$Reads@UHolds@@@@QEBAAEBUHolds@@XZ"(ptr %t0)
  %t2 = call ptr @"??4Counted@@QEAAAEAU0@AEBU0@@Z"(ptr @"?holds@@3UHolds@@A", ptr %t1)
  ret void
}

define dso_local void @"?holds_from_both@@YAXAEAU?$Both@UHolds@@@@@Z"(ptr %a0) {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call ptr @"??B?$Both@UHolds@@@@QEAAAEAUHolds@@XZ"(ptr %t0)
  %t2 = call ptr @"??4Counted@@QEAAAEAU0@AEBU0@@Z"(ptr @"?holds@@3UHolds@@A", ptr %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca [56 x i8], align 4
  %v53 = alloca i32, align 4
  %v54 = alloca [56 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 56, i1 false)
  %t0 = sext i32 13 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v52, i64 %t1
  store i32 3, ptr %t2, align 4
  call void @"?from_reads@@YAXAEBU?$Reads@UPlain@@@@@Z"(ptr %v52)
  %t3 = sext i32 13 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?plain@@3UPlain@@A", i64 %t4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v53, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 56, i1 false)
  %t7 = sext i32 13 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v54, i64 %t8
  store i32 5, ptr %t9, align 4
  call void @"?from_both@@YAXAEAU?$Both@UPlain@@@@@Z"(ptr %v54)
  call void @"?from_const_both@@YAXAEBU?$Both@UPlain@@@@@Z"(ptr %v54)
  %t10 = load i32, ptr %v53, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = sext i32 13 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr @"?plain@@3UPlain@@A", i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t11, %t15
  store i32 %t16, ptr %v53, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  %t17 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %v55, i32 7)
  call void @"?holds_from_reads@@YAXAEBU?$Reads@UHolds@@@@@Z"(ptr %v55)
  %t18 = load i32, ptr %v53, align 4
  %t19 = mul nsw i32 %t18, 1000
  %t20 = load i32, ptr @"?holds@@3UHolds@@A", align 4
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v53, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 4, i1 false)
  %t22 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %v56, i32 9)
  call void @"?holds_from_both@@YAXAEAU?$Both@UHolds@@@@@Z"(ptr %v56)
  %t23 = load i32, ptr %v53, align 4
  %t24 = mul nsw i32 %t23, 1000
  %t25 = load i32, ptr @"?holds@@3UHolds@@A", align 4
  %t26 = add nsw i32 %t24, %t25
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Reads@UPlain@@@@QEBAAEBUPlain@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$Reads@UPlain@@@@QEBAAEBUPlain@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Both@UPlain@@@@QEAAAEAUPlain@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$Both@UPlain@@@@QEAAAEAUPlain@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Both@UPlain@@@@QEBAAEBUPlain@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$Both@UPlain@@@@QEBAAEBUPlain@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Reads@UHolds@@@@QEBAAEBUHolds@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$Reads@UHolds@@@@QEBAAEBUHolds@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Counted@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Counted@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Both@UHolds@@@@QEAAAEAUHolds@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$Both@UHolds@@@@QEAAAEAUHolds@@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

