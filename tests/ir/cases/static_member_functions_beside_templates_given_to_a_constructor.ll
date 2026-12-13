target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 @"?t@@3UTable@@B", i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?t@@3UTable@@B", i8 0, i64 32, i1 false)
  %t0 = call ptr @"??0Data@@QEAA@XZ"(ptr %m0)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call ptr @"??0Entry@@QEAA@P6APEBDPEAHPEBD@ZUData@@@Z"(ptr @"?t@@3UTable@@B", ptr @"?Mini@P@@SAPEBDPEAHPEBD@Z", i64 %t1)
  %t3 = getelementptr inbounds i8, ptr @"?t@@3UTable@@B", i64 16
  %t4 = trunc i32 8 to i16
  %t5 = trunc i32 1 to i8
  %t6 = call ptr @"??0Data@@QEAA@GE@Z"(ptr %m1, i16 %t4, i8 %t5)
  %t7 = load i64, ptr %m1, align 8
  %t8 = call ptr @"??0Entry@@QEAA@P6APEBDPEAHPEBD@ZUData@@@Z"(ptr %t3, ptr @"?Mini@P@@SAPEBDPEAHPEBD@Z", i64 %t7)
  ret void
}

@"?t@@3UTable@@B" = internal global [32 x i8] zeroinitializer, align 8

define dso_local ptr @"?Mini@P@@SAPEBDPEAHPEBD@Z"(ptr %a0, ptr %a1) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v25, align 8
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ %t2, %L1 ], [ null, %L2 ]
  ret ptr %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v47 = alloca [16 x i8], align 8
  %v48 = alloca [16 x i8], align 8
  %v49 = alloca i32, align 4
  %t0 = call ptr @"??0Data@@QEAA@XZ"(ptr %m0)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call ptr @"??0Entry@@QEAA@P6APEBDPEAHPEBD@ZUData@@@Z"(ptr %v47, ptr @"?Mini@P@@SAPEBDPEAHPEBD@Z", i64 %t1)
  %t3 = trunc i32 2 to i16
  %t4 = trunc i32 3 to i8
  %t5 = call ptr @"??0Data@@QEAA@GE@Z"(ptr %m1, i16 %t3, i8 %t4)
  %t6 = load i64, ptr %m1, align 8
  %t7 = call ptr @"??0Entry@@QEAA@P6APEBDPEAHPEBD@ZUData@@@Z"(ptr %v48, ptr @"?Mini@P@@SAPEBDPEAHPEBD@Z", i64 %t6)
  store i32 0, ptr %v49, align 4
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 16
  %t10 = getelementptr inbounds i8, ptr @"?t@@3UTable@@B", i64 %t9
  %t11 = load ptr, ptr %t10, align 8
  %t12 = call ptr %t11(ptr %v49, ptr @.str.0)
  %t13 = icmp ne ptr %t12, null
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 16
  %t16 = getelementptr inbounds i8, ptr @"?t@@3UTable@@B", i64 %t15
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  %t18 = load i64, ptr %t17, align 8
  %t19 = trunc i64 %t18 to i32
  %t20 = zext i1 %t13 to i32
  %t21 = add nsw i32 %t20, %t19
  %t22 = getelementptr inbounds i8, ptr %v48, i64 8
  %t23 = load i64, ptr %t22, align 8
  %t24 = trunc i64 %t23 to i32
  %t25 = add nsw i32 %t21, %t24
  %t26 = load ptr, ptr %v47, align 8
  %t27 = load ptr, ptr %v48, align 8
  %t28 = icmp eq ptr %t26, %t27
  %t29 = zext i1 %t28 to i32
  %t30 = add nsw i32 %t25, %t29
  ret i32 %t30
}

define linkonce_odr dso_local ptr @"??0Data@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 0 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Data@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Entry@@QEAA@P6APEBDPEAHPEBD@ZUData@@@Z"(ptr %this, ptr %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  store i64 %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v39, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %v40, i64 8, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Entry@@QEAA@P6APEBDPEAHPEBD@ZUData@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Data@@QEAA@GE@Z"(ptr %this, i16 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i16, align 2
  %v31 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v30, align 2
  store i8 %a1, ptr %v31, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i16, ptr %v30, align 2
  %t3 = load i8, ptr %v31, align 1
  %t4 = zext i16 %t2 to i32
  %t5 = zext i8 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = sext i32 %t6 to i64
  store i64 %t7, ptr %t1, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Data@@QEAA@GE@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

